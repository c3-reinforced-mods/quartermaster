state: qmUiMenu
into: data/quartermaster/core.aix
helpers: qmlog
requires: version
---
//! What Quartermaster draws in the game's own screens, outside its window:
//! the caption of the main menu's button, its version line and the line of
//! the multiplayer lobby. qmTick asks for one of them per run through a qm_ui
//! key and runs this state. Until 0.1.9 the GUI state EventQmManager drew
//! them, which kept the manager's two states in the GUI machine on every
//! main menu; they are code of the scripts' checksum that a map load drops,
//! and the public server takes a guest out of a match whose checksum is not
//! the host's (qmuiensure.pas). Nothing here reads an event value, so it
//! needs no GUI state: the calls are the engine's and the library's own.
//!
//! qm_ui `rename` = 1 (set by qmTick) asks for the main menu's "Mod manager"
//! button caption: the vanilla way to change a caption at run time,
//! width first (eventprofile.inc:43-67), on the button's text child `txtbtn`
//! (showmainmenu.inc:16-24, :141).
//!
//! qm_ui `verline` = 1 (set by qmTick) asks for Quartermaster's version in the
//! main menu's bottom-right corner, where the game shows its own
//! (the text `ver` of the left frame, showmainmenu.inc:173) and where
//! SW_Frontline_Protocol adds its line (its showmainmenu.inc:173).
//! Quartermaster ships no showmainmenu.inc (its files are the hook files,
//! plan S5), so it adds a text of its own, `qmver`, to that frame, and leaves
//! every text the menu made as it is. It goes one line above the stack of
//! texts the menu keeps there: `ver`, and each visible text of the frame
//! whose y lies less than two heights above the stack's top - New Terrain
//! Mod puts its own version a line above the game's
//! (its showmainmenu.inc:174-175). The first try of 2026-09-30 grew `ver` by a
//! line instead, and the game's line then ran into New Terrain's (in game,
//! run look-wsD). The text is made the way the menu makes `ver` (anchored to
//! the frame's right and bottom, gc_font_serif_10), in the manager window's
//! head colour (FFDFAF).
//!
//! qm_ui `lobby` = 1 (set by qmTick) asks for Quartermaster's line in the
//! multiplayer lobby: one text `qmlobby` in the main window of the
//! internet shell, InternetShell.backgroundparent.background (the parent is
//! named after the state, misc.script:1929-1936; showinternetshell.inc:682,
//! :687, :1813). It says whether the load order is custom (qm_ui
//! `lobbycustom`, from the boot's qm_order `canon`). It is made once per
//! window: the shell redraws itself in place (bupdate True, :526, so
//! _gui_CreateParent keeps every child, gui.script:446-452) and is hidden,
//! not removed, when the player leaves it (eventinternetshell.inc:219-220,
//! :232). It sits at the window's bottom edge, centred and at most 900 wide,
//! clear of the chat input above it (showmultiplayerchat.inc:103) and of the
//! "Rating game" check box and the "Change profile" button beside it
//! (showinternetshell.inc:1787, :871); docs/ui.md has the arithmetic.
//!
//! qm_ui `lobbyrs` = 1 (set by qmTick) asks for the lobby's second line, the
//! word to restart the game before an online match: a text `qmlobbyrs` in the
//! place of the order's line, made the first time it is wanted, shown while
//! qm_ui `ready` is 1 and hidden otherwise; the order's line is hidden while
//! it shows (qmrestarttick.pas has why it exists).
var qmMnUi : Integer = ParserSelectByKey('qm_ui');
if (qmMnUi=0) then
exit;
if (qmMnUi<>0) and (ParserGetIntValueByKeyByHandle(qmMnUi, 'rename')=1) then
begin
   ParserSetIntValueByKeyByHandle(qmMnUi, 'rename', 0);
   var qmMnBtn : Integer = GetGUIElementIndexByNameParent('MainMenu.col1.row1.wnewgame.bmodman.txtbtn', _gui_GetTop);
   // The main menu button's caption.
   var qmMnCap : String = qmTL('Mod Manager');
   if (qmMnBtn<>0) then
   begin
      var qmMnCapW : Integer = _gui_GetFontTextWidth(qmMnCap, gc_font_serif_15);
      SetGUIElementWidth(qmMnBtn, qmMnCapW);
      SetGUIElementLogicWidth(qmMnBtn, qmMnCapW);
      SetGUIElementText(qmMnBtn, qmMnCap);
      ParserSetIntValueByKeyByHandle(qmMnUi, 'renames', ParserGetIntValueByKeyByHandle(qmMnUi, 'renames')+1);
      // A caption that does not read back as set would be set again every frame.
      if (GetGUIElementText(qmMnBtn)<>qmMnCap) then
      ParserSetIntValueByKeyByHandle(qmMnUi, 'renameoff', 1);
      qmLog('ui rename: main menu button caption set, renames='+IntToStr(ParserGetIntValueByKeyByHandle(qmMnUi, 'renames'))+' reads back=['+GetGUIElementText(qmMnBtn)+'] off='+IntToStr(ParserGetIntValueByKeyByHandle(qmMnUi, 'renameoff')));
   end;
   exit;
end;
if (qmMnUi<>0) and (ParserGetIntValueByKeyByHandle(qmMnUi, 'verline')=1) then
begin
   ParserSetIntValueByKeyByHandle(qmMnUi, 'verline', 0);
   var qmMnVer : Integer = GetGUIElementIndexByNameParent('MainMenu.col1.row1.wnewgame.ver', _gui_GetTop);
   if (qmMnVer<>0) then
   begin
      var qmMnVerPar : Integer = GetGUIElementParentByIndex(qmMnVer);
      if (GetGUIElementIndexByNameParent('qmver', qmMnVerPar)=0) then
      begin
         var qmMnTopY : Integer = GetGUIElementPositionY(qmMnVer);
         var qmMnTopH : Integer = GetGUIElementHeight(qmMnVer);
         var qmMnStack : Integer = 1;
         var qmMnMore : Boolean = True;
         var qmMnC : Integer;
         var qmMnCy : Integer;
         var qmMnK : Integer;
         while (qmMnMore) and (qmMnStack<8) do
         begin
            qmMnMore := False;
            for qmMnK:=0 to GetGUIElementChildrenCount(qmMnVerPar)-1 do
            if (not qmMnMore) then
            begin
               qmMnC := GetGUIElementChildrenByIndex(qmMnVerPar, qmMnK);
               qmMnCy := GetGUIElementPositionY(qmMnC);
               if (qmMnC<>qmMnVer) and (GetGUIElementVisible(qmMnC)) and (GetGUIElementText(qmMnC)<>'') and (qmMnCy<qmMnTopY) and (qmMnCy>qmMnTopY-2*qmMnTopH) then
               begin
                  qmMnTopY := qmMnCy;
                  qmMnTopH := GetGUIElementHeight(qmMnC);
                  qmMnStack := qmMnStack+1;
                  qmMnMore := True;
               end;
            end;
         end;
         // Quartermaster's version line.
         var qmMnVerText : String = 'Quartermaster '+${version};
         var qmMnVerColor : TColor;
         _gui_ConvertHexToTColor('FFDFAF', qmMnVerColor);
         _gui_CreateText('qmver', qmMnVerPar, qmMnVerText, gc_halParentRightWidth, gc_valParentBottomHeight, GetGUIElementPositionX(qmMnVer), qmMnTopY-qmMnTopH, GetGUIElementWidth(qmMnVer), 0, gc_halRight, gc_valMiddle, gc_font_serif_10, qmMnVerColor, True);
         ParserSetIntValueByKeyByHandle(qmMnUi, 'vers', ParserGetIntValueByKeyByHandle(qmMnUi, 'vers')+1);
         // A text that cannot be found again would be made again every frame.
         if (GetGUIElementIndexByNameParent('qmver', qmMnVerPar)=0) then
         ParserSetIntValueByKeyByHandle(qmMnUi, 'veroff', 1);
         qmLog('ui version line: made, vers='+IntToStr(ParserGetIntValueByKeyByHandle(qmMnUi, 'vers'))+' stack='+IntToStr(qmMnStack)+' y='+IntToStr(qmMnTopY-qmMnTopH)+' off='+IntToStr(ParserGetIntValueByKeyByHandle(qmMnUi, 'veroff')));
      end;
   end;
   exit;
end;
if (qmMnUi<>0) and (ParserGetIntValueByKeyByHandle(qmMnUi, 'lobby')=1) then
begin
   ParserSetIntValueByKeyByHandle(qmMnUi, 'lobby', 0);
   var qmMnLob : Integer = GetGUIElementIndexByNameParent('InternetShell.backgroundparent.background', _gui_GetTop);
   if (qmMnLob<>0) then
   if (GetGUIElementIndexByNameParent('qmlobby', qmMnLob)=0) then
   begin
      var qmMnLobCus : Integer = ParserGetIntValueByKeyByHandle(qmMnUi, 'lobbycustom');
      var qmMnLobText : String;
      // The lobby line, for a custom and for the standard load order.
      if (qmMnLobCus=1) then
      qmMnLobText := 'Quartermaster: custom load order - every player needs the same mods in the same order.'
      else
      qmMnLobText := 'Quartermaster: standard load order.';
      // One line, in the grey of vanilla's secondary text (showmainmenu.inc:170;
      // the window's footer). The lobby window is 1018 wide (showinternetshell.inc:1813),
      // so the line needs no wrapping.
      var qmMnLobColor : TColor;
      _gui_ConvertHexToTColor('999999', qmMnLobColor);
      _gui_CreateText('qmlobby', qmMnLob, qmMnLobText, gc_halParentMiddle, gc_valParentBottomHeight, 0, -14, 900, 0, gc_halMiddle, gc_valMiddle, gc_font_serif_12, qmMnLobColor, True);
      ParserSetIntValueByKeyByHandle(qmMnUi, 'lobbies', ParserGetIntValueByKeyByHandle(qmMnUi, 'lobbies')+1);
      // A line that cannot be found again would be made again every frame.
      if (GetGUIElementIndexByNameParent('qmlobby', qmMnLob)<>0) then
      qmLog('lobby line shown custom='+IntToStr(qmMnLobCus))
      else
      begin
         ParserSetIntValueByKeyByHandle(qmMnUi, 'lobbyoff', 1);
         qmLog('lobby line: the text was not found after it was made; not tried again');
      end;
   end;
   exit;
end;
if (ParserGetIntValueByKeyByHandle(qmMnUi, 'lobbyrs')=1) then
begin
   ParserSetIntValueByKeyByHandle(qmMnUi, 'lobbyrs', 0);
   var qmMnRs : Integer = GetGUIElementIndexByNameParent('InternetShell.backgroundparent.background', _gui_GetTop);
   if (qmMnRs<>0) then
   begin
      var qmMnRsOn : Boolean = (ParserGetIntValueByKeyByHandle(qmMnUi, 'ready')=1);
      var qmMnRsT : Integer = GetGUIElementIndexByNameParent('qmlobbyrs', qmMnRs);
      if (qmMnRsT=0) and (qmMnRsOn) then
      begin
         // The lobby line after the window was shown, in the window's head colour.
         var qmMnRsText : String = 'Quartermaster: restart the game before an online match - its window was shown in this session.';
         var qmMnRsColor : TColor;
         _gui_ConvertHexToTColor('FFDFAF', qmMnRsColor);
         _gui_CreateText('qmlobbyrs', qmMnRs, qmMnRsText, gc_halParentMiddle, gc_valParentBottomHeight, 0, -14, 900, 0, gc_halMiddle, gc_valMiddle, gc_font_serif_12, qmMnRsColor, True);
         qmMnRsT := GetGUIElementIndexByNameParent('qmlobbyrs', qmMnRs);
      end;
      if (qmMnRsT<>0) then
      begin
         SetGUIElementVisible(qmMnRsT, qmMnRsOn);
         // the order's line has the same place: one of the two is on the screen
         var qmMnRsO : Integer = GetGUIElementIndexByNameParent('qmlobby', qmMnRs);
         if (qmMnRsO<>0) then
         SetGUIElementVisible(qmMnRsO, not qmMnRsOn);
      end;
      // What was set is remembered (lobbyrson): the tick compares with it. A text
      // that could not be made would be asked for again every frame.
      if (qmMnRsT<>0) and (qmMnRsOn) then
      ParserSetIntValueByKeyByHandle(qmMnUi, 'lobbyrson', 1)
      else
      ParserSetIntValueByKeyByHandle(qmMnUi, 'lobbyrson', 0);
      if (qmMnRsT=0) and (qmMnRsOn) then
      ParserSetIntValueByKeyByHandle(qmMnUi, 'lobbyrsoff', 1);
      qmLog('lobby restart line on='+IntToStr(ParserGetIntValueByKeyByHandle(qmMnUi, 'ready'))+' off='+IntToStr(ParserGetIntValueByKeyByHandle(qmMnUi, 'lobbyrsoff')));
   end;
   exit;
end;

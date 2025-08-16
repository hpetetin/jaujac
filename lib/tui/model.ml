module Menu = Menu

type screen =
  | TermMenu
  | TermAnimation of string (* of Animation.t *)

type t = {
  width : int;
  height : int;
  screen : screen;
  menu : Menu.t
}
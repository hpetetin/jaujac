module Menu = Menu

type screen =
  | MainMenu
  | Animation (* of Animation.t *)

type t = {
  width : int;
  height : int;
  screen : screen;
  menu : Menu.t (* Menu.t *)
}
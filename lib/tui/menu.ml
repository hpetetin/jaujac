
type t = {
  items : string list;
  cursor : int
}

let main : t = {
    items = [
      "Animations";
      "Credits";
      "Quit"
    ];
    cursor = 0
  }

let cursor_up (menu : t) : t =
  let c = menu.cursor - 1 in
  { menu with cursor = if c < 0 then 0 else c }

let cursor_down (menu : t) : t =
  let l = List.length menu.items in
  let c = menu.cursor + 1 in
  { menu with cursor = min c (l-1) }
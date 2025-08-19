type item =
  | Main
  | AnimationsList
  | Credits
  | Quit
  | Animation of string (* of Animation.t *)
  | Empty

type t = { items : (string * item) list; cursor : int }

let main : t =
  {
    items =
      [ ("Animations", AnimationsList); ("Credits", Credits); ("Quit", Quit) ];
    cursor = 0;
  }

let animations_list : t =
  {
    items =
      [
        ("Poulet", Animation Animations.poulet);
        ("Square Head", Animation Animations.square_head);
        ("Back", Main);
      ];
    cursor = 0;
  }

let cursor_up (menu : t) : t =
  let c = menu.cursor - 1 in
  { menu with cursor = (if c < 0 then 0 else c) }

let cursor_down (menu : t) : t =
  let l = List.length menu.items in
  let c = menu.cursor + 1 in
  { menu with cursor = min c (l - 1) }

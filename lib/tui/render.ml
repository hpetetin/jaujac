module Menu = Menu

let render_menu (menu : Menu.t) : string =
  let rec aux acc i items : string =
    match items with
    | [] -> acc
    | (l, _) :: t ->
        aux
          (acc
          ^ Format.sprintf "%c -- %s --\n"
              (if menu.cursor = i then '>' else ' ')
              l)
          (i + 1) t
  in
  aux "" 0 menu.items

let render_animation anim (* : Animation.t *) : string = anim

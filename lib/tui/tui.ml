open Minttea

module Model = Model

type s = { text : string }

let get_term_dimensions () : int * int =
  match Terminal_size.get_columns (), Terminal_size.get_rows () with
   | Some width, Some height -> width, height
   | _ -> failwith "Failed to get the terminal size."

let init _ = Command.Enter_alt_screen

let initial_model : Model.t =
  let (width, height) = get_term_dimensions () in {
  width = width;
  height = height;
  screen = MainMenu;
  menu = Menu.main
}

let update event (model : Model.t) =
  match event with
  | Event.KeyDown Escape -> (model, Command.Quit)
  | Event.KeyDown Down ->
      ({ model with menu = Menu.cursor_down model.menu }, Command.Noop)
  | Event.KeyDown Up ->
      ({ model with menu = Menu.cursor_up model.menu }, Command.Noop)
  | _ -> (model, Command.Noop)

let view (model : Model.t) =
  let rec aux acc i items : string =
    match items with
    | [] -> acc
    | l :: t -> aux (
      acc ^ (
        Format.sprintf "%c -- %s --\n"
        (if model.menu.cursor = i then '>' else ' ')
        l
      )
    ) (i+1) t
  in
  aux "" 0 model.menu.items

let start () = Minttea.app ~init ~update ~view ()
  |> Minttea.start ~initial_model
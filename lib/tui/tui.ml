open Minttea

module Model = Model
module Render = Render

type s = { text : string }

let get_term_dimensions () : int * int =
  match Terminal_size.get_columns (), Terminal_size.get_rows () with
   | Some width, Some height -> width, height
   | _ -> failwith "Failed to get the terminal size."

let init _ = Command.Seq([
  Enter_alt_screen;
  Hide_cursor
])

let initial_model : Model.t =
  let (width, height) = get_term_dimensions () in {
  width = width;
  height = height;
  screen = Model.TermMenu;
  menu = Menu.main
}

let handle_menu (event : Event.t) (model : Model.t) : Model.t * Command.t =
  match event with
  | Event.KeyDown Escape -> (model, Command.Quit)
  | Event.KeyDown Down ->
      ({ model with menu = Menu.cursor_down model.menu }, Command.Noop)
  | Event.KeyDown Up ->
      ({ model with menu = Menu.cursor_up model.menu }, Command.Noop)
  | Event.KeyDown Enter -> (
    let _, next_action = List.nth model.menu.items model.menu.cursor in
    match next_action with
    | Main -> { model with menu = Menu.main }, Command.Noop
    | AnimationsList -> { model with menu = Menu.animations_list }, Command.Noop
    | Animation anim -> { model with screen = Model.TermAnimation anim }, Command.Noop
    | Quit -> model, Command.Quit
    | _ -> model, Command.Noop
  )
  | _ -> (model, Command.Noop)

let handle_anim (event : Event.t) (model : Model.t) : Model.t * Command.t =
  match event with
  | Event.KeyDown Escape -> 
    ({ model with screen = Model.TermMenu;
                  menu   = Menu.animations_list}, Command.Noop)
  | _ -> (model, Command.Noop)

let update event (model : Model.t) =
  match model.screen with
  | Model.TermMenu -> handle_menu event model
  | Model.TermAnimation _ -> handle_anim event model
  (* | _ -> Printf.eprintf "Unexpected screen received during MintTea update. Quitting...\n"; (model, Command.Quit) *)
  

let view (model : Model.t) =
  match model.screen with
  | Model.TermMenu -> Render.render_menu model.menu
  | Model.TermAnimation anim -> Render.render_animation anim


let start () = Minttea.app ~init ~update ~view ()
  |> Minttea.start ~initial_model
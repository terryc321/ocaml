


let () = print_endline "Hello, World!"

let twice x = x + x

open Tsdl

let init () = let () =
                let fail msg = Sdl.log "%s: %s" msg (Sdl.get_error ()) in

                if Sdl.init Sdl.Init.video <> Ok () then
                  fail "Sdl.init"
                else
                  ()


let () =
  let fail msg = Sdl.log "%s: %s" msg (Sdl.get_error ()) in

  if Sdl.init Sdl.Init.video <> Ok () then
    fail "Sdl.init"
  else

  match Sdl.create_window ~w:640 ~h:480 "Hello Tsdl"  with
  | Error _ -> fail "create_window"
  | Ok w ->

    match Sdl.create_renderer w ~index:(-1) ~flags:Sdl.Renderer.(+)accelerated with
    | Error _ -> fail "create_renderer"
    | Ok r ->

      let rec loop () =
        let e = Sdl.Event.create () in
        if Sdl.poll_event (Some e) then
          match Sdl.Event.enum (Sdl.Event.get e) with
          | `Quit -> ()
          | _ -> loop ()
        else

        let open Sdlrender in   (* short alias just for style *)
        clear r ~color:(0x22, 0x22, 0x44, 0xFF) |> ignore;
        present r;
        Sdl.delay 16;   (* ~60 fps *)
        loop ()
      in

      loop ();

      Sdl.destroy_renderer r;
      Sdl.destroy_window w;
      Sdl.quit ()


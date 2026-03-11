
let solve () =
    let n = Scanf.scanf " %d" (fun x -> x) in
  Printf.printf "%d\n" ((int_of_float (2. ** float_of_int n)) - 2 * n) 


let () = solve ()

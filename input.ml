(* 
  Número definido de cados de teste.
  Exemplo:
  Entrada  Saída
  3         3
  1 2      12
  5 7       9
  6 3
*)

let input1 () =
  try
    let t = Scanf.scanf " %d" (fun x -> x) in
    for _ = 1 to t do
      let a, b = Scanf.scanf " %d %d" (fun x y -> x, y) in
      Printf.printf "%d\n" (a + b)
    done
  
  with End_of_file -> ()


(* let () = input1 () *)

(* 
  Final de arquivo como final de casos de teste
*)

let rec input2 () =
  try
    Scanf.scanf " %d %d" (fun a b -> 
      Printf.printf "%d\n"  (a + b);
      input2 ()
    )

  with End_of_file -> ()

(* let () = input2 () *)

(* Para: dado um número N ler N números *)

let input3 () =
  try
    let n = Scanf.scanf " %d" (fun x -> x) in
    let arr = Array.init n (fun _ -> Scanf.scanf " %d" (fun x -> x)) in
    let soma = Array.fold_left (+) 0 arr in
    Printf.printf "%d\n" soma

  with End_of_file -> ()

(* Processamento de matrizes*)
let read_grid r c =
  Array.init r (fun _ -> 
    let line = read_line() in
    Array.init c (fun j -> line.[j])
  )

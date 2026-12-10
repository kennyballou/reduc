let rec map fn ls =
  match ls with
  | [] -> []
  | x :: xs -> fn x :: map fn xs
;;

let rec filter pred ls =
  match ls with
  | [] -> []
  | x :: xs when pred x -> x :: filter pred xs
  | _ :: xs -> filter pred xs
;;

let rec reduce reduc acc ls =
  match ls with
  | [] -> acc
  | hd :: tl -> reduce reduc (reduc hd acc) tl
;;

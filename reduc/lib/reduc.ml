type ('acc, 'a) reduce = ('acc -> 'a -> 'acc) -> 'acc -> 'a list -> 'acc;;
let rec reduce reduc acc ls =
  match ls with
  | [] -> acc
  | hd :: tl -> reduce reduc (reduc hd acc) tl
;;

type ('a, 'b) map = ('a -> 'b) -> 'a list -> 'b list ;;
let map fn ls =
  List.rev (reduce (fun x acc -> (fn x) :: acc) [] ls)
;;

type 'a filter = 'a -> bool -> 'a list -> 'a list
let filter pred ls =
  let accumulate =
    (fun x acc -> if (pred x) then x :: acc else acc)
  in
  List.rev (reduce accumulate [] ls)
;;

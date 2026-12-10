let test_mapping =
  let square = fun x -> x * x
  in
  QCheck.Test.make ~count:1000
    ~name:"map is equal to list map"
    QCheck.(list int_small)
      (fun ls -> (List.map square ls) = (Reduc.map square ls))
    ;;

let test_filter =
  let pred = fun x -> x mod 2 == 0
  in
  QCheck.Test.make ~count:1000
    ~name:"filter is equivalent to List.filter"
    QCheck.(list int_small)
      (fun ls -> (List.filter pred ls) = (Reduc.filter pred ls))
  ;;

let test_reduce =
  QCheck.Test.make ~count:1000
    ~name:"reduce is equivalent to List.fold_left"
    QCheck.(list int_small)
      (fun ls -> (List.fold_left (+) 0 ls) = (Reduc.reduce (+) 0 ls))
  ;;

let () =
  let suite =
    List.map QCheck_alcotest.to_alcotest
      [ test_mapping; test_filter; test_reduce ]
    in Alcotest.run "my tests" [
           "suite", suite
     ]

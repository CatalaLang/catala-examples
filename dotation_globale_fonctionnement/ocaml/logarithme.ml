(* This is a template file following the expected interface and declarations to
 * implement the corresponding Catala module.
 *
 * You should replace all `raise (Error (Impossible))` place-holders with your
 * implementation and rename it to remove the ".template" suffix. *)

[@@@ocaml.warning "-4-26-27-32-33-34-37-41-42-69"]

open Catala_runtime

(* Toplevel def loc *)
let loc : code_location array =
  [|
    {
      filename = "dotation_globale_fonctionnement/logarithme.catala_fr";
      start_line = 4;
      start_column = 13;
      end_line = 4;
      end_column = 54;
      law_headings = [];
    };
  |]

let number_of_taylor_series_terms = 500

let ln_approx_between_1_and_2 x =
  let acc : decimal ref = ref Q.zero in
  let power_acc : decimal ref = ref Q.one in
  let x_minus_one = Q.sub x Q.one in
  for k = 1 to number_of_taylor_series_terms do
    power_acc := Q.mul !power_acc x_minus_one;
    let new_term = Q.div !power_acc (Q.of_int k) in
    if k mod 2 = 0 then acc := Q.sub !acc new_term
    else acc := Q.add !acc new_term
  done;
  !acc

let ln_approx x =
  let small_x = ref x in
  let log_2_of_x = ref 0 in
  while Q.geq !small_x (Q.of_int 2) do
    small_x := Q.div !small_x (Q.of_int 2);
    incr log_2_of_x
  done;
  let ln_2 =
    Q.of_string
      "0.693147180559945309417232121458176568075500134360255254120680009493393621969694715605863326996418687"
  in
  Q.add (Q.mul (Q.of_int !log_2_of_x) ln_2) (ln_approx_between_1_and_2 !small_x)

let ln_10 = ln_approx (Q.of_int 10)

(* Toplevel def base_10_précision_centaine_de_millionième *)
let base_10_precision_cent_millionieme : decimal -> decimal =
 fun (x : decimal) ->
  (* OIn utilise la série de Taylor en 1 pour approximer le logarithme *)
  if Q.lt x Q.one then
    raise
      (Error
         ( AssertionFailed,
           Array.to_list loc,
           Some
             "La fonction de logarithme n'accepte que des valeurs supérieures \
              à 1." ));

  let out = ln_approx x in
  let out = Q.div (ln_approx x) ln_10 in
  let a = Q.to_float out in
  let b = log10 (Q.to_float x) in
  let delta = abs_float (a -. b) in
  if delta > 0.000000001 then
    raise
      (Error
         ( AssertionFailed,
           Array.to_list loc,
           Some (Format.sprintf "L'approximation ne tient pas : %f <> %f" a b)
         ));
  out

let () =
  Catala_runtime.register_module "Logarithme"
    [
      ( "base_10_pr\195\169cision_cent_millioni\195\168me",
        Stdlib.Obj.repr base_10_precision_cent_millionieme );
    ]
    ~types:[] "*external*"

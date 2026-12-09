(* This is a template file following the expected interface and declarations to
 * implement the corresponding Catala module.
 *
 * You should replace all `raise (Error (Impossible))` place-holders with your
 * implementation and rename it to remove the ".template" suffix. *)

[@@@ocaml.warning "-4-26-27-32-33-34-37-41-42-69"]

open Catala_runtime


(* Toplevel def loc *)
let loc : code_location array =
  [|{filename="dotation_globale_fonctionnement/logarithme.catala_fr";
     start_line=4; start_column=13; end_line=4; end_column=54;
     law_headings=[]}|]

(* Toplevel def base_10_précision_centaine_de_millionième *)
let base_10_precision_centaine_de_millionieme : decimal -> decimal =
  fun (x: decimal) -> 
    (* TODO vérifier précision *)
    decimal_of_float (log10 (decimal_to_float x))

let () =
  Catala_runtime.register_module "Logarithme"
    [ "base_10_pr\195\169cision_centaine_de_millioni\195\168me",
        Stdlib.Obj.repr (base_10_precision_centaine_de_millionieme) ]
    ~types:[]
    "*external*"

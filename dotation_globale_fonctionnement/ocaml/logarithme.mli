(* This is a template file following the expected interface and declarations to
 * implement the corresponding Catala module.
 *
 * You should replace all `raise (Error (Impossible))` place-holders with your
 * implementation and rename it to remove the ".template" suffix. *)

[@@@ocaml.warning "-4-26-27-32-33-34-37-41-42-69"]

open Catala_runtime

(** Toplevel definition loc *)
val loc : code_location array

(** Toplevel definition base_10_précision_centaine_de_millionième *)
val base_10_precision_centaine_de_millionieme : decimal -> decimal

(* The result line printed by the `solve` runners.

   It has the fields of etna's result protocol (`status`, `passed`, `discards`,
   `time`, `counterexample`) instead of those of PropLang's `Show Result`
   (`discards`, `foundbug`, `passed`, `counterexample`), which has no `status`:
   etna's `check` does not count such a trial as a detection.

   The `counterexample` is one case, in the format of the `witnesses` in
   etna.toml and of what `Replay` reads: the property's arguments in a list,
   `((T (E) 2 1 (E)) 0 2 0)`, or the argument itself for a property with a
   single one. PropLang's own printing is `t: (T (E) 2 1 (E)), k: 0, ...`,
   which can't be replayed. *)

From QuickChick Require Import QuickChick.
From PropLang Require Import PropLang.

Require Import String List.
Import ListNotations.

Local Open Scope string_scope.

(* `args` is the (name, shown value) list PropLang keeps, in argument order. *)
Definition show_case (args : list (string * string)) : string :=
  match args with
  | [] => ""
  | [(_, v)] => v
  | _ => "(" ++ String.concat " " (map snd args) ++ ")"
  end.

Definition show_status (foundbug : bool) : string :=
  if foundbug then "found_bug" else "passed".

Definition show_report (r : @TimedResult Result) : string :=
  let '(TResult res time _ _) := r in
  """status"": """ ++ show_status (foundbug res) ++ """, " ++
  """time"": """ ++ show time ++ """, " ++
  """passed"": " ++ show (passed res) ++
  ", ""discards"": " ++ show (discards res) ++
  ", ""counterexample"": """ ++ show_case (counterexample res) ++ """".

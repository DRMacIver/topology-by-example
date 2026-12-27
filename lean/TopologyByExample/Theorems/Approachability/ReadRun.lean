/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.RunVariables

/-!
# Uniform formulas for computations on a whole structure

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr

namespace Sketch

variable {T A : Type} [LinearOrder T] {D : ℕ → Query}
    {u v w z p : List (A → T)}

theorem read_run {M : A → Frame T} (s : Sketch) (hp : p ⊆ u) (hv : v ⊆ u)
    (hw : w ⊆ u) : Reads M u (fun i ↦ s.Computes (M i) D (values p i)
      (values v i) (values w i)) := by
  induction s generalizing A with
  | nil => exact (read_const (v = [] ∧ w = [])).congr fun _ ↦ by simp [Computes, Run, values]
  | input =>
    exact ((read_const (v.length = 1)).and (read_word_eq hw hv)).congr fun _ ↦ by
      simp [Computes, Run, values]
  | param i =>
    exact ((read_const (v = [])).and (read_single i hp hw)).congr fun _ ↦ by
      simp [Computes, Run, values]
  | join x y ih jh =>
    exact ((ih hp (take_sub x.arity hv) (take_sub x.width hw)).and
      (jh hp (drop_sub x.arity hv) (drop_sub x.width hw))).congr fun _ ↦ by
        rw [values_take, values_take, values_drop, values_drop]; rfl
  | step j k n i s ih =>
    let P a z := s.Computes (M a) D (values p a) (values v a) z ∧
      ∃ r : List T, r.length = n ∧ Inside (M a).carrier r ∧
        First (M a) (D j) k z r ∧ single i r (values w a)
    apply read_exs s.width (R := P)
    intro B f t z e hz _ _
    exact ((ih (M := M ∘ f) (e.sub hp) (e.sub hv) hz).and
      (read_step (D := D) j k n i hz (e.sub hw))).congr fun _ ↦ by
        simp only [values_map]; rfl

end Sketch

end TopologyByExample.Approachability

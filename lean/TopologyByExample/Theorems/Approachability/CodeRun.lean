/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.LocalTests

/-!
# Bounded definitions for computations with restricted intermediate variables

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr

namespace Sketch

variable {T A : Type} [LinearOrder T] {D : ℕ → Query}
    {u v w z p : List (A → T)}

theorem code_run {N : Frame T} {R : Ground T} {b : T}
    (h : Admissible R N D) (hb : b ∈ N.carrier) (hu : Ranges (Iic b) u)
    (s : Sketch) (hp : p ⊆ u) (hv : v ⊆ u) (hw : w ⊆ u) :
    Coded R u (fun i ↦ s.Run N D (Iic b) (values p i) (values v i) (values w i)) := by
  induction s generalizing A with
  | nil => exact (coded_const (v = [] ∧ w = [])).congr fun _ ↦ by simp [Run, values]
  | input =>
    exact ((coded_const (v.length = 1)).and (read_coded (read_word_eq hw hv))).congr
      fun _ ↦ by simp [Run, values]
  | param i =>
    exact ((coded_const (v = [])).and (read_coded (read_single i hp hw))).congr
      fun _ ↦ by simp [Run, values]
  | join x y ih jh =>
    exact ((ih hu hp (take_sub x.arity hv) (take_sub x.width hw)).and
      (jh hu hp (drop_sub x.arity hv) (drop_sub x.width hw))).congr fun _ ↦ by
        rw [values_take, values_take, values_drop, values_drop]; rfl
  | step j k n i s ih =>
    let P a z := s.Run N D (Iic b) (values p a) (values v a) z ∧
      ∃ r : List T, r.length = n ∧ Inside (Iic b) r ∧
        First N (D j) k z r ∧ single i r (values w a)
    apply coded_exs (h.sub hb) s.width (P := P)
    intro B f z _ hi
    let t := z ++ u.map (· ∘ f)
    have ht : Ranges (Iic b) t := Ranges.append hi (hu.comp f)
    have e : Extends u f t := List.subset_append_right _ _
    have hz : z ⊆ t := List.subset_append_left _ _
    exact ((ih ht (e.sub hp) (e.sub hv) hz).and
      (h.step hb ht j k n i hz (e.sub hw))).congr fun _ ↦ by
        simp only [values_map]; rfl

end Sketch

end TopologyByExample.Approachability

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.ReadRun

/-!
# Coding bounded runs from the local graphs of the tests

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr

variable {T A : Type} [LinearOrder T] {R : Ground T} {D : ℕ → Query} {N : Frame T}
    {b : T} {u v w : List (A → T)}

theorem read_coded {P : A → Prop} (h : Reads (fun _ ↦ R.cut R.bound) u P) : Coded R u P :=
  ⟨_, R.mem, [], inside_nil _, by simpa [constants] using h⟩

/-- Local hypotheses needed to read a least-witness computation. -/
structure Admissible (R : Ground T) (N : Frame T) (D : ℕ → Query) : Prop where
  sub : N.carrier ⊆ R.carrier
  lower : IsLowerSet N.carrier
  localTest : ∀ j, Local R N ((D j).eval N)

theorem Admissible.step (h : Admissible R N D) (hb : b ∈ N.carrier)
    (hu : Ranges (Iic b) u) (j k n i : ℕ) (hv : v ⊆ u) (hw : w ⊆ u) :
    Coded R u (fun a ↦ ∃ r : List T, r.length = n ∧ Inside (Iic b) r ∧
      First N (D j) k (values v a) r ∧ Sketch.single i r (values w a)) := by
  apply coded_exs (h.sub hb) n (P := fun a r ↦ First N (D j) k (values v a) r ∧
    Sketch.single i r (values w a))
  intro B f r _ hi
  let z := r ++ u.map (· ∘ f)
  have hz : Ranges (Iic b) z := Ranges.append hi (hu.comp f)
  have e : Extends u f z := List.subset_append_right _ _
  have hr : r ⊆ z := List.subset_append_left _ _
  exact ((coded_first (h.localTest j) h.lower hb (h.sub hb) k hz (e.sub hv) hr).and
    (read_coded (Sketch.read_single i hr (e.sub hw)))).congr fun _ ↦ by
      simp only [values_map]

end TopologyByExample.Approachability

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupRelations

/-!
# Independent choices from a list of closed relations

Keep the intermediate pair sequence in the splitting construction.
At each stage either coordinate can serve as the forbidden one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace

namespace TopologyByExample.BernsteinCross

open BernsteinGroup BernsteinRecursion Submodule

variable {V : Type} [AddCommGroup V] [Module ℚ V]

/-- Each pair is independent modulo both coordinates of all previous pairs. -/
def FreePairs (x y : Index → V) : Prop :=
  ∀ i, x i ∉ earlier {0} x y i ∧ ∀ q : ℚ, y i - q • x i ∉ earlier {0} x y i

/-- Make all choices before deciding which of the first coordinates to keep. -/
theorem free_pairs (R : Index → Set (V × V)) (hr : ∀ i, Splittable (R i)) :
    ∃ x y : Index → V, FreePairs x y ∧ ∀ i, (x i, y i) ∈ R i := by
  have step (i : Index) (f : ∀ j, j < i → V × V) :
      ∃ p ∈ R i, p.1 ∉ previous {0} i f ∧ ∀ q : ℚ, p.2 - q • p.1 ∉ previous {0} i f :=
    hr i _ (previous_small (countable_singleton 0) (singleton_nonempty 0) i f)
  choose choosePair spec using step
  let f := wellFounded_lt.fix (C := fun _ : Index ↦ V × V) choosePair
  let x (i : Index) := (f i).1
  let y (i : Index) := (f i).2
  have hs (i : Index) :
      f i ∈ R i ∧ x i ∉ earlier {0} x y i ∧ ∀ q : ℚ, y i - q • x i ∉ earlier {0} x y i := by
    have he : f i = choosePair i (fun j _ ↦ f j) :=
      WellFounded.fix_eq wellFounded_lt (C := fun _ ↦ V × V) choosePair i
    unfold x y
    rw [he]
    exact spec i _
  exact ⟨x, y, fun i ↦ (hs i).2, fun i ↦ (hs i).1⟩

variable {x y : Index → V}

/-- Both orders of a pair preserve the rational avoidance conditions. -/
theorem swap_avoid {H : Submodule ℚ V} {a b : V}
    (h : a ∉ H ∧ ∀ q : ℚ, b - q • a ∉ H) :
    b ∉ H ∧ ∀ q : ℚ, a - q • b ∉ H := by
  refine ⟨by simpa using h.2 0, fun q ↦ ?_⟩
  by_cases hq : q = 0
  · simpa [hq] using h.1
  intro hm
  apply h.2 q⁻¹
  have he := H.neg_mem (H.smul_mem q⁻¹ hm)
  rwa [smul_sub, inv_smul_smul₀ hq, neg_sub] at he

/-- Reversing the pair at a single index preserves independence. -/
theorem FreePairs.swap (h : FreePairs x y) (k : Index) :
    FreePairs (fun i ↦ if i = k then y i else x i) (fun i ↦ if i = k then x i else y i) := by
  let u i := if i = k then y i else x i
  let v i := if i = k then x i else y i
  have hs (i : Index) : earlier {0} u v i ≤ earlier {0} x y i := by
    refine span_le.mpr ?_
    rintro z ((hz | ⟨j, rfl⟩) | ⟨j, rfl⟩)
    · exact earlier_base {0} x y i (subset_span hz)
    · change u j.val ∈ _
      unfold u
      split
      · exact earlier_right {0} x y j.property
      exact earlier_left {0} x y j.property
    · change v j.val ∈ _
      unfold v
      split
      · exact earlier_left {0} x y j.property
      exact earlier_right {0} x y j.property
  intro i
  have hi : u i ∉ earlier {0} x y i ∧ ∀ q : ℚ, v i - q • u i ∉ earlier {0} x y i := by
    by_cases he : i = k
    · simpa only [u, v, ite_eq_left he] using swap_avoid (h i)
    simpa only [u, v, ite_eq_right he] using h i
  exact ⟨fun hm ↦ hi.1 (hs i hm), fun q hm ↦ hi.2 q (hs i hm)⟩

/-- Omitting even one first coordinate removes it from the span. -/
theorem FreePairs.omit_first (h : FreePairs x y) {S : Set Index} {k : Index} (hk : k ∉ S) :
    x k ∉ span ℚ (x '' S) := by
  let u i := if i = k then y i else x i
  have he : x k ∉ span ℚ ({0} ∪ range u) := by
    simpa [u] using excluded (h.swap k) k
  apply mt _ he
  apply span_mono
  rintro _ ⟨i, hi, rfl⟩
  have hn : i ≠ k := fun h' ↦ hk (h' ▸ hi)
  exact Or.inr ⟨i, ite_eq_right hn⟩

end TopologyByExample.BernsteinCross

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductPointed

/-!
# Pointed covers of weak products

Take a finite selection of factor labels at active coordinates
and use base values elsewhere.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type} {b : ∀ i, X i}

/-- Labels that can be read at the given tuple. -/
def labels (T : ∀ i, X i → Set (X i)) (y : Space b) : Set (Space b) :=
  {z | supp z ⊆ supp y ∧ ∀ i ∈ supp y, z.val i ∈ insert (b i) (T i (y.val i))}

theorem labels_countable {T : ∀ i, X i → Set (X i)} (hc : ∀ i y, (T i y).Countable)
    (y : Space b) : (labels T y).Countable := by
  let := (supp_finite y).to_subtype
  let R (i : supp y) := insert (b i) (T i (y.val i))
  let (i : supp y) : Countable (R i) := ((hc _ _).insert _).to_subtype
  let f (v : ∀ i, ↥(R i)) := fill b (supp_finite y) (fun i ↦ (v i).val)
  refine (countable_range f).mono ?_
  intro z hz
  let v (i : supp y) : R i := ⟨_, hz.2 _ i.property⟩
  refine ⟨v, Subtype.ext (funext fun i ↦ ?_)⟩
  by_cases hi : i ∈ supp y
  · exact fill_in (supp_finite y) _ hi
  exact (fill_out (supp_finite y) _ hi).trans
    (not_not.mp (fun hn ↦ hi (hz.1 hn)) : z.val i = b i).symm

variable [∀ i, TopologicalSpace (X i)]

theorem pointed [∀ i, T1Space (X i)] (h : ∀ i, Pointed (X i)) : Pointed (Space b) := by
  choose T hc ht using fun i ↦ pointed_iff.mp (h i)
  apply pointed_iff.mpr
  refine ⟨labels T, labels_countable hc, ?_⟩
  intro x U ho hx
  obtain ⟨F, -, V, hv, hm, he⟩ := cylinder (ho.mem_nhds hx)
  choose d hd hd' using fun i ↦ ht i _ _ (hv i) (hm i)
  let z := fill b (supp_finite x) (fun i ↦ d i)
  have hz (i) (hi : i ∈ supp x) : z.val i = d i := fill_in (supp_finite x) _ hi
  have hb (i) (hi : i ∉ supp x) : z.val i = b i := fill_out (supp_finite x) _ hi
  refine ⟨z, he z ?_, ?_⟩
  · intro i _
    by_cases hi : i ∈ supp x
    · rw [hz i hi]
      exact hd i
    rw [hb i hi, ← (not_not.mp hi : x.val i = b i)]
    exact hm i
  filter_upwards [preserve_support x, eventually_box (supp_finite x) x
    (fun i ↦ {t | d i ∈ T i t}) (fun i _ ↦ hd' i)] with y hy hy'
  refine ⟨fun i hi ↦ hy (not_not.mp fun hn ↦ hi (hb i hn)), ?_⟩
  intro i _
  by_cases hi : i ∈ supp x
  · rw [hz i hi]
    exact Or.inr (hy' i hi)
  exact Or.inl (hb i hi)

end TopologyByExample.WeakProduct

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Sizes

/-!
# Separation modulo sets of size less than a regular cardinal

Two families of size at most κ can be separated up to small errors if
every crossing has size less than κ. This is Baker and Kunen's separation
property, Corollary 4.7.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

variable {κ : Cardinal.{0}} {X I J : Type}

/-- Include one family and avoid another modulo small exceptions. -/
theorem separate (hr : κ.IsRegular) (hi : #I ≤ κ) (hj : #J ≤ κ)
    (M : I → Set X) (N : J → Set X) (h : ∀ i j, Below κ (M i ∩ N j)) :
    ∃ U, (∀ i, Below κ (M i \ U)) ∧ ∀ j, Below κ (U ∩ N j) := by
  obtain ⟨e⟩ := index_embedding hi
  obtain ⟨f⟩ := index_embedding hj
  let U := {x | ∃ i, x ∈ M i ∧ ∀ j, x ∈ N j → e i ≤ f j}
  refine ⟨U, fun i ↦ ?_, fun j ↦ ?_⟩
  · let J' := f ⁻¹' Iio (e i)
    have hJ : #J' < κ := Below.preimage (mk_initial (e i)) f.injective
    apply Below.mono (below_iUnion hr hJ (f := fun j : J' ↦ M i ∩ N j) fun j ↦ h i j)
    rintro x ⟨hx, ht⟩
    by_contra he
    refine ht ⟨i, hx, fun j hj ↦ not_lt.mp fun hlt ↦ ?_⟩
    exact he (mem_iUnion.mpr ⟨⟨j, hlt⟩, hx, hj⟩)
  · let I' := e ⁻¹' Iic (f j)
    have hI : #I' < κ := Below.preimage (mk_closed_initial hr.aleph0_le (f j)) e.injective
    apply Below.mono (below_iUnion hr hI (f := fun i : I' ↦ M i ∩ N j) fun i ↦ h i j)
    rintro x ⟨⟨i, hx, ht⟩, hj⟩
    exact mem_iUnion.mpr ⟨⟨i, ht j hj⟩, hx, hj⟩

end TopologyByExample.WeakPPoints

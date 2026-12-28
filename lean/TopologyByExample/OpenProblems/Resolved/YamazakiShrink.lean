/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.GridProperties
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Tactic.Choose

/-!
# Shrinking countable covers in a normal countably paracompact space

Group a locally finite refinement by a choice of containing cover members.
For every point only finitely many indices occur, so the point-finite
shrinking lemma applies directly to this countably indexed cover.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.Yamazaki

/-- Shrink the given countable cover without changing the index set. -/
public theorem shrink {X : Type} [TopologicalSpace X] [NormalSpace X]
    [CountablyParacompactSpace X] (U : ℕ → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ W : ℕ → Set X, (∀ i, IsOpen (W i) ∧ closure (W i) ⊆ U i) ∧ ∀ x, ∃ i, x ∈ W i := by
  classical
  have cover : ⋃₀ range U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := hc x
    exact mem_sUnion.mpr ⟨U i, mem_range_self _, hi⟩
  obtain ⟨V, hv, hvu, hf, hr⟩ :=
    CountablyParacompactSpace.locallyFinite_refinement (range U) (countable_range U)
      (by rintro _ ⟨i, rfl⟩; exact ho i) cover
  have pick (v : V) : ∃ i, v.val ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hr _ v.property
    exact ⟨i, hi⟩
  choose p hp using pick
  let A (i : ℕ) := ⋃ v : V, ⋃ _ : p v = i, v.val
  have ha (i) : IsOpen (A i) := isOpen_iUnion fun v ↦ isOpen_iUnion fun _ ↦ hv _ v.property
  have hsub (i) : A i ⊆ U i := by
    intro x hx
    obtain ⟨v, rfl, hvx⟩ := mem_iUnion₂.mp hx
    exact hp v hvx
  have fin (x) : {i | x ∈ A i}.Finite := by
    refine ((hf.point_finite x).image p).subset ?_
    intro i hi
    obtain ⟨v, hvp, hvx⟩ := mem_iUnion₂.mp (show x ∈ A i from hi)
    exact ⟨v, hvx, hvp⟩
  have cov : ⋃ i, A i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, hv', hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ V from hvu.symm ▸ mem_univ x)
    exact mem_iUnion.mpr ⟨p ⟨v, hv'⟩, mem_iUnion₂.mpr ⟨⟨v, hv'⟩, rfl, hx⟩⟩
  obtain ⟨W, hw, hopen, hclosed⟩ := exists_iUnion_eq_closure_subset ha fin cov
  exact ⟨W, fun i ↦ ⟨hopen i, (hclosed i).trans (hsub i)⟩,
    fun x ↦ mem_iUnion.mp (show x ∈ ⋃ i, W i from hw.symm ▸ mem_univ x)⟩

end TopologyByExample.OpenProblems.Resolved.Yamazaki

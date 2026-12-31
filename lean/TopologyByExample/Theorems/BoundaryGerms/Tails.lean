/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.TinyBundle028
import Mathlib.Tactic.TypeStar

/-!
# Countable metacompactness via images of decreasing closed sets

A countable set of exceptional fibres can be covered point by
point. Off those fibres the complements of the coordinate
closures give an increasing cover by countable unions of
closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Tails

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

omit [TopologicalSpace X] [TopologicalSpace Y] in
theorem small_preimage {f : X → Y} (hf : ∀ y, (f ⁻¹' {y}).Countable)
    {S : Set Y} (hs : S.Countable) : (f ⁻¹' S).Countable := by
  refine (hs.biUnion (t := fun y _ ↦ f ⁻¹' {y}) (fun y _ ↦ hf y)).mono ?_
  exact fun x hx ↦ mem_iUnion₂.mpr ⟨f x, hx, rfl⟩

theorem countably_metacompact [T1Space X] [GDeltaSpace Y] {f : X → Y}
    (hf : Continuous f) (hc : ∀ y, (f ⁻¹' {y}).Countable)
    (ht : ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) → Antitone F → ⋂ n, F n = ∅ →
      (⋂ n, closure (f '' F n)).Countable) : CountablyMetacompactSpace X := by
  apply countablyMetacompactSpace_of_exists_closed_shrinking
  intro G hg ho hu
  let F (n : ℕ) := (G n)ᶜ
  let B (n : ℕ) := closure (f '' F n)
  let E := f ⁻¹' ⋂ n, B n
  have hs : E.Countable := small_preimage hc (ht F (fun n ↦ (ho n).isClosed_compl)
    (fun _ _ h ↦ compl_subset_compl.mpr (hg h)) (by simp [F, ← compl_iUnion, hu]))
  have := hs.to_subtype
  obtain ⟨e, hi⟩ := Countable.exists_injective_nat E
  choose V hv he using fun n ↦ (GDeltaSpace.out (show IsClosed (B n)
    from isClosed_closure)).eq_iInter_nat
  let P (n : ℕ) := Subtype.val '' (e ⁻¹' Iic n) ∩ G n
  let A (n k : ℕ) := f ⁻¹' (V n k)ᶜ
  have ha (n k : ℕ) : A n k ⊆ G n := by
    intro x hx
    by_contra hn
    have hm : f x ∈ B n := subset_closure (mem_image_of_mem _ (show x ∈ F n from hn))
    rw [he] at hm
    exact hx (mem_iInter.mp hm k)
  refine ⟨fun n ↦ P n ∪ ⋃ i ∈ Iic n, ⋃ k ∈ Iic n, A i k,
    fun n ↦ ?_, fun n ↦ ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · have hp : (P n).Finite :=
      (((finite_Iic n).preimage hi.injOn).image Subtype.val).subset inter_subset_left
    exact hp.isClosed.union ((finite_Iic n).isClosed_biUnion fun i _ ↦
      (finite_Iic n).isClosed_biUnion fun k _ ↦ (hv i k).isClosed_compl.preimage hf)
  · exact union_subset inter_subset_right (iUnion₂_subset fun i h ↦
      iUnion₂_subset fun k _ ↦ (ha i k).trans (hg h))
  by_cases hx : x ∈ E
  · obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hu x
    exact mem_iUnion.mpr ⟨max i (e ⟨x, hx⟩), Or.inl
      ⟨⟨⟨x, hx⟩, le_max_right i (e ⟨x, hx⟩), rfl⟩, hg (le_max_left _ _) hi⟩⟩
  change f x ∉ ⋂ n, B n at hx
  simp only [he, mem_iInter, not_forall] at hx
  obtain ⟨i, k, h⟩ := hx
  exact mem_iUnion.mpr ⟨max i k, Or.inr (mem_iUnion₂.mpr ⟨i, le_max_left i k,
    mem_iUnion₂.mpr ⟨k, le_max_right i k, h⟩⟩)⟩

end Tails

end TopologyByExample.BoundaryGerms

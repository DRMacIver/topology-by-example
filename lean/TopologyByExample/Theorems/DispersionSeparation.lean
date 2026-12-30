/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Separation in homogeneous spaces with a countable dispersion set

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousDispersion

noncomputable section

variable {X : Type*} [TopologicalSpace X]

/-- The other points comparable with x in the specialisation preorder. -/
private def neighbours (x : X) := {y | x ≠ y ∧ (x ⤳ y ∨ y ⤳ x)}

private theorem map_neighbours (e : X ≃ₜ X) {x y : X} (hy : y ∈ neighbours x) :
    e y ∈ neighbours (e x) :=
  ⟨e.injective.ne hy.1, hy.2.imp (fun h => h.map e.continuous) (fun h => h.map e.continuous)⟩

private theorem hits {D : Set X} (hd : IsTotallyDisconnected Dᶜ)
    {x y : X} (h : x ⤳ y) (hn : x ≠ y) (hx : x ∉ D) (hy : y ∉ D) : False := by
  have hp : IsPreconnected ({x, y} : Set X) := by
    apply isPreconnected_singleton.subset_closure (singleton_subset_iff.mpr (mem_insert _ _))
    exact insert_subset (subset_closure (mem_singleton _)) (singleton_subset_iff.mpr
      (specializes_iff_mem_closure.mp h))
  exact hn (hd _ (insert_subset hx (singleton_subset_iff.mpr hy))
    hp (mem_insert _ _) (mem_insert_of_mem _ rfl))

/-- A point off the dispersion set has at most countably many neighbours.
By homogeneity this holds everywhere. Unless the space is T₁, every
point off the dispersion set has a neighbour in the dispersion set. -/
theorem countable [HomogeneousSpace X] [HasCountableDispersionSet X] (ht : ¬ T1Space X) :
    Countable X := by
  classical
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  by_cases h : D = univ
  · exact countable_univ_iff.mp (h ▸ hc)
  obtain ⟨a, ha⟩ :=
    not_forall.mp (show ¬ ∀ x : X, x ∈ D from fun ha => h (eq_univ_of_forall ha))
  have sub {x : X} (hx : x ∉ D) : neighbours x ⊆ D := by
    intro y hy
    by_contra hn
    exact hy.2.elim (fun h => hits hd h hy.1 hx hn)
      (fun h => hits hd h (Ne.symm hy.1) hn hx)
  have small (x : X) : (neighbours x).Countable := by
    obtain ⟨e, he⟩ := HomogeneousSpace.out a x
    apply (hc.image e).mono
    intro y hy
    refine ⟨e.symm y, sub ha ?_, e.apply_symm_apply y⟩
    have hm := map_neighbours e.symm hy
    rwa [← he, e.symm_apply_apply] at hm
  rw [t1Space_iff_specializes_imp_eq] at ht
  push Not at ht
  obtain ⟨u, v, huv, hn⟩ := ht
  apply countable_univ_iff.mp
  apply (hc.union (hc.biUnion fun d _ => small d)).mono
  intro x _
  by_cases hx : x ∈ D
  · exact Or.inl hx
  obtain ⟨e, rfl⟩ := HomogeneousSpace.out u x
  have hv := map_neighbours e (show v ∈ neighbours u from ⟨hn, Or.inl huv⟩)
  exact Or.inr (mem_iUnion₂.mpr ⟨e v, sub hx hv, (Ne.symm hv.1), hv.2.symm⟩)

end

end TopologyByExample.HomogeneousDispersion

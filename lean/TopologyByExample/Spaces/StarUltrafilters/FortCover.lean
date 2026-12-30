/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.WeakCover
public import TopologyByExample.Spaces.StarUltrafilters.ExamplePartition
public import TopologyByExample.Theorems.GDeltaLindelof

/-!
# Weak Lindelöfness for the Fort target

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

theorem finite_outside {U : Set Target} (hu : IsOpen U) (hi : (OnePoint.infty : Target) ∈ U) :
    Uᶜ.Finite := by
  have h := ((OnePoint.isOpen_iff_of_mem hi).mp hu).2.finite_of_discrete
  refine (h.image (fun j : Labels ↦ (j : Target))).subset fun x hx ↦ ?_
  induction x using OnePoint.rec with
  | infty => exact False.elim (hx hi)
  | coe j => exact ⟨j, hx, rfl⟩

theorem countable_outside {U : Set Target} (hu : IsGδ U) (hi : (OnePoint.infty : Target) ∈ U) :
    Uᶜ.Countable := by
  obtain ⟨V, hv, rfl⟩ := isGδ_iff_eq_iInter_nat.mp hu
  rw [compl_iInter]
  exact countable_iUnion fun n ↦ (finite_outside (hv n) (mem_iInter.mp hi n)).countable

theorem lindelof_modification : LindelofGDeltaModification Target := by
  apply LindelofGDeltaModification.iff_covers.mpr
  intro G hg hc
  have hm (k : Target) : ∃ U ∈ G, k ∈ U := mem_sUnion.mp (hc.symm ▸ mem_univ k : k ∈ ⋃₀ G)
  choose U hu hk using hm
  let p : Target := OnePoint.infty
  refine ⟨insert (U p) (U '' (U p)ᶜ), insert_subset (hu _) (image_subset_iff.mpr
    fun k _ ↦ hu k), ((countable_outside (hg _ (hu _)) (hk _)).image U).insert _,
    eq_univ_of_forall fun k ↦ mem_sUnion.mpr ?_⟩
  by_cases h : k ∈ U (OnePoint.infty : Target)
  · exact ⟨_, mem_insert _ _, h⟩
  exact ⟨U k, mem_insert_of_mem _ (mem_image_of_mem _ h), hk k⟩

theorem weakly_lindelof : WeaklyLindelofSpace Example := by
  refine weak_dense_sections lindelof_modification
    (ccc_pi_of_separable (Y := fun _ : firstScale.Column ↦ Bool)) ?_ (inducing code)
  intro k
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨y, hy⟩
  obtain ⟨F, hf, hx⟩ := window (isOpen_univ.prod ho)
    (show (k, y) ∈ (univ : Set Target) ×ˢ U from ⟨trivial, hy⟩)
  obtain ⟨x, hk, he⟩ := realize code k F
    ((Cardinal.le_aleph0_iff_set_countable.mpr hf.countable).trans firstScale.bound_infinite) y
  exact ⟨_, (hx _ hk he).2, x, Prod.ext hk rfl⟩

end

end TopologyByExample.StarUltrafilters

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWRegularTrace
public import TopologyByExample.Theorems.AlphaCwhTypeShrink
import all TopologyByExample.Theorems.AlphaCwhTypeShrink

/-!
# Regularity of collectionwise Hausdorff T₁ W-spaces

A shrinking obstruction in a W-space determines a sequence of closed
points in the closed set. The family of their singletons is locally
finite. Its range can therefore be expanded together with a closed
specialisation of the point we wish to separate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WSpace

open CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X] [WSpace X] [CollectionwiseHausdorffSpace X]

/-- Closed specialisations suffice to shrink around points whose
closures miss a prescribed closed set. -/
theorem separate_collectionwise
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X))
    {F : Set X} {x : X} (hf : IsClosed F) (hd : Disjoint (closure {x}) F) :
    SeparatedNhds {x} F := by
  by_contra hn
  obtain ⟨B, hB, he, hb⟩ := shrinking_obstruction hn
  have hex (n : ℕ) : ∃ y ∈ F, IsClosed ({y} : Set X) ∧ y ∈ closure (B n) := by
    obtain ⟨z, hz, hzF⟩ := he n
    obtain ⟨y, hy, hc⟩ := pts z
    have hs := specializes_iff_mem_closure.mpr hy
    exact ⟨y, hs.mem_closed hf hzF, hc, hs.mem_closed isClosed_closure hz⟩
  choose y hy hc hcl using hex
  have hfin : LocallyFinite (fun n ↦ ({y n} : Set X)) := by
    intro z
    by_cases hz : z ∈ F
    · obtain ⟨U, V, hu, hv, hx, hzv, huv⟩ := separate_of_closedPoints pts
        (hd.mono_right (closure_minimal (singleton_subset_iff.mpr hz) hf))
      obtain ⟨N, hN⟩ := hb _ (hu.mem_nhds (hx rfl))
      refine ⟨V, hv.mem_nhds (hzv rfl), (finite_Iio N).subset ?_⟩
      rintro n ⟨_, rfl, hnv⟩
      exact lt_of_not_ge fun h ↦ disjoint_left.mp (huv.closure_left hv)
        (closure_mono ((hB h).trans hN) (hcl n)) hnv
    refine ⟨Fᶜ, hf.isOpen_compl.mem_nhds hz, finite_empty.subset ?_⟩
    rintro n ⟨_, rfl, hnf⟩
    exact (hnf (hy n)).elim
  have hd' : IsClosed (range y) ∧ IsDiscrete (range y) := by
    apply isClosed_and_isDiscrete_iff_forall_not_accPt.mpr
    intro z hz
    obtain ⟨_, ⟨h, i, rfl⟩, hne⟩ := accPt_iff_nhds.mp hz _ (hfin.iInter_compl_mem_nhds hc z)
    exact mem_iInter₂.mp h i hne.symm rfl
  obtain ⟨U, V, hu, hv, hxu, hyV, huv⟩ := separate_discrete pts hd'.1 hd'.2
    (hd.mono_right (range_subset_iff.mpr hy))
  obtain ⟨n, hn⟩ := hb _ (hu.mem_nhds (hxu rfl))
  exact disjoint_left.mp (huv.closure_left hv) (closure_mono hn (hcl n)) (hyV (mem_range_self n))

/-- Each point is its own closed specialisation. -/
theorem regular_collectionwise [T1Space X] : RegularSpace X := by
  constructor
  intro F x hf hx
  have pts (y : X) : ∃ p ∈ closure ({y} : Set X), IsClosed ({p} : Set X) :=
    ⟨y, subset_closure rfl, isClosed_singleton⟩
  have hd : Disjoint (closure {x}) F := by
    rw [isClosed_singleton.closure_eq]
    exact disjoint_singleton_left.mpr hx
  simpa only [nhdsSet_singleton] using (separate_collectionwise pts hf hd).disjoint_nhdsSet.symm

end TopologyByExample.WSpace

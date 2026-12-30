/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.RegularStarExtent
import TopologyByExample.Theorems.StarCoverFeeble
import TopologyByExample.Theorems.StarCoverMultiplicity
import Mathlib.Topology.Baire.Lemmas

/-!
# Star-compact Moore spaces under CH

Theorem 2.2.8 of van Douwen, Reed, Roscoe and Tree, *Star covering properties*.
For separability we apply the Baire property to the closed sets where one level
of the development has small stars.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.TbeOp1297

variable {X : Type} [TopologicalSpace X]

private theorem developable (h : IsMooreSpace X) : Develop.Developable X := by
  obtain ⟨G, ho, hb⟩ := h.2.2
  choose V hv hx using fun n ↦ StarCover.covered (ho n).2
  refine ⟨V, fun n x ↦ ⟨(ho n).1 _ (hv n x), hx n x⟩, fun x U hu ↦ ?_⟩
  obtain ⟨n, hn⟩ := hb x (interior U) isOpen_interior (mem_interior_iff_mem_nhds.mpr hu)
  exact ⟨n, fun y hxy _ hz ↦ interior_subset (hn ⟨_, ⟨hv n y, hxy⟩, hz⟩)⟩

private theorem separable [RegularSpace X] [T1Space X] [Develop.Developable X]
    (h : StarCover.StarCompact X) : SeparableSpace X := by
  have : BaireSpace X := h.feeblyCompact.baire FeeblyCompactBaire.quasiRegular_of_regularSpace
  obtain ⟨V, ho, hb⟩ := Develop.Developable.out (X := X)
  choose A hf hh using fun m n ↦ StarCover.FamilyStar.elim (b := .finite) h
    (fun x ↦ V m x ∩ V n x) (fun x ↦ (ho m x).1.inter (ho n x).1)
    (fun x ↦ ⟨x, (ho m x).2, (ho n x).2⟩)
  refine ⟨⋃ m, ⋃ n, A m n, countable_iUnion fun m ↦ countable_iUnion fun n ↦
    (show (A m n).Finite from hf m n).countable, dense_iff_inter_open.mpr ?_⟩
  intro U hu hne
  let F (m : ℕ) := {z : X | ∀ y, z ∈ V m y → V m y ⊆ U}
  have hclosed (m) : IsClosed (F m) := by
    refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_)
    obtain ⟨y, hy⟩ := not_forall.mp (show ¬ ∀ y, z ∈ V m y → V m y ⊆ U from hz)
    obtain ⟨hm, hs⟩ := not_imp.mp hy
    exact Filter.mem_of_superset ((ho m y).1.mem_nhds hm) fun _ hw he ↦ hs (he y hw)
  have hc : (⋃ m, Uᶜ ∪ F m) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ U
    · obtain ⟨m, hm⟩ := hb x U (hu.mem_nhds hx)
      exact mem_iUnion.mpr ⟨m, Or.inr hm⟩
    exact mem_iUnion.mpr ⟨0, Or.inl hx⟩
  obtain ⟨x, hx, hx'⟩ := (dense_iUnion_interior_of_closed
    (fun m ↦ hu.isClosed_compl.union (hclosed m)) hc).inter_open_nonempty U hu hne
  obtain ⟨m, hm⟩ := mem_iUnion.mp hx'
  obtain ⟨n, hn⟩ := hb x _ ((hu.inter isOpen_interior).mem_nhds ⟨hx, hm⟩)
  obtain ⟨i, hi, j, hj, z, hz, hz'⟩ := hh m n x
  have hzu := hn i hi.2 hz.2
  have hzF : z ∈ F m := (interior_subset hzu.2).resolve_left (not_not.mpr hzu.1)
  exact ⟨j, hzF j hz'.1 (ho m j).2, mem_iUnion₂.mpr ⟨m, n, hj⟩⟩

/-- Under CH every star-compact Moore space is compact (TBE-OP-1297). -/
public theorem proved (hCH : continuum.{0} = aleph 1) :
    SetTheoreticFlagship.ReedStarcompactMooreCompact := by
  intro X t hm hs
  have : RegularSpace X := hm.1
  have : T1Space X := hm.2.1
  have : Develop.Developable X := developable hm
  have h : StarCover.StarCompact X := hs
  have := separable h
  have : FirstCountableTopology X := Develop.first
  have : RadialSpace X := CompactHausdorff.frechetUrysohn_radial
  have hsize : #X ≤ 𝔠 := CompactHausdorff.t2_radial_separable_cardAtMostContinuum
  have : Develop.Semi X := Develop.semi
  have : Develop.Symmetrizable X := Develop.symm
  have : HereditarilyLindelofSpace X := by
    apply Develop.hereditary_of_symm_extent
    apply countableExtent_iff.mpr
    intro D hc hd
    by_contra hn
    exact h.no_closedDiscreteContinuum hsize
      ⟨D, hc, hd, hCH.le.trans (not_lt.mp fun he ↦
        hn (le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp he)))⟩
  have : ParacompactSpace X := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact h.compact_of_paracompact

end TopologyByExample.OpenProblems.Resolved.TbeOp1297

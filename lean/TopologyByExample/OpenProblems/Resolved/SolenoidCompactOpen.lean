/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Theorems.SolenoidProducts
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Operators.Product

/-!
# Compact-open inversion on a solenoid times the line

Enlarging compact sets to connected strips controls the inverse images under
nearby homeomorphisms even when the compact factor fails local connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SolenoidCompactOpen

open HomeoGroups FrontierMined PolishSpaces

private theorem inversion (X : Type) [TopologicalSpace X] [T2Space X] [LocallyCompactSpace X]
    (enlarge : ∀ K : Set X, IsCompact K →
      ∃ L : Set X, IsCompact L ∧ IsPreconnected L ∧ (interior L).Nonempty ∧ K ⊆ L) :
    CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have cont : Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) :=
    continuous_induced_dom
  constructor
  · rw [continuous_induced_rng]
    exact ContinuousMap.continuous_comp'.comp
      ((cont.comp continuous_fst).prodMk (cont.comp continuous_snd))
  rw [continuous_induced_rng]
  change Continuous (fun f : X ≃ₜ X ↦ f.symm.toContinuousMap)
  rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
  rintro _ ⟨K, hk, U, hu, rfl⟩
  apply isOpen_iff_forall_mem_open.mpr
  intro f hf
  change MapsTo f.symm K U at hf
  obtain ⟨L, hl, hc, ⟨y, hy⟩, hkl⟩ := enlarge K hk
  obtain ⟨B, hb, hi⟩ := exists_compact_superset (hl.image f.symm.continuous)
  let W (A V : Set X) := {g : X ≃ₜ X | MapsTo g A V}
  have ho {A V : Set X} (ha : IsCompact A) (hv : IsOpen V) : IsOpen (W A V) :=
    (ContinuousMap.isOpen_setOfPred_mapsTo ha hv).preimage cont
  have hbd : IsCompact (B \ interior B) := hb.inter_right isOpen_interior.isClosed_compl
  have hbu : IsCompact (B \ U) := hb.inter_right hu.isClosed_compl
  refine ⟨W {f.symm y} (interior L) ∩ W (B \ interior B) Lᶜ ∩ W (B \ U) Kᶜ, ?_,
    ((ho isCompact_singleton isOpen_interior).inter
      (ho hbd hl.isClosed.isOpen_compl)).inter (ho hbu hk.isClosed.isOpen_compl), ?_⟩
  · rintro g ⟨⟨hg, hbdg⟩, hgk⟩
    have hconn := hc.image g.symm g.symm.continuous.continuousOn
    have hs : g.symm '' L ⊆ interior B ∪ Bᶜ := by
      rintro _ ⟨x, hx, rfl⟩
      by_cases h : g.symm x ∈ B
      · left
        by_contra hn
        exact hbdg ⟨h, hn⟩ (by simpa using hx)
      exact Or.inr h
    have hm : (g.symm '' L ∩ interior B).Nonempty :=
      ⟨f.symm y, ⟨_, interior_subset (hg rfl), g.symm_apply_apply _⟩,
        hi (mem_image_of_mem _ (interior_subset hy))⟩
    have sub := hconn.subset_left_of_subset_union isOpen_interior hb.isClosed.isOpen_compl
      (disjoint_compl_right.mono_left interior_subset) hs hm
    intro x hx
    change g.symm x ∈ U
    by_contra h
    exact hgk ⟨interior_subset (sub (mem_image_of_mem _ (hkl hx))), h⟩
      (by simpa using hx)
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · rintro _ rfl
    simpa using hy
  · intro x hx h
    exact hx.2 (hi ⟨f x, h, f.symm_apply_apply _⟩)
  intro x hx h
  exact hx.2 (by simpa using hf h)

private abbrev S := DyadicSolenoid.Space
private abbrev Y := S × ℝ

private theorem operations : CompactOpenHomeoGroup Y := by
  apply inversion
  intro K hk
  obtain ⟨r, hr⟩ := (hk.image (continuous_snd.abs)).bddAbove
  let R := |r| + 1
  have hR : 0 < R := by unfold R; positivity
  refine ⟨univ ×ˢ Icc (-R) R, isCompact_univ.prod isCompact_Icc,
    isPreconnected_univ.prod isPreconnected_Icc, ?_, ?_⟩
  · refine ⟨(1, 0), interior_maximal ?_ (isOpen_univ.prod isOpen_Ioo)
      ⟨trivial, neg_lt_zero.mpr hR, hR⟩⟩
    exact prod_mono Subset.rfl Ioo_subset_Icc_self
  intro p hp
  have h : |p.2| ≤ r := hr (mem_image_of_mem _ hp)
  exact ⟨trivial, abs_le.mp (h.trans ((le_abs_self r).trans (by unfold R; linarith)))⟩

private theorem not_two : ¬ StronglyTwoHomogeneousSpace Y := by
  intro h
  have hn : ¬ PathPreconnectedSpace Y := fun hp ↦
    DyadicSolenoid.not_pathPreconnectedSpace (pathPreconnectedSpace_prod_iff.mp hp).1
  exact DyadicSolenoid.not_totallyPathDisconnectedSpace
    (totallyPathDisconnectedSpace_prod_iff.mp
      (stronglyTwoHomogeneous_not_pathPreconnected_totallyPathDisconnected hn)).1

private theorem groupable : AdmitsTopologicalGroupStructure Y := by
  have := dyadicSolenoid_admitsTopologicalGroupStructure
  have := realLine_admitsTopologicalGroupStructure
  exact prod_admitsTopologicalGroupStructure

/-- The solenoid times the line is transitive with nontrivial stabilizers. -/
public theorem op11539 : HomeomorphismObstructionRowMUA11539 := by
  have := groupable
  have : BihomogeneousSpace Y := admitsTopologicalGroupStructure_bihomogeneous
  have : HomogeneousSpace Y := bihomogeneous_homogeneous
  have : BihomogeneousSpace S := Solutions.SolenoidProducts.solenoid_bihomogeneous
  have : HomogeneousSpace S := bihomogeneous_homogeneous
  exact ⟨Y, inferInstance, inferInstance, operations, not_two,
    prod_not_uniquelyHomogeneous_left dyadicSolenoid_not_uniquelyHomogeneous,
    homogeneous_openOrbits, Solutions.SolenoidProducts.solenoidReal_not_compact,
    inferInstance, inferInstance⟩

/-- Translations on the line give homeomorphisms of infinite order. -/
public theorem op11563 : HomeomorphismObstructionRowMUA11563 :=
  ⟨Y, inferInstance, inferInstance, fun _ ↦ real_not_torsion
    (prod_torsion_reflects (X := S)).2, operations, not_two, groupable,
    Solutions.SolenoidProducts.solenoidReal_not_compact, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.SolenoidCompactOpen

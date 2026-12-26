/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Tree
public import TopologyByExample.Theorems.PfaCompactness.Dichotomy
import TopologyByExample.Theorems.PiCharacterTransfers
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
import TopologyByExample.Cardinals.Inequalities

/-!
# Countable character in compact spaces of small weight

A countable neighbourhood base in a Gδ subspace lifts to one in the ambient
countably compact regular T₁ space. In a compact countably tight Hausdorff
space a small weight then implies a dense set of countable character points.
PFA gives sequentiality at these weights by C-closedness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ

namespace TopologyByExample.CompactHausdorff

open CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X]

/-- In a countably compact regular T₁ space, countable character in a Gδ subspace
implies countable character in the ambient space. -/
theorem countable_character_of_isGδ [CountablyCompactSpace X] [T3Space X]
    {H : Set X} (hg : IsGδ H) {x : H} (hx : (𝓝 x).IsCountablyGenerated) :
    (𝓝 x.val).IsCountablyGenerated := by
  obtain ⟨U, ho, hu⟩ := hg.eq_iInter_nat
  obtain ⟨V, hv, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  choose W hw hwv using fun n ↦ isOpen_induced_iff.mp (hv n).2
  have hn (n : ℕ) : U n ∩ W n ∈ 𝓝 x.val := by
    have hm : x.val ∈ U n := mem_iInter.mp (hu ▸ x.property) n
    have hw' : x ∈ (Subtype.val : H → X) ⁻¹' W n := (hwv n).symm ▸ (hv n).1
    exact ((ho n).inter (hw n)).mem_nhds ⟨hm, hw'⟩
  choose F hf hfc hfu using fun n ↦ exists_mem_nhds_isClosed_subset (hn n)
  have huniq (y : X) (hy : ∀ n, y ∈ F n) : y = x.val := by
    have hym : y ∈ H := hu.symm ▸ mem_iInter.mpr fun n ↦ (hfu n (hy n)).1
    let z : H := ⟨y, hym⟩
    by_contra hne
    have h : x ∈ ({z} : Set H)ᶜ := fun he ↦ hne (congrArg Subtype.val he.symm)
    obtain ⟨n, hs⟩ := hb.mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds h)
    have hz : z ∈ V n := hwv n ▸ (show z ∈ (Subtype.val : H → X) ⁻¹' W n from
      (hfu n (hy n)).2)
    exact hs hz rfl
  let B (n : ℕ) := ⋂ i ∈ Finset.range n, F i
  refine HasCountableBasis.isCountablyGenerated (s := B) (p := fun _ ↦ True)
    ⟨⟨fun O ↦ ⟨fun hO ↦ ?_, ?_⟩⟩, to_countable _⟩
  · obtain ⟨A, ha, hao, hxa⟩ := mem_nhds_iff.mp hO
    by_contra! h
    choose y hy hyo using fun n ↦ not_subset.mp (h n trivial)
    obtain ⟨z, -, hz⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt y
      (Eventually.of_forall fun _ ↦ mem_univ _)
    have hza := hao.isClosed_compl.mem_of_mapClusterPt hz
      (Eventually.of_forall fun n ↦ fun hy' ↦ hyo n (ha hy'))
    refine hza ((huniq z ?_).symm ▸ hxa)
    intro i
    apply (hfc i).mem_of_mapClusterPt hz
    filter_upwards [eventually_gt_atTop i] with n hni
    exact mem_iInter₂.mp (hy n) i (Finset.mem_range.mpr hni)
  · rintro ⟨n, -, hs⟩
    exact mem_of_superset ((biInter_finset_mem _).mpr fun i _ ↦ hf i) hs

variable [CompactSpace X] [T2Space X] [CountablyTightSpace X]

/-- A countably tight compact Hausdorff space of weight below the covering number
of the meagre ideal has a dense set of points of countable character. -/
theorem dense_countable_character_of_compact
    (hw : Cardinals.weight X < lift.{u} meagreCoveringNumber) :
    Dense {x : X | CardinalFunctions.localCharacter x ≤ ℵ₀} := by
  have hd := dense_countable_character_of_weight_lt_covering hw
    (show Dense {x : X | ∃ B, Sapirovskii.IsLocalPiBase x B ∧ B.Countable} from
      fun x ↦ subset_closure (CountablePiCharacter.of_compact.out x))
  exact hd.mono fun x h ↦ (localCharacter_le_aleph0_iff_isCountablyGenerated x).mpr h

/-- Under Martin's axiom at ℵ₁ a compact countably tight Hausdorff space of
weight at most ℵ₁ has a dense set of points of countable character. -/
theorem dense_countable_character_of_ma (hma : SetTheory.MartinsAxiomKappa ℵ₁)
    (hw : Cardinals.weight X ≤ ℵ₁) : Dense {x : X | CardinalFunctions.localCharacter x ≤ ℵ₀} := by
  apply dense_countable_character_of_compact
  apply hw.trans_lt
  have h : ℵ₁ < meagreCoveringNumber := lt_of_le_of_ne aleph_one_le_meagreCoveringNumber
    (maAlephOne_implies_not_meagreCoveringNumber_eq_aleph_one hma).symm
  simpa using lift_lt.{0, u}.mpr h

/-- Under PFA a countably tight compact Hausdorff space of weight below the
covering number of the meagre ideal is sequential. -/
theorem sequential_of_pfa_weight_lt_covering (hp : SetTheory.PFA)
    (hw : Cardinals.weight X < lift.{u} meagreCoveringNumber) : SequentialSpace X := by
  apply sequentialSpace_of_isCClosed_exists_localCharacter_le_aleph0 (isCClosed_of_pfa hp)
  intro F hf hn
  have : Nonempty F := hn.to_subtype
  have : CompactSpace F := isCompact_iff_compactSpace.mp hf.isCompact
  have : CountablyTightSpace F := CountablyTightSpace.subtype F
  exact (dense_countable_character_of_compact
    ((Cardinals.weight_subtype_le F).trans_lt hw)).nonempty

/-- For sequentiality under PFA, it suffices to bound the weights of closures
of countable subsets by cardinals below the covering number of the meagre ideal. -/
theorem sequential_of_pfa_closure_weight_lt_covering (hp : SetTheory.PFA)
    (hw : ∀ D : Set X, D.Countable → Cardinals.weight (closure D) <
      lift.{u} meagreCoveringNumber) : SequentialSpace X := by
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  obtain ⟨D, hd, hc, hxd⟩ := CountablyTightSpace.out _ x hx
  let K := closure D
  have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : CountablyTightSpace K := CountablyTightSpace.subtype K
  have : SequentialSpace K := sequential_of_pfa_weight_lt_covering hp (hw D hc)
  have hcl : IsClosed ((Subtype.val : K → X) ⁻¹' A) :=
    (ha.preimage continuous_subtypeVal.seqContinuous).isClosed
  have hsub : K ⊆ A := by
    refine closure_minimal (t := K ∩ A) (subset_inter subset_closure hd)
      ?_ |>.trans inter_subset_right
    have h' : IsClosed K := isClosed_closure
    simpa only [image_preimage_eq_inter_range, Subtype.range_val, inter_comm] using
      h'.isClosedMap_subtypeVal _ hcl
  exact hsub hxd

end TopologyByExample.CompactHausdorff

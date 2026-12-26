/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.OpenProblems.Resolved.QueryEngineHalfAwardsDiamondA
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TranslatedPropertyRules
import TopologyByExample.OpenProblems.Solutions.QueryEngineIndependence
import TopologyByExample.Theorems.CompactTestTightness
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.TowerPerfectlyNormal
import TopologyByExample.Theorems.UniverseProperties.SigmaCentredTower
import TopologyByExample.Theorems.UniverseProperties.SmallCharacterSubsequence

/-!
# Topological properties of universes: tightness and sequences in compacta

Rules with conclusion `A`, `B` or `J` or the negation of one of them: countably tight compacta are
sequential (`A`), completely normal compacta are sequentially compact (`B`), and separable
completely normal compacta are countably tight (`J`). A theorem is named after its rule.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set TopologicalSpace Topology

namespace TopologyByExample.UniverseProperty

open CardinalCharacteristics OpenProblems.Solutions UniversePrinciple

/-! ### The property `A` -/

/-- Rule `pfa, tower-number-continuum => A`. -/
theorem PF_and_TC_imp_A (hp : PF) (ht : TC) : A := fun _ _ _ _ _ ↦
  CompactHausdorff.sequential_of_pfa_tower_t2_weaklyLocallyCompact hp ht

/-- Rule `diamond => ~A`. -/
theorem Dia_imp_not_A (h : Dia) : ¬A := fun ha ↦
  A_iff_catalogue.mp ha (QueryEngineIndependence.op1340_of_diamond h)

/-! ### The property `J` -/

/-- Rule `E => J`. -/
theorem E_imp_J (h : E) : J :=
  separableCompletelyNormalTightness_of_no_qSet (E_iff.mp h)

/-- Rule `X => J`. -/
theorem X_imp_J (h : X) : J := E_imp_J (X_imp_E h)

/-- Rule `oca => J`. -/
theorem OC_imp_J (h : OC) : J :=
  separableCompletelyNormalTightness_of_ocaAlephOne (SetTheory.ocaAleph1_of_oca h)

/-- Rule `martins-axiom-aleph-one, nsv-tower => ~J`. -/
theorem MA1_and_NT_imp_not_J (h : MA1) (ht : NT) : ¬J := by
  obtain ⟨A, hA, hC⟩ := ht
  exact not_separableCompletelyNormalTightness_iff.mpr
    ⟨A, hA, GammaNSpace.completelyNormalSpace_gammaN_of_maAlephOne_ccc h hA hC⟩

/-- Rule `sigma-centred-nsv-tower, martins-axiom-sigma-centred, ~ch => ~J`, from `𝔱 = 𝔠`. -/
theorem NS_and_TC_and_not_ch_imp_not_J (h : NS) (ht : TC) (hn : ¬(𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬J :=
  GammaNSpace.not_separableCompletelyNormalTightness_of_lt_towerNumber
    (C_iff.mp (TC_and_not_BN_imp_C ht (not_ch_imp_not_BN hn))) h

/-! ### The property `B` -/

/-- Rule `pfa, tower-number-continuum => B`. -/
theorem PF_and_TC_imp_B (hp : PF) (ht : TC) : B := fun _ _ _ _ _ ↦
  CompactHausdorff.seqCompact_of_pfa_tower_coloring hp ht (SetTheory.ocaAleph1_of_pfa hp)

/-- Rule `diamond => ~B`. -/
theorem Dia_imp_not_B (h : Dia) : ¬B := fun hb ↦ B_iff_catalogue.mp hb
  (OpenProblems.Resolved.QueryEngineHalfAwardsDiamondA.tbe_op_1343 h)

/-- Rule `A, J => B`. -/
theorem A_and_J_imp_B (hA : A) (hJ : J) : B := by
  intro X _ _ _ _
  open CompactHausdorff in
  refine compact_t2_completelyNormal_sequentiallyCompact_of_tightness_and_mooreMrowka
    ?_ hA
  exact fun Y _ _ _ _ _ ↦ hJ Y

end TopologyByExample.UniverseProperty

namespace TopologyByExample.UniversePrinciple

open CardinalCharacteristics UniverseProperty

/-! ### Hypotheses about countable spread and points of small character -/

/-- Rule `O1 => J`. -/
theorem O1_imp_J (h : O1) : J := separableCompletelyNormalTightness_of_ocaAlephOne h

/-- Rule `SR => J`: a compact Hausdorff space of countable spread is countably tight. -/
theorem SR_imp_J (h : SR) : J := by
  intro X _ _ _ _ _
  have := h X inferInstance inferInstance inferInstance inferInstance
  refine CompactRadialLayers.tight_of_closed fun A hA ↦ ?_
  simpa using (hA.compact_inter isCompact_univ).isClosed

/-- Rule `SR, SZ => B`. -/
theorem SR_and_SZ_imp_B (h : SR) (hz : SZ) : B := by
  intro X _ _ _ _
  refine ⟨fun u _ ↦ ?_⟩
  let K : Set X := closure (range u)
  have hK : IsClosed K := isClosed_closure
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK.isCompact
  have hsep : SeparableSpace K := by
    refine ⟨range fun n ↦ ⟨u n, subset_closure (mem_range_self n)⟩, countable_range _, fun x ↦ ?_⟩
    rw [closure_subtype, ← range_comp]
    exact x.property
  have : CompletelyNormalSpace K := IsEmbedding.subtypeVal.completelyNormalSpace
  have hs := h K inferInstance inferInstance hsep inferInstance
  have := hz K inferInstance inferInstance (SR_imp_J h K) hs
  have := SequenceLimits.compactHL (X := K)
  obtain ⟨x, -, f, hf, hx⟩ := isSeqCompact_univ (X := K)
    (x := fun n ↦ ⟨u n, subset_closure (mem_range_self n)⟩) (fun _ ↦ mem_univ _)
  exact ⟨x, mem_univ _, f, hf, (continuous_subtypeVal.tendsto x).comp hx⟩

/-- Rule `C, J, KC => B`. -/
theorem C_and_J_and_KC_imp_B (hC : C) (hJ : J) (hK : KC) : B := by
  intro X _ _ _ _
  refine ⟨fun u _ ↦ ?_⟩
  let K : Set X := closure (range u)
  have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  let v (n : ℕ) : K := ⟨u n, subset_closure (mem_range_self n)⟩
  have : SeparableSpace K := by
    refine ⟨range v, countable_range _, fun x ↦ ?_⟩
    rw [closure_subtype, ← range_comp]
    exact x.property
  have : CompletelyNormalSpace K := IsEmbedding.subtypeVal.completelyNormalSpace
  have : CountablyTightSpace K := hJ K
  let R : Set K := {x | MapClusterPt x Filter.atTop v}
  have hRc : IsClosed R := isClosed_setOfPred_clusterPt
  have hR : Nonempty R := by
    obtain ⟨x, hx⟩ := exists_clusterPt_of_compactSpace (Filter.map v Filter.atTop)
    exact ⟨⟨x, hx⟩⟩
  have : CompactSpace R := isCompact_iff_compactSpace.mp hRc.isCompact
  have : CountablyTightSpace R := CountablyTightSpace.subtype R
  obtain ⟨x, B, hB, hBc⟩ := hK R hR inferInstance inferInstance inferInstance
  obtain ⟨f, hf, hx⟩ := exists_subseq_tendsto_of_character_lt_pseudoIntersectionNumber x hB
    (hBc.trans_lt (aleph_one_lt_pseudoIntersectionNumber_of_lt_towerNumber (C_iff.mp hC)))
  exact ⟨x.val.val, mem_univ _, f, hf, (continuous_subtypeVal.tendsto x.val).comp hx⟩

end TopologyByExample.UniversePrinciple

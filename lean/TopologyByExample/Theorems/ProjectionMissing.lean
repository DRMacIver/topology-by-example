/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionMissingArm
public import TopologyByExample.Theorems.ProjectionMissingGroup
public import TopologyByExample.Theorems.ProjectionMissingCovers
public import TopologyByExample.Theorems.ProjectionMissingCozero
import TopologyByExample.Theorems.ProjectionFanWeight
import all TopologyByExample.Operators.GapTransfers
import TopologyByExample.Theorems.ProjectionFanFrechet
import TopologyByExample.Theorems.ProjectionFanCozero
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Theorems.TinyBundle067
import TopologyByExample.Theorems.UltrametricPairs
import Mathlib.Tactic.FinCases

/-!
# Two stars with missing tips

Attach a two-sphere at the centre of a star of rigid dendrites. The
missing tips prevent normality. Increasing the number of arms from
countable to continuum also produces a closed discrete continuum and
destroys cozero complementation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.IndependentProjection

open CWComplexes CWManifolds WedgeAt Fan Fan.Space RigidDendrite

namespace Missing

private theorem inputs (ι : Type) [Infinite ι] (hc : #ι ≤ 𝔠)
    (hi : Countable ι ∨ 𝔠 ≤ #ι) :
    Inputs (fun i ↦ i = 0 ∨ i = 9 ∨ i = 26 ∨ (i = 15 ∨ i = 22) ∧ 𝔠 ≤ #ι) := by
  have := sphere_cwComplexSpace
  have := sphere_simplyConnected
  have := cw_locallyPathConnected (X := Tag.S)
  have := RigidDendrite.metrizableSpace
  have := RigidDendrite.secondCountableTopology
  have := RigidDendrite.nontrivial
  have := RigidDendrite.pathConnectedSpace
  have := RigidDendrite.compactSpace
  have := RigidDendrite.rigidSpace
  have := OpenRigidDendrite.connectedSpace
  have := MeagreTree.ambient_locallyPathConnected
  let Y := Star ι root endpoint
  have : T2Space Y := Fan.hausdorff le_rfl
  have : Nontrivial Y := (tip_inj (ι := ι) endpoint_ne).nontrivial
  have : PathConnectedSpace Y := Fan.connected
  have : LocallyPathConnectedSpace Y := Fan.locallyPathConnected path_complement endpoint_ne.symm
  have : BaireSpace Y := Fan.baire
  have : CountablePiCharacter Y := Fan.pi
  have : FiniteDimensionalSpace Y := tree_dim
  have : CountableDimensionalSpace Y := tree_countable
  have : FrechetUrysohnSpace Y := Fan.frechet isOpen_compl_singleton
  have : CompactOpenHomeoGroup Y := group endpoint_ne
  let H : Tag.Contraction (hub : Y) := Fan.contraction le_rfl Fan.radial radial_preserves
  have : ContractibleSpace Y :=
    (contractible_iff_id_nullhomotopic Y).mpr ⟨hub, ⟨H.toHomotopy.symm⟩⟩
  let s := Classical.arbitrary Tag.S
  let W := WithSphere ι root endpoint s
  have he : IsClosedEmbedding (fun z : W ↦ (retractLeft z, retractRight z)) := Tag.axes
  have hm : IsClosedEmbedding (inr : Y → W) := isClosedEmbedding_inr isClosed_singleton
  have : Nontrivial W := hm.injective.nontrivial
  have : T2Space W := he.isEmbedding.t2Space
  have : LocallyPathConnectedSpace W :=
    (WedgeAt.locallyPathConnectedSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩
  have : FrechetUrysohnSpace W := Tag.frechet
  let e := Tag.equiv (s := s) H
  have : SimplyConnectedSpace W := e.simplyConnectedSpace_iff.mpr sphere_simplyConnected
  have hn : ¬NormalSpace W := fun _ ↦ not_regular (ι := ι) endpoint_ne
    hm.isEmbedding.isInducing.regularSpace
  have hsize : #W ≤ 𝔠 :=
    tagged_small hc CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum
  have hα : Alpha.Space .one W := Fan.alpha isOpen_compl_singleton
  refine ⟨W, inferInstance, finiteClopens_of_preconnected _, fun _ ↦ Tag.finite H, fun i h ↦ ?_⟩
  fin_cases i <;>
    simp +decide only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, ↓reduceIte, true_and, false_and,
      not_false_eq_true, not_true_eq_false, iff_true, iff_false, false_or, or_false, or_true] at h ⊢
  · exact fun _ : CollectionwiseNormalSpace W ↦ hn inferInstance
  · exact Tag.dim
  · exact LocalHomotopy.weak_of_simple
  · exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  · exact closedRetracts_of_t2
  · exact metaLindelof endpoint_ne
  · exact kernel endpoint_ne
  · exact CompactHausdorff.frechetUrysohn_radial
  · exact simplyConnected_abelianFundamentalGroup
  · exact fun _ : ShrinkingSpace W ↦ hn normal_of_shrinking
  · exact Alpha.two_three (Alpha.half_two (Alpha.one_half hα))
  · exact Tag.not_hSpace H
  · exact hsize.trans_lt (cantor _)
  · refine ⟨fun ⟨_, _, hi, hk⟩ ↦ hk.trans (discrete_le hi), fun hle ↦ ?_⟩
    refine GapTransfers.closedDiscreteContinuum_of_isClosedEmbedding hm
      ⟨_, tips_closed endpoint_ne, tips_discrete endpoint_ne, hle.trans ?_⟩
    simpa only [lift_id] using (mk_range_eq_of_injective (tip_inj (ι := ι) endpoint_ne)).ge
  · exact cofinite_tagged_weight isOpen_compl_singleton hc
  · exact Tag.baire
  · exact semiContractible_of_equiv e (LocalHomotopy.semi_of_lc
      (LocalHomotopy.lc_of_local Local.localContractible))
  · exact Tag.pi
  · exact simplyConnected_trivialFirstHomology
  · constructor
    · intro hco hge
      have : Uncountable ι := aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_le hge)
      have hG : (cocountable : Filter ι) ≤ cofinite :=
        fun _ ht ↦ mem_cocountable.mpr (mem_cofinite.mp ht).countable
      exact not_cozero_tag le_rfl hG (dense_compl_singleton endpoint) (s := s)
        (o := root) hco
    intro hlt
    have := hi.resolve_right hlt
    exact cozero
  · exact (torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr sphere_torsionFreeHomology
  · exact weak
  · exact fun _ : CompletelyNormalSpace W ↦ hn inferInstance
  · exact (inferInstance : CompactlyCoherentSpace W)
  · exact (finitelyGeneratedHomologySpace_iff_of_homotopyEquiv e).mpr
      cw_compact_finitelyGeneratedHomology
  · exact Tag.countableDim
  · exact Tag.compactOpen

end Missing

/-- Countably many missing tips destroy normality. -/
theorem inputs_countableMissing : Inputs (Generators.changes [1, 10, 27]) := by
  convert Missing.inputs ℕ (mk_nat.le.trans aleph0_le_continuum) (.inl inferInstance) using 1
  funext i
  fin_cases i <;> simp [Generators.changes, aleph0_lt_continuum.not_ge]

/-- With continuum many missing tips there is also a closed discrete
continuum and cozero complementation fails. -/
theorem inputs_realMissing : Inputs (Generators.changes [1, 10, 16, 23, 27]) := by
  convert Missing.inputs ℝ mk_real.le (.inr mk_real.ge) using 1
  funext i
  fin_cases i <;> simp [Generators.changes, mk_real]

end TopologyByExample.IndependentProjection

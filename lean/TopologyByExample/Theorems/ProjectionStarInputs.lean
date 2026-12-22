/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionGenerators
public import TopologyByExample.Theorems.ProjectionStar
public import TopologyByExample.Theorems.ProjectionTagGroups
import Mathlib.Tactic.FinCases
import all TopologyByExample.Operators.GapTransfers
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.CountablyCompactPerfectlyNormalWeight
import TopologyByExample.Theorems.DowkerTransfers
import TopologyByExample.Theorems.DiscreteCoverDimension
import TopologyByExample.Theorems.OrbitCoverBounds
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.NetworkKernels
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Theorems.UltrametricPairs
import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Two examples failing the third sequence selection property

The weak star with a two-sphere attached is a closed subspace of
a CW-complex, namely the product of its two summands. Vary the
number of spokes to control the extent, weight and covering properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set hiding center
open Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.IndependentProjection

open CWComplexes CWManifolds WedgeAt CWStar Tag

namespace Star

variable {ι : Type} [Infinite ι]

private abbrev Space (ι : Type) (s : S) := WedgeAt S (CWStar ι) s center

private theorem size (s : S) (h : #ι ≤ 𝔠) : #(Space ι s) < 2 ^ 𝔠 := by
  have hI : #I ≤ 𝔠 := (mk_subtype_le _).trans_eq mk_real
  have hc : #(CWStar ι) ≤ 𝔠 := by
    have hs : Function.Surjective (fun p : ι × I ↦ spoke p.1 p.2) := by
      intro z
      cases z with
      | center => exact ⟨(Classical.arbitrary ι, 0), spoke_zero _⟩
      | pt i r =>
        exact ⟨(i, ⟨r.val, r.property.1.le, r.property.2⟩), spoke_of_pos i r.property.1⟩
    refine (mk_le_of_surjective hs).trans ?_
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' h hI).trans_eq continuum_mul_self
  have hs : #S ≤ 𝔠 := mk_le_continuum_of_countablyCompactSpace_of_perfectlyNormalSpace
  refine lt_of_le_of_lt (mk_le_of_injective (axes (x := (center : CWStar ι))
    (s := s)).injective) ?_
  rw [mk_prod, lift_id, lift_id]
  exact ((mul_le_mul' hs hc).trans_eq continuum_mul_self).trans_lt (cantor _)

private def changes (large : Prop) : Pattern :=
  fun i ↦ i = 11 ∨ (large ∧ (i = 15 ∨ i = 16 ∨ i = 25))

private theorem inputs (s : S) (h : #ι ≤ 𝔠) (large : Prop)
    (extent : (∃ D : Set (Space ι s), IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) ↔ large)
    (weight : WeightAtMostContinuum (Space ι s) ↔ ¬large)
    (weak : WeaklyLindelofSpace (Space ι s) ↔ ¬large) :
    Inputs (changes large) := by
  have := sphere_cwComplexSpace
  have := CWStar.cwComplexSpace (ι := ι)
  have := CWStar.nontrivial (ι := ι)
  have := CWStar.contractibleSpace (ι := ι)
  have : CWComplexSpace (S × CWStar ι) := prod_cwComplex_of_locallyCompact_left
  have := cw_paracompact (X := S × CWStar ι)
  have he : IsClosedEmbedding (fun w : Space ι s ↦ (retractLeft w, retractRight w)) := axes
  have hp := he.paracompactSpace
  have := para_of_paracompact (X := Space ι s)
  have ht : T2Space (Space ι s) := he.isEmbedding.t2Space
  have := CWComplexes.sigmaLocallyFiniteNetwork (X := S × CWStar ι)
  have := cw_perfectlyNormal (X := S)
  have := cw_perfectlyNormal (X := CWStar ι)
  have : PerfectlyNormalSpace (Space ι s) :=
    (WedgeAt.perfectlyNormalSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩
  have := cw_locallyPathConnected (X := S)
  have := cw_locallyPathConnected (X := CWStar ι)
  have : LocallyPathConnectedSpace (Space ι s) :=
    (WedgeAt.locallyPathConnectedSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩
  have := star_frechet (ι := ι)
  have : FrechetUrysohnSpace (Space ι s) := Tag.frechet
  have : FiniteDimensionalSpace (CWStar ι) := ⟨1, coveringDimLe_one⟩
  have := cw_finiteDimensional_baire (X := CWStar ι)
  have := CWComplexes.countableDimensional (X := CWStar ι)
  have := Star.pi (ι := ι)
  have := CWStar.compactOpenHomeoGroup (ι := ι)
  let e := Tag.equiv (s := s) (contraction (ι := ι))
  have : SimplyConnectedSpace (Space ι s) := e.simplyConnectedSpace_iff.mpr sphere_simplyConnected
  refine ⟨Space ι s, inferInstance, finiteClopens_of_preconnected _, fun _ ↦ Tag.finite contraction,
    fun i hi ↦ ?_⟩
  fin_cases i <;>
    simp +decide only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, ↓reduceIte, changes,
      and_true, and_false, false_or, or_false, not_false_eq_true,
      iff_true, iff_false] at hi ⊢
  · exact collectionwiseNormalSpace_of_paracompactSpace
  · exact Tag.dim
  · exact LocalHomotopy.weak_of_simple
  · exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  · exact closedRetracts_of_t2
  · exact meta_of_para
  · exact VanDouwenDSpace.of_closedEmbedding vanDouwen_of_t1_sigmaLocallyFiniteNetwork he
  · exact CompactHausdorff.frechetUrysohn_radial
  · exact simplyConnected_abelianFundamentalGroup
  · exact shrinking_of_perfectlyNormal
  · intro ha
    have : Alpha.Space .three (Space ι s) := ha
    exact Star.not_alpha (ι := ι) (Alpha.of_embedding
      (isClosedEmbedding_inr (y₀ := (center : CWStar ι))
        (x₀ := s) isClosed_singleton).isEmbedding)
  · exact Tag.not_hSpace contraction
  · exact size s h
  · exact extent
  · exact weight
  · exact Tag.baire
  · exact semiContractible_of_equiv e (LocalHomotopy.semi_of_lc
      (LocalHomotopy.lc_of_local Local.localContractible))
  · exact Tag.pi
  · exact (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr sphere_trivialFirstHomology
  · exact perfectlyNormal_cozeroComplemented
  · exact (torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr sphere_torsionFreeHomology
  · exact weak
  · exact (inferInstance : CompletelyNormalSpace (Space ι s))
  · exact (inferInstance : CompactlyCoherentSpace (Space ι s))
  · exact (finitelyGeneratedHomologySpace_iff_of_homotopyEquiv e).mpr
      cw_compact_finitelyGeneratedHomology
  · exact Tag.countableDim
  · exact Tag.compactOpen

private theorem tips : ∃ D : Set (CWStar ℝ), IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  have inj : Function.Injective (tip : ℝ → CWStar ℝ) := by
    intro i j h
    rw [tip_eq, tip_eq] at h
    exact (pt.inj h).1
  refine ⟨range tip, ?_, ?_, by
    simpa only [lift_id, mk_real] using (mk_range_eq_of_injective inj).ge⟩
  · rw [CWStar.isClosed_iff]
    intro i
    have sub : spoke i ⁻¹' range tip ⊆ {1} := by
      rintro t ⟨j, hj⟩
      have he : i = j := by
        by_contra hn
        have h := congrArg (retract j) hj
        rw [tip, retract_spoke_self, retract_spoke_ne hn] at h
        exact one_ne_zero h
      subst j
      exact (spoke_injective i hj).symm
    exact (finite_singleton _ |>.subset sub).isClosed
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro _ ⟨i, rfl⟩
  refine ⟨_, isOpen_openSpoke i, ?_⟩
  ext y
  simp only [mem_inter_iff, mem_ofPred_eq, mem_range, mem_singleton_iff, tip_eq]
  grind

end Star

open IndependentProjection.Star in
/-- The countable weak star with a sphere changes only α₃. -/
theorem inputs_countableStar : Inputs (Generators.changes [12]) := by
  have := sphere_simplyConnected
  let s : S := Classical.arbitrary _
  have := sphere_cwComplexSpace
  have := CWStar.cwComplexSpace (ι := ℕ)
  have := CWStar.separableSpace_countableStar
  have := cw_separable_sigmaCompact (X := CWStar ℕ)
  let f := Sum.elim (inl : S → Space ℕ s) (inr : CWStar ℕ → Space ℕ s)
  have hf : Continuous f := WedgeAt.continuous_inl.sumElim WedgeAt.continuous_inr
  have hs : Function.Surjective f := by
    intro z
    rcases parts z with ⟨p, rfl⟩ | ⟨p, rfl⟩
    · exact ⟨Sum.inl p, rfl⟩
    exact ⟨Sum.inr p, rfl⟩
  have := hs.denseRange.separableSpace hf
  have := LindelofSpace.of_continuous_surjective hf hs
  have : T2Space (Space ℕ s) := axes.isEmbedding.t2Space
  have := cw_perfectlyNormal (X := CWStar ℕ)
  have : RegularSpace (Space ℕ s) :=
    (WedgeAt.regularSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩
  have : FiniteDimensionalSpace CountableStar := ⟨1, coveringDimLe_one⟩
  have hd : FiniteDimensionalSpace (Space ℕ s) := Tag.dim
  rw [show Generators.changes [12] = Star.changes False by
    funext i; simp [Generators.changes, Star.changes, Fin.ext_iff]]
  exact inputs s (ι := ℕ) (by rw [mk_nat]; exact aleph0_le_continuum) False
    (iff_false_intro fun h ↦ not_finiteDimensional_of_separable_closedDiscreteContinuum h hd)
    (iff_of_true CompactHausdorff.separable_regular_weightAtMostContinuum not_false)
    (iff_of_true WeaklyLindelofSpace.of_lindelof not_false)

open IndependentProjection.Star in
/-- Continuum many spokes additionally change extent, weight and weak Lindelöfness. -/
theorem inputs_realStar : Inputs (Generators.changes [12, 16, 17, 26]) := by
  have := sphere_simplyConnected
  let s : S := Classical.arbitrary _
  have he : IsClosedEmbedding (inr : CWStar ℝ → Space ℝ s) :=
    isClosedEmbedding_inr isClosed_singleton
  have hd := GapTransfers.closedDiscreteContinuum_of_isClosedEmbedding he tips
  have := sphere_cwComplexSpace
  have := CWStar.cwComplexSpace (ι := ℝ)
  have : CWComplexSpace (S × CWStar ℝ) := prod_cwComplex_of_locallyCompact_left
  have := cw_paracompact (X := S × CWStar ℝ)
  have : ParacompactSpace (Space ℝ s) := axes.paracompactSpace
  have : T2Space (Space ℝ s) := axes.isEmbedding.t2Space
  have := collectionwiseNormalSpace_of_paracompactSpace (X := Space ℝ s)
  rw [show Generators.changes [12, 16, 17, 26] = Star.changes True by
    funext i; simp [Generators.changes, Star.changes, Fin.ext_iff]]
  refine inputs s (ι := ℝ) mk_real.le True (iff_true_intro hd) ?_ ?_
  · exact iff_of_false (fun _ ↦ not_weight
      (GapTransfers.weightAtMostContinuum_of_isEmbedding he.isEmbedding)) (not_not_intro trivial)
  exact iff_of_false (fun _ ↦ not_countableExtent_of_exists_closed_discrete_continuum_le hd
    WeaklyLindelofSpace.countable_extent) (not_not_intro trivial)

end TopologyByExample.IndependentProjection

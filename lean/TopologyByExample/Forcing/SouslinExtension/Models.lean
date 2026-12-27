/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.Model
public import TopologyByExample.Forcing.Laver.Souslin
public import TopologyByExample.Forcing.Laver.SparseAgreement
public import TopologyByExample.Forcing.LaverHitting.Model
public import TopologyByExample.Forcing.Miller.Model
public import TopologyByExample.Forcing.Miller.Souslin
public import TopologyByExample.Forcing.RandomExtension.Model
public import TopologyByExample.Forcing.Sacks.Cardinals
public import TopologyByExample.Forcing.Sacks.Souslin
public import TopologyByExample.Forcing.SouslinExtension.Profile
import TopologyByExample.Forcing.Axioms.HechlerBounding
import TopologyByExample.Forcing.Iteration.FiniteSupport.SigmaCentred
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.Laver.Model

/-!
# The usual models with a suitable pair of Souslin trees

The standard iterations and products over a constructible model preserve all its Souslin
trees. In particular they keep a pair of Souslin trees whose product is ccc. This file restates the
values of the cardinal invariants together with the existence of such a pair.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A constructible model, with a Souslin tree which codes a pair of trees with ccc product. -/
theorem exists_ctm_gch_souslinPair :
    ∃ M : CTM.{u}, GCHIn M.carrier ∧ ∃ W ∈ M.carrier, IsBinarySouslinTreeIn M.carrier W ∧
      ∀ (N : Set ZFSet.{u}) [TransitiveModel N], M.carrier ⊆ N →
        aleph1In N = aleph1In M.carrier → IsBinarySouslinTreeIn N W → SouslinPairIn N := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  exact ⟨M, hGCH, diamondIn_exists_souslinPair_code hD⟩

/-- The Laver model with a pair of Souslin trees. -/
theorem exists_ctm_laver_souslinPair :
    ∃ N : CTM.{u}, SouslinPairIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      SmallHittingIn N.carrier ∧ SparseAgreementIn N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, hN⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  obtain ⟨h1, h0, -⟩ := laverIter_cardinal_upper_bounds M hGCH hG
  have h2 := laverIter_aleph2_injects_powerset_omega M hCH hG
  exact ⟨M.extend _ hG, hN _ (subset_genericExtension _ hG.one_mem)
      (csIter_alephNatIn_eq _ hCH (laverIterSpec_allProper M) (laverIterSpec_isoFixed M) hG 1)
      (laverIter_preserves_binarySouslinTree M hW hWT hG), ⟨h2, h0⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h1 h2,
    not_boundingNumberEqAleph1In_laver M hCH hG, smallHittingIn_laver M hCH hG,
    sparseAgreementIn_laver M hCH hG⟩

/-- The Miller model with a pair of Souslin trees. -/
theorem exists_ctm_miller_souslinPair :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (millerIterPoset M) G),
      CHIn M.carrier ∧ SouslinPairIn (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, hN⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨G, hG, -⟩ := exists_generic M (millerIterPoset M) (millerIterPoset M).one_mem_P
  obtain ⟨h1, h0, -⟩ := csIter_cardinal_upper_bounds _ (millerIterPoset_hasAleph2CC M hCH)
    (fun _ _ _ ↦ rfl) (millerIterPoset_isProper M) hGCH hG
  have h := millerPrinciplesIn_miller M hCH hG
  have h2 := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
    aleph1In_mem h.2.2.not_chIn
  exact ⟨M, G, hG, hCH, hN _ (subset_genericExtension _ hG.one_mem)
      (csIter_alephNatIn_eq _ hCH (millerIterSpec_allProper M) (millerIterSpec_isoFixed M) hG 1)
      (millerIter_preserves_binarySouslinTree M hW hWT hG), ⟨h2, h0⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h1 h2⟩

/-- The iterated Sacks model with a pair of Souslin trees. -/
theorem exists_ctm_sacks_souslinPair :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (sacksIterPoset M) G),
      CHIn M.carrier ∧ SouslinPairIn (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, hN⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨G, hG, -⟩ := exists_generic M (sacksIterPoset M) (sacksIterPoset M).one_mem_P
  obtain ⟨h1, h0, -⟩ := sacksIter_cardinal_upper_bounds M hGCH hG
  have h2 := sacksIter_aleph2_injects_powerset_omega M hCH hG
  exact ⟨M, G, hG, hCH, hN _ (subset_genericExtension _ hG.one_mem)
      (csIter_alephNatIn_eq _ hCH (sacksIterSpec_allProper M) (sacksIterSpec_isoFixed M) hG 1)
      (sacksIter_preserves_binarySouslinTree M hW hWT hG), ⟨h2, h0⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h1 h2⟩

/-- The finite-support iteration of random forcing, with a pair of Souslin trees. -/
theorem exists_ctm_fsRandom_souslinPair :
    ∃ N : CTM.{u}, SouslinPairIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ¬ MeagreUniformityEqAleph1In N.carrier ∧ ¬ DominatingNumberEqAleph1In N.carrier ∧
      BoundingNumberEqAleph1In N.carrier ∧ SplittingNumberEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, hN⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hbf, hst, hgd⟩ := exists_fsRandomBook_of_ch M hCH
  obtain ⟨e, he, hef, hw⟩ := exists_fsRandomEnumBook hb hbf hst
  obtain ⟨i, hi, hif, his⟩ := exists_fsRndBitIdx he hef hw
  let hκ : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hc, hp, -, -⟩ := fsRandom_cardinals M hGCH hb hbf hef hw hgd hi hif his hG
  exact ⟨M.extend P hG, hN _ (subset_genericExtension _ hG.one_mem)
      (ccc_aleph1In_eq M P (fsIter_hasCCC M hb hbf _ hκ) hG)
      (fsRandom_preserves_binarySouslinTree M hb hbf hst hκ hG hW hWT), hc, hp,
    fsRandom_not_meagreCoveringEqAleph1In M hb hbf hef hw hgd hi hif his hG,
    fsRandom_not_meagreUniformityEqAleph1In M hb hbf hef hw hgd hi hif his hG,
    fsRandom_not_dominatingNumberEqAleph1In M hb hbf hef hw hgd hi hif his hG,
    fsRandom_boundingNumberEqAleph1In M hCH hb hbf he hw hG,
    fsRandom_splittingNumberEqAleph1In M hCH hb hbf he hw hG⟩

/-- The Cohen model with a Souslin tree coding a pair, which can be used for a further extension. -/
theorem exists_ctm_cohen_souslinPair :
    ∃ N : CTM.{u}, (∃ W ∈ N.carrier, IsBinarySouslinTreeIn N.carrier W ∧
        ∀ (K : Set ZFSet.{u}) [TransitiveModel K], N.carrier ⊆ K →
          aleph1In K = aleph1In N.carrier → IsBinarySouslinTreeIn K W → SouslinPairIn K) ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      MeagreUniformityEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, hN⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  let P := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hc, hp, -, -⟩ := cohenPoset_aleph2_cardinal_axioms M hGCH hG
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  exact ⟨M.extend P hG, ⟨W, hs hW, cohenPoset_preserves_binarySouslinTree M aleph2In_mem hG hW hWT,
      fun K _ hK h1 hT ↦ hN K (hs.trans hK)
        (h1.trans (ccc_aleph1In_eq M P (cohenPoset_hasCCC aleph2In_mem) hG)) hT⟩, hc, hp,
    cohenPoset_preserves_splitting_aleph1 M hCH aleph2In_mem hG,
    cohenPoset_preserves_boundingNumberEqAleph1 M hCH aleph2In_mem hG,
    cohenPoset_aleph2_not_dominatingNumberEqAleph1In M hG,
    cohenPoset_not_meagreCoveringEqAleph1In M aleph2In_mem
      not_hasInjectionIn_aleph2In_aleph1In hG,
    cohenPoset_meagreUniformityEqAleph1In M aleph2In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In) hG⟩

/-- Over a model of GCH some ccc poset preserves all Souslin trees and forces Martin's axiom for
σ-centred posets with `𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_forces_sigmaCentred (M : CTM.{u}) (hGCH : GCHIn M.carrier) :
    ∃ P : ForcingPoset M.carrier, HasCCC M.carrier P ∧ ∀ G (hG : IsGeneric P G),
      let N := (M.extend P hG).carrier
      (∀ W ∈ M.carrier, IsBinarySouslinTreeIn M.carrier W → IsBinarySouslinTreeIn N W) ∧
        ContinuumEqAleph2In N ∧ PowerAleph1EqContinuumIn N ∧ MartinAxiomSigmaCentredIn N ∧
        ¬ CHIn N ∧ ¬ TowerNumberEqAleph1In N ∧ ¬ BoundingNumberEqAleph1In N := by
  obtain ⟨b, hb, hbf, hSC, hHit⟩ := exists_sigmaCentred_book_of_gch (M := M.carrier) hGCH
  let hκ : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  refine ⟨P, hccc, fun G hG ↦ ?_⟩
  intro N
  have hMA : b3MAaleph1SigmaCentred N :=
    b3_fsIter_satisfies_MA_aleph1_sigmaCentred M hb hbf hHit hG
  have hB : ¬ BoundingNumberEqAleph1In N :=
    b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMA
  have hCH : ¬ CHIn N := fun h ↦ hB (chIn_implies_boundingNumberEqAleph1In h)
  have h2 : HasInjectionIn N (aleph2In N) (powersetIn N ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH
  obtain ⟨h0, h1, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2
    hGCH hG
  have hSCN := b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMA ⟨h2, h0⟩
  refine ⟨fun W hW hWT ↦ fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
      (fun β hβ hGood Gβ hGβ ↦ (b3_fsIter_isSigmaCentred_iff M hb hbf
        (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ) hGood.1).mp
        (hSC β hβ hGood) Gβ hGβ) hκ hG hW hWT,
    ⟨h2, h0⟩, hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem
      (powersetIn_mem omega_mem) h1 h2, hSCN, hCH, fun ht ↦ ?_, hB⟩
  exact not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH ht
    (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
      (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hSCN))

/-- A model of Martin's axiom for σ-centred posets with a Souslin tree coding a pair. -/
theorem exists_ctm_sigmaCentred_souslinPair :
    ∃ N : CTM.{u}, (∃ W ∈ N.carrier, IsBinarySouslinTreeIn N.carrier W ∧
        ∀ (K : Set ZFSet.{u}) [TransitiveModel K], N.carrier ⊆ K →
          aleph1In K = aleph1In N.carrier → IsBinarySouslinTreeIn K W → SouslinPairIn K) ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      MartinAxiomSigmaCentredIn N.carrier ∧ ¬ CHIn N.carrier ∧
      ¬ TowerNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, hN⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨P, hccc, hP⟩ := exists_forces_sigmaCentred M hGCH
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hT, h⟩ := hP G hG
  have hs := subset_genericExtension P hG.one_mem
  exact ⟨M.extend P hG, ⟨W, hs hW, hT W hW hWT, fun K _ hK h1 ↦
    hN K (hs.trans hK) (h1.trans (ccc_aleph1In_eq M P hccc hG))⟩, h⟩

/-- Adding random reals to a model with a Souslin tree coding a pair. -/
theorem exists_random_souslinPair (M : CTM.{u})
    (hc : ContinuumEqAleph2In M.carrier ∨ CHIn M.carrier)
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier))
    (hW : ∃ W ∈ M.carrier, IsBinarySouslinTreeIn M.carrier W ∧
      ∀ (K : Set ZFSet.{u}) [TransitiveModel K], M.carrier ⊆ K →
        aleph1In K = aleph1In M.carrier → IsBinarySouslinTreeIn K W → SouslinPairIn K) :
    ∃ (G : Set ZFSet.{u}) (hG : IsGeneric (randomAleph2 M) G),
      SouslinPairIn (M.extend _ hG).carrier ∧ RandomProfile (M.extend _ hG) ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier := by
  obtain ⟨W, hW, hWT, hN⟩ := hW
  have hc' := hc.elim And.right continuum_le_of_ch
  obtain ⟨G, hG, -⟩ := exists_generic M (randomAleph2 M) (randomAleph2 M).one_mem_P
  exact ⟨G, hG, hN _ (subset_genericExtension _ hG.one_mem)
      (ccc_aleph1In_eq M _ (randomPoset_hasCCC _ _) hG)
      (randomPoset_preserves_binarySouslinTree M aleph2In_mem _ hG hW hWT),
    randomAleph2_profile M hG hc' ⟨W, hW, hWT⟩, (randomAleph2_power_iff M hG hc').mpr hp⟩

end TopologyByExample.Forcing

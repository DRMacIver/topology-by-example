/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.CohenOver
public import TopologyByExample.Forcing.SplittingCompacta.Iteration
public import TopologyByExample.Forcing.SplittingCompacta.RandomOver
public import TopologyByExample.Forcing.SplittingCompacta.SouslinTree
public import TopologyByExample.Forcing.SouslinExtension.Models
public import TopologyByExample.Forcing.Universe.Realised
import all TopologyByExample.Forcing.Universe.Realised
import all TopologyByExample.Forcing.Universe.RealisedRandom
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.Examples.MartinAxiomConsequences
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.SouslinExtension.Borel
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.SouslinExtension.QSet
import TopologyByExample.Forcing.SouslinPair.Diamond
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition

/-!
# Splitting reals with supports in models with a final Souslin tree

Several profiles of set-theoretic universes with `2^ℵ₁ = 𝔠` come from a model with two Souslin
trees whose product is ccc, by forcing with one of them. Take both trees in a constructible model.
Then they belong to the ground model over which Cohen or random reals are added, and the
extension by the tree has `𝔠` splitting reals with countable supports.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel

/-- A Souslin tree of the model `M` codes two trees of `M`, which are Souslin trees with ccc product
in every larger model with the same `ω₁` in which the first tree is still Souslin. -/
def PairCode (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ W ∈ M, IsBinarySouslinTreeIn M W ∧ ∃ S ∈ M, ∃ T ∈ M, HasInjectionIn M S (aleph1In M) ∧
    ∀ (K : Set ZFSet.{u}) [TransitiveModel K], M ⊆ K → aleph1In K = aleph1In M →
      IsBinarySouslinTreeIn K W → ∃ (hS : S ∈ K) (hT : T ∈ K) (hSS : IsBinarySouslinTreeIn K S)
        (hTT : IsBinarySouslinTreeIn K T),
        HasCCC K (b3ProdPoset (b3SouslinTreePoset S hS hSS) (b3SouslinTreePoset T hT hTT))

/-- Two Souslin trees of `V` with ccc product belong to `M`. -/
def PairOver (M V : Set ZFSet.{u}) [TransitiveModel M] [TransitiveModel V] : Prop :=
  ∃ S ∈ M, ∃ T, HasInjectionIn M S (aleph1In M) ∧
    ∃ (hS : S ∈ V) (hT : T ∈ V) (hSS : IsBinarySouslinTreeIn V S)
      (hTT : IsBinarySouslinTreeIn V T),
      HasCCC V (b3ProdPoset (b3SouslinTreePoset S hS hSS) (b3SouslinTreePoset T hT hTT))

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]

/-- The code of a pair is a code in larger models which preserve Souslin trees. -/
theorem PairCode.mono (h : PairCode M) (hs : M ⊆ V) (h1 : aleph1In V = aleph1In M)
    (hW : ∀ W ∈ M, IsBinarySouslinTreeIn M W → IsBinarySouslinTreeIn V W) : PairCode V := by
  obtain ⟨W, hWM, hWT, S, hS, T, hT, ⟨f, hf, hfi⟩, h⟩ := h
  exact ⟨W, hs hWM, hW W hWM hWT, S, hs hS, T, hs hT, ⟨f, hs hf, h1.symm ▸ hfi⟩,
    fun K _ hK h1K hWK ↦ h K (hs.trans hK) (h1K.trans h1) hWK⟩

theorem PairCode.pairOver (h : PairCode M) (hs : M ⊆ V) (h1 : aleph1In V = aleph1In M)
    (hW : ∀ W ∈ M, IsBinarySouslinTreeIn M W → IsBinarySouslinTreeIn V W) : PairOver M V := by
  obtain ⟨W, hWM, hWT, S, hS, T, -, hc, h⟩ := h
  exact ⟨S, hS, T, hc, h V hs h1 (hW W hWM hWT)⟩

/-- A constructible model has a code of a pair of Souslin trees. -/
theorem exists_ctm_gch_pairCode : ∃ M : CTM.{u}, GCHIn M.carrier ∧ PairCode M.carrier := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨W, hW, S, hS, T, hT, hWT, h⟩ := diamondIn_exists_souslin_pair hD
  obtain ⟨_, _, hSS, _⟩ := h M.carrier subset_rfl rfl hWT
  exact ⟨M, hGCH, W, hW, hWT, S, hS, T, hT, (souslinTree_empty_and_inj hS hSS).2, h⟩

/-- **The final tree.** If `V` splits with supports over a model with two Souslin trees, it has an
extension with a Souslin tree and no uncountable `Q`-set, with the other properties unchanged
and with splitting reals with supports. -/
theorem PairOver.exists_extension (V : CTM.{u}) (h : PairOver M V.carrier) (hMV : M ⊆ V.carrier)
    (h1 : aleph1In V.carrier = aleph1In M) (hs : SplittingOver M V.carrier) :
    ∃ N : CTM.{u}, RemovesQSets V.carrier N.carrier ∧ SupportedSplittingIn N.carrier := by
  obtain ⟨S, hSM, T, hSc, hS, hT, hSS, hTT, hc⟩ := h
  obtain ⟨G, hG, -⟩ := exists_generic V (b3SouslinTreePoset S hS hSS) (ForcingPoset.one_mem_P _)
  exact ⟨V.extend _ hG, {
    ch := souslinTree_chIn_iff V hS hSS hG
    power := souslinTree_powerAleph1EqContinuumIn_iff V hS hSS hG
    splitting := souslinTree_splittingNumberEqAleph1In_iff V hS hSS hG
    tower := souslinTree_towerNumberEqAleph1In V hS hSS hG
    bounding := souslinTree_boundingNumberEqAleph1In_iff V hS hSS hG
    dominating := souslinTree_dominatingNumberEqAleph1In_iff V hS hSS hG
    covering := souslinTree_meagreCoveringEqAleph1In_iff V hS hSS hG
    uniformity := souslinTree_meagreUniformityEqAleph1In_iff V hS hSS hG
    noQSet := souslinTree_not_existsQSetIn V hS hSS hG
    not_borel := fun h h' ↦ h (borelIn_of_souslinTree V hS hSS hG h')
    borel := fun hb h ↦ souslinTree_borelIn V hS hSS hG h hb
    souslin := ⟨T, subset_genericExtension _ hG.one_mem hT,
      b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree V _ hT hTT hc hG⟩
    partition := souslinTree_closedPartitionIn V hS hSS hG },
    hs.souslinTree V hMV h1 hSM hSc hS hSS hG⟩

/-- Adding `ℵ₂` random reals to a model with a code of a pair. -/
theorem exists_random_pairOver (M : CTM.{u})
    (hc : ContinuumEqAleph2In M.carrier ∨ CHIn M.carrier)
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier)) (hW : PairCode M.carrier) :
    ∃ (G : Set ZFSet.{u}) (hG : IsGeneric (randomAleph2 M) G),
      PairOver M.carrier (M.extend _ hG).carrier ∧ RandomProfile (M.extend _ hG) ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier ∧
      SplittingOver M.carrier (M.extend _ hG).carrier := by
  have hc' := hc.elim And.right continuum_le_of_ch
  obtain ⟨G, hG, -⟩ := exists_generic M (randomAleph2 M) (randomAleph2 M).one_mem_P
  have hS : ExistsBinarySouslinTreeIn M.carrier := let ⟨W, hW, hWT, _⟩ := hW; ⟨W, hW, hWT⟩
  have hR := randomAleph2_profile M hG hc' hS
  exact ⟨G, hG, hW.pairOver (subset_genericExtension _ hG.one_mem)
      (ccc_aleph1In_eq M _ (randomPoset_hasCCC _ _) hG)
      fun _ hW hWT ↦ randomPoset_preserves_binarySouslinTree M aleph2In_mem _ hG hW hWT,
    hR, (randomAleph2_power_iff M hG hc').mpr hp,
    randomPoset_aleph2_splittingOver M hG hR.continuum⟩

/-- The Cohen model, with codes of a pair of Souslin trees. -/
theorem exists_ctm_cohen_pairCode :
    ∃ (M N : CTM.{u}), M.carrier ⊆ N.carrier ∧ aleph1In N.carrier = aleph1In M.carrier ∧
      PairOver M.carrier N.carrier ∧ SplittingOver M.carrier N.carrier ∧ PairCode N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      MeagreUniformityEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, hW⟩ := exists_ctm_gch_pairCode.{u}
  have hCH := gchIn_implies_chIn hGCH
  let P := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hc, hp, -, -⟩ := cohenPoset_aleph2_cardinal_axioms M hGCH hG
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M P (cohenPoset_hasCCC aleph2In_mem) hG
  have hpres (W : ZFSet.{u}) (hW : W ∈ M.carrier) (hWT : IsBinarySouslinTreeIn M.carrier W) :
      IsBinarySouslinTreeIn (M.extend P hG).carrier W :=
    cohenPoset_preserves_binarySouslinTree M aleph2In_mem hG hW hWT
  exact ⟨M, M.extend P hG, hs, h1, hW.pairOver hs h1 hpres,
    cohenPoset_aleph2_splittingOver M hCH hG, hW.mono hs h1 hpres, hc, hp,
    cohenPoset_preserves_splitting_aleph1 M hCH aleph2In_mem hG,
    cohenPoset_preserves_boundingNumberEqAleph1 M hCH aleph2In_mem hG,
    cohenPoset_aleph2_not_dominatingNumberEqAleph1In M hG,
    cohenPoset_not_meagreCoveringEqAleph1In M aleph2In_mem
      not_hasInjectionIn_aleph2In_aleph1In hG,
    cohenPoset_meagreUniformityEqAleph1In M aleph2In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In) hG⟩

/-- A model of Martin's axiom for σ-centred posets with a code of a pair of Souslin trees. -/
theorem exists_ctm_sigmaCentred_pairCode :
    ∃ N : CTM.{u}, PairCode N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      MartinAxiomSigmaCentredIn N.carrier ∧ ¬ CHIn N.carrier ∧
      ¬ TowerNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, hW⟩ := exists_ctm_gch_pairCode.{u}
  obtain ⟨b, hb, hbf, hSC, hHit⟩ := b3_exists_sigmaCentred_book (M := M.carrier) hGCH
  let hκ : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := (M.extend P hG).carrier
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
  have hs : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  refine ⟨M.extend P hG, hW.mono hs (ccc_aleph1In_eq M P hccc hG) fun W hW hWT ↦
      fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
      (fun β hβ hGood Gβ hGβ ↦ (b3_fsIter_isSigmaCentred_iff M hb hbf
        (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ) hGood.1).mp
        (hSC β hβ hGood) Gβ hGβ) hκ hG hW hWT,
    ⟨h2, h0⟩, hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem
      (powersetIn_mem omega_mem) h1 h2, hSCN, hCH, fun ht ↦ ?_, hB⟩
  exact not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hCH ht
    (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
      (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hSCN))

/-- The finite-support iteration of random forcing, with a pair of trees of the ground model. -/
theorem exists_ctm_fsRandom_pairOver :
    ∃ (M N : CTM.{u}), M.carrier ⊆ N.carrier ∧ aleph1In N.carrier = aleph1In M.carrier ∧
      PairOver M.carrier N.carrier ∧ SplittingOver M.carrier N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ¬ MeagreUniformityEqAleph1In N.carrier ∧ ¬ DominatingNumberEqAleph1In N.carrier ∧
      BoundingNumberEqAleph1In N.carrier ∧ SplittingNumberEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, hW⟩ := exists_ctm_gch_pairCode.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hbf, hst, hgd⟩ := exists_fsRandomBook_of_ch M hCH
  obtain ⟨e, he, hef, hw⟩ := exists_fsRandomEnumBook hb hbf hst
  obtain ⟨i, hi, hif, his⟩ := exists_fsRndBitIdx he hef hw
  let hκ : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hc, hp, -, -⟩ := fsRandom_cardinals M hGCH hb hbf hef hw hgd hi hif his hG
  let b' : RandomEscape.Book M := ⟨b, e, hb, hbf, he, hef, hw, hgd⟩
  have hbits : RandomEscape.Bits b' i := ⟨hi, hif, his⟩
  have hs := subset_genericExtension P hG.one_mem
  have h1 := ccc_aleph1In_eq M P (fsIter_hasCCC M hb hbf _ hκ) hG
  exact ⟨M, M.extend P hG, hs, h1, hW.pairOver hs h1 fun W hW hWT ↦
      fsRandom_preserves_binarySouslinTree M hb hbf hst hκ hG hW hWT,
    RandomEscape.fsRandom_splittingOver hbits hG hc, hc, hp,
    fsRandom_not_meagreCoveringEqAleph1In M hb hbf hef hw hgd hi hif his hG,
    fsRandom_not_meagreUniformityEqAleph1In M hb hbf hef hw hgd hi hif his hG,
    fsRandom_not_dominatingNumberEqAleph1In M hb hbf hef hw hgd hi hif his hG,
    fsRandom_boundingNumberEqAleph1In M hCH hb hbf he hw hG,
    fsRandom_splittingNumberEqAleph1In M hCH hb hbf he hw hG⟩

end TopologyByExample.Forcing.SplittingCompacta

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel TopologyByExample.Forcing.SplittingCompacta

variable {s b d c n B P : Bool}

/-- If a model splits with supports over a model with two Souslin trees whose product is ccc, the
profile of its cell is realised together with splitting reals with supports. -/
theorem exists_holds_of_pairOver {M : Set ZFSet.{u}} [TransitiveModel M] (V : CTM.{u})
    (h : (withTree false s b d c n B P).Cell V.carrier) (hT : PairOver M V.carrier)
    (hMV : M ⊆ V.carrier) (h1 : aleph1In V.carrier = aleph1In M)
    (hs : SplittingOver M V.carrier) (hB : B = true → b = true) (hP : P = false → d = true) :
    ∃ N : CTM.{u}, (withTree false s b d c n B P).Holds N.carrier ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨N, hN, hNs⟩ := hT.exists_extension V hMV h1 hs
  refine ⟨N, (h.removesQSets hN hB fun hv ↦ ?_).holds hN.souslin hN.noQSet
    (tower hN.noQSet) rfl rfl rfl rfl, hNs⟩
  exact not_closedPartitionIn_of_not_dominatingNumberEqAleph1In fun hd ↦
    h.largeDominating.mp (hP hv) (hN.dominating.mp hd)

/-- `𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡, cov(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠`. -/
theorem realised_cohen_splitting :
    ∃ M : CTM.{u}, (withTree false true false true true false false false).Holds M.carrier ∧
      SupportedSplittingIn M.carrier := by
  obtain ⟨M₀, M, hsub, h1, hT, hS, -, hc, hp, hs, hb, hd, hcov, hn⟩ := exists_ctm_cohen_pairCode.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine exists_holds_of_pairOver M ?_ hT hsub h1 hS (by simp) (by simp)
  constructor <;> simp [withTree, *]

/-- `𝔰 = 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠`. -/
theorem realised_fsRandom_splitting :
    ∃ M : CTM.{u}, (withTree false true false true true true false false).Holds M.carrier ∧
      SupportedSplittingIn M.carrier := by
  obtain ⟨M₀, M, hsub, h1, hT, hS, hc, hp, hcov, hn, hd, hb, hs⟩ := exists_ctm_fsRandom_pairOver.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine exists_holds_of_pairOver M ?_ hT hsub h1 hS (by simp) (by simp)
  constructor <;> simp [withTree, *]

/-- `𝔡 = ℵ₁ < non(ℳ)`, with a partition of Cantor space into `ℵ₁` closed sets and
`2^ℵ₁ = 𝔠`. -/
theorem realised_random_splitting :
    ∃ M : CTM.{u}, (withTree false true false false false true false true).Holds M.carrier ∧
      SupportedSplittingIn M.carrier := by
  obtain ⟨M, hGCH, hW⟩ := exists_ctm_gch_pairCode.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨G, hG, hT, hR, hp, hS⟩ := exists_random_pairOver M (Or.inr hCH)
    (hGCH _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) hW
  exact exists_holds_of_pairOver _ (random_cell M hCH hG hR false (by simp [hp])) hT
    (subset_genericExtension _ hG.one_mem) (ccc_aleph1In_eq M _ (randomPoset_hasCCC _ _) hG) hS
    (by simp) (by simp)

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠`. -/
theorem realised_random_cohen_splitting :
    ∃ M : CTM.{u}, (withTree false true false true false true false false).Holds M.carrier ∧
      SupportedSplittingIn M.carrier := by
  obtain ⟨-, M, -, -, -, -, hW, hc, hp, -, hb, hd, -⟩ := exists_ctm_cohen_pairCode.{u}
  obtain ⟨G, hG, hT, hR, hpN, hS⟩ := exists_random_pairOver M (Or.inl hc)
    ((power_iff_of_continuum hc).mpr hp) hW
  have hbN := (randomPoset_boundingNumberEqAleph1In_iff M _ _ hG).mpr hb
  have hdN := mt (randomPoset_dominatingNumberEqAleph1In_iff M _ _ hG).mp hd
  have hBN := not_borelIn_of_boundingNumberEqAleph1In hbN
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hdN
  have h0 := continuumEqAleph2In_implies_not_chIn hR.continuum
  have h1 := hR.splitting
  have h2 := hR.covering
  have h3 := hR.uniformity
  refine exists_holds_of_pairOver _ ?_ hT (subset_genericExtension _ hG.one_mem)
    (ccc_aleph1In_eq M _ (randomPoset_hasCCC _ _) hG) hS (by simp) (by simp)
  constructor <;> simp [withTree, *]

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture fails, with `2^ℵ₁ = 𝔠`. -/
theorem realised_random_bounding_splitting :
    ∃ M : CTM.{u}, (withTree false true true true false true false false).Holds M.carrier ∧
      SupportedSplittingIn M.carrier := by
  obtain ⟨M, hW, hc, hp, hMA, hCH, -, hb⟩ := exists_ctm_sigmaCentred_pairCode.{u}
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hMA hCH)
  obtain ⟨G, hG, hT, hR, hpN, hS⟩ := exists_random_pairOver M (Or.inl hc)
    ((power_iff_of_continuum hc).mpr hp) hW
  have hbN := mt (randomPoset_boundingNumberEqAleph1In_iff M _ _ hG).mp hb
  have hdN := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbN
  have hBN := randomPoset_not_borelIn M _ _ hG hB
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hdN
  have h0 := continuumEqAleph2In_implies_not_chIn hR.continuum
  have h1 := hR.splitting
  have h2 := hR.covering
  have h3 := hR.uniformity
  refine exists_holds_of_pairOver _ ?_ hT (subset_genericExtension _ hG.one_mem)
    (ccc_aleph1In_eq M _ (randomPoset_hasCCC _ _) hG) hS (by simp) (by simp)
  constructor <;> simp [withTree, *]

end TopologyByExample.Forcing.UniverseProfile

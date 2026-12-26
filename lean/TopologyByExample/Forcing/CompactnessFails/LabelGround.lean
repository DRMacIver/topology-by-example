/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Martin
public import TopologyByExample.Forcing.CompactnessFails.Ground
public import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.CompactnessFails.ShortHechler
import all TopologyByExample.Forcing.ConvergenceModels.TowerFamilyModels
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Grounds for iterations with labels

We need models of `𝔱 = 𝔠 = 2^ℵ₁ = ℵ₂` which contain a model of the continuum hypothesis with the
same first uncountable ordinal, and which have a coherent Souslin tree or a Souslin tree that has
the pair property. An extension by `ℵ₁` Cohen reals has an escaping sequence whose labels are the
sets of natural numbers of the smaller model.

The proofs are adapted from `TopologyByExample.Forcing.CoherentTree.Models`,
`TopologyByExample.Forcing.SouslinExtension.Models` and
`TopologyByExample.Forcing.CompactnessFails.Ground`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactnessFails

open TransitiveModel TowerFamily CoherentTree
open FilteredBook (exists_book)

/-- A model of `𝔱 = 𝔠 = 2^ℵ₁ = ℵ₂` with a coherent Souslin tree over a model of the continuum
hypothesis. -/
theorem exists_coherent_tower : ∃ K M : CTM.{u}, K.carrier ⊆ M.carrier ∧ CHIn K.carrier ∧
      aleph1In M.carrier = aleph1In K.carrier ∧ TowerNumberEqContinuumIn M.carrier ∧
      ¬ CHIn M.carrier ∧ ContinuumEqAleph2In M.carrier ∧ PowerAleph1EqContinuumIn M.carrier ∧
      ∃ W ∈ M.carrier, Coherent W ∧ IsBinarySouslinTreeIn M.carrier W := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨S, hS, hT, hm⟩ := SouslinPair.diamondIn_exists_merging_souslin hD
  let T := b3SouslinTreePoset S hS hT
  have hTc : HasCCC M.carrier T := b3SouslinTreePoset_hasCCC S hS hT
  obtain ⟨θ, Λ, f, g, hC⟩ := exists_isCode T (souslinTree_empty_and_inj hS hT).2
  obtain ⟨b, hb, hbf, hgood, hhit⟩ := exists_book hGCH (definable3_twistGood hC.mem')
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  have hst : StagesProdCCC hb hbf T := stagesProdCCC_of_twistGood hb hbf hC hgood
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := (M.extend P hG).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hTN : IsBinarySouslinTreeIn N S :=
    b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M P hS hT
      (fsIter_prod_hasCCC hb hbf hTc hst _ hκ) hG
  have hMA : MartinAxiomFor N (b3SouslinTreePoset S (hs hS) hTN) :=
    martinAxiomFor_extension hb hbf hC hTc hst hhit hG
  have hMAs : b3MAaleph1SigmaCentred N := fun Q hQ ↦
    hMA Q (b3_prod_hasCCC_of_sigmaCentred Q _ hQ (b3SouslinTreePoset_hasCCC S (hs hS) hTN))
  have hCH : ¬ CHIn N := fun h ↦
    b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMAs
      (chIn_implies_boundingNumberEqAleph1In h)
  have h2 : HasInjectionIn N (aleph2In N) (powersetIn N ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH
  obtain ⟨h0, h1, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2
    hGCH hG
  exact ⟨M, M.extend P hG, hs, gchIn_implies_chIn hGCH, ccc_aleph1In_eq M P hccc hG,
    towerNumberEqContinuumIn_of_martin
      (b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMAs ⟨h2, h0⟩), hCH, ⟨h2, h0⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h1 h2, S, hs hS, coherent_of_merging hS hT hm, hTN⟩

/-- A model of `𝔱 = 𝔠 = 2^ℵ₁ = ℵ₂` with a Souslin tree that has the pair property, over a model of
the continuum hypothesis. -/
theorem exists_pair_tower : ∃ K M : CTM.{u}, K.carrier ⊆ M.carrier ∧ CHIn K.carrier ∧
      aleph1In M.carrier = aleph1In K.carrier ∧ TowerNumberEqContinuumIn M.carrier ∧
      ¬ CHIn M.carrier ∧ ContinuumEqAleph2In M.carrier ∧ PowerAleph1EqContinuumIn M.carrier ∧
      ∃ W ∈ M.carrier, IsBinarySouslinTreeIn M.carrier W ∧
        ∀ (N : Set ZFSet.{u}) [TransitiveModel N], M.carrier ⊆ N →
          aleph1In N = aleph1In M.carrier → IsBinarySouslinTreeIn N W → SouslinPairIn N := by
  obtain ⟨M, hGCH, W, hW, hWT, hN⟩ := exists_ctm_gch_souslinPair.{u}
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
  have h1N := ccc_aleph1In_eq M P hccc hG
  exact ⟨M, M.extend P hG, hs, gchIn_implies_chIn hGCH, h1N,
    towerNumberEqContinuumIn_of_martin hSCN, hCH, ⟨h2, h0⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h1 h2, W, hs hW, fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf
      (fun β hβ hGood Gβ hGβ ↦ (b3_fsIter_isSigmaCentred_iff M hb hbf
        (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ) hGood.1).mp
        (hSC β hβ hGood) Gβ hGβ) hκ hG hW hWT,
    fun K _ hK h1 hT ↦ hN K (hs.trans hK) (h1.trans h1N) hT⟩

/-- A model `N` with an escaping sequence given by `d`, which keeps the cardinals of a model `M` of
`𝔱 = 𝔠 = ℵ₂`. The labels are the subsets of `ω` in a model `K` of the continuum hypothesis. -/
structure LabelGround (K M N : CTM.{u}) (d : EscapeData.{u}) : Prop where
  keeps : KeepsCardinals M N
  tower : TowerNumberEqContinuumIn M.carrier
  not_ch : ¬ CHIn M.carrier
  subset : K.carrier ⊆ N.carrier
  ch : CHIn K.carrier
  aleph1 : aleph1In N.carrier = aleph1In K.carrier
  cardinals : ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier
  data : d.In N.carrier
  index : d.W = aleph1In N.carrier
  points : d.L = cantorRealsIn N.carrier
  labels : d.Z = powersetIn K.carrier ZFSet.omega
  finite : d.F = b3FinSubsetsIn K.carrier ZFSet.omega
  join : ∃ j ∈ N.carrier, IsJoin d j
  escapes : d.Escapes N.carrier

/-- Cohen reals give an escaping sequence and preserve Souslin trees. -/
theorem exists_labelGround {K M : CTM.{u}} (hKM : K.carrier ⊆ M.carrier) (hKCH : CHIn K.carrier)
    (h1 : aleph1In M.carrier = aleph1In K.carrier) (ht : TowerNumberEqContinuumIn M.carrier)
    (hCH : ¬ CHIn M.carrier) (hc : ContinuumEqAleph2In M.carrier)
    (hp : PowerAleph1EqContinuumIn M.carrier) :
    ∃ (N : CTM.{u}) (d : EscapeData.{u}), LabelGround K M N d ∧ M.carrier ⊆ N.carrier ∧
      ∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T → IsBinarySouslinTreeIn N.carrier T := by
  have hω : ZFSet.omega.{u} ∈ K.carrier := omega_mem
  obtain ⟨H, hH, -⟩ := exists_generic K (addOne K) (addOne K).one_mem_P
  obtain ⟨j, hj, hJ⟩ := cohenData_exists_join hH
  obtain ⟨G, hG, -⟩ := exists_generic M (addOne M) (addOne M).one_mem_P
  have hccc : HasCCC M.carrier (addOne M) := cohenPoset_hasCCC aleph1In_mem
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hG
  have hsmall : HasInjectionIn M.carrier (addOne M).P (aleph2In M.carrier) :=
    hasInjectionIn_trans (addOne M).P_mem aleph1In_mem aleph2In_mem
      (hasInjectionIn_cohenPoset_card aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)
      (hasInjectionIn_of_subset aleph1In_mem
        (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))
  have hZ := hKM (powersetIn_mem hω)
  have hF := hKM (b3FinSubsetsIn_mem hω)
  have hd := cohenData_in hG
  refine ⟨M.extend _ hG, { cohenData hG with
      Z := powersetIn K.carrier ZFSet.omega, F := b3FinSubsetsIn K.carrier ZFSet.omega },
    { keeps := keepsCardinals_of_ccc M _ hccc hG
      tower := ht
      not_ch := hCH
      subset := hKM.trans hMN
      ch := hKCH
      aleph1 := h1N.trans h1
      cardinals := continuum_of_ccc M _ hccc hsmall hc hp hG
      data := ⟨hd.W, hd.l, hd.L, hMN hZ, hMN hF, hd.func⟩
      index := (cohenData_W hG).trans h1N.symm
      points := cohenData_L hG
      labels := rfl
      finite := rfl
      join := ⟨j, hMN (hKM hj), ?_, ?_⟩
      escapes := (cohenData_escapes hG).restrict ?_ ?_ (hMN hF) }, hMN, fun T hT hST ↦
        cohenPoset_preserves_binarySouslinTree M aleph1In_mem hG hT hST⟩
  · have h := hJ.func
    rwa [cohenData_Z] at h
  · have h := hJ.refine
    rwa [cohenData_F] at h
  · rw [cohenData_Z]
    exact fun y hy ↦ (mem_powersetIn omega_mem).mpr
      (((mem_powersetIn hω).mp hy).imp_left (hKM ·))
  · rw [cohenData_F]
    intro O hO
    obtain ⟨h1, h2, n, f, hf, hfb⟩ := (mem_b3FinSubsetsIn hω).mp hO
    exact (mem_b3FinSubsetsIn omega_mem).mpr ⟨hKM h1, h2, n, f, hKM hf, hfb⟩

end TopologyByExample.Forcing.CompactnessFails

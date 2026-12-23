/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.TowerFamilyModels
public import TopologyByExample.Forcing.QSetIteration.Ground
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.SouslinExtension.Models

/-!
# Escaping sequences over a model of `𝔱 = 𝔠 = ℵ₂`

Start with a model `K` of the generalised continuum hypothesis which has a Souslin tree. An
iteration of `σ`-centred posets gives a model `M` of `𝔱 = 𝔠 = 2^ℵ₁ = ℵ₂` in which the tree is still
Souslin. Then add `ℵ₁` Cohen reals to `M`. They escape all codes, where the parameters are the
subsets of `ω` in `K`. The set of parameters has size `ℵ₁`, so that the finite support iterations of
`TopologyByExample.Forcing.QSetIteration` can start from the last model.

In all ccc extensions of `M` with `𝔠 = ℵ₂` there is a tower family with more than `𝔠` chains.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel TowerFamily

/-- An escaping sequence still escapes when there are fewer parameters and neighbourhoods. -/
theorem EscapeData.Escapes.restrict {N : Set ZFSet.{u}} [TransitiveModel N] {d : EscapeData.{u}}
    (h : d.Escapes N) {Z F : ZFSet.{u}} (hZ : Z ⊆ d.Z) (hF : F ⊆ d.F) (hFN : F ∈ N) :
    EscapeData.Escapes { d with Z := Z, F := F } N := by
  intro C hC
  have hI := prod_mem (rndBinSeqs_mem (M := N)) hFN
  have hC' : ZFSet.sep (· ∈ C) (ZFSet.prod rndBinSeqs F) ∈ N :=
    sep_mem_of_definable (DefinablePred.mem_const hC 0) hI
  have hm {t O : ZFSet.{u}} : ZFSet.pair t O ∈ ZFSet.sep (· ∈ C) (ZFSet.prod rndBinSeqs F) ↔
      (t ∈ rndBinSeqs ∧ O ∈ F) ∧ ZFSet.pair t O ∈ C := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  obtain ⟨β, hβ, hb⟩ := h _ hC'
  refine ⟨β, hβ, fun ξ y ⟨hξ, hy, hw, x, hx, hξx, hmi⟩ ↦ hb ξ y ⟨hξ, hZ hy, fun s hs ↦ ?_, x, hx,
    hξx, fun t ht O _ hto hts ↦ ?_⟩⟩
  · obtain ⟨t, ht, hst, O, hO, ha, hto⟩ := hw s hs
    exact ⟨t, ht, hst, O, hF hO, ha, hm.mpr ⟨⟨ht, hO⟩, hto⟩⟩
  · exact hmi t ht O (hm.mp hto).1.2 (hm.mp hto).2 hts

namespace CompactnessFails

/-- A model of `𝔱 = 𝔠 = 2^ℵ₁ = ℵ₂` which contains a model of the generalised continuum hypothesis
with the same first uncountable ordinal, and in which a tree of the smaller model is Souslin. -/
theorem exists_ctm_tower_over_gch :
    ∃ K M : CTM.{u}, K.carrier ⊆ M.carrier ∧ GCHIn K.carrier ∧
      aleph1In M.carrier = aleph1In K.carrier ∧ ExistsBinarySouslinTreeIn M.carrier ∧
      TowerNumberEqContinuumIn M.carrier ∧ ¬ CHIn M.carrier ∧
      HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
        (aleph2In M.carrier) := by
  obtain ⟨K, hGCH, W, hW, hWT, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨b, hb, hbf, hSC, hHit⟩ := b3_exists_sigmaCentred_book (M := K.carrier) hGCH
  let hκ : aleph2In K.carrier ∈ insert (aleph2In K.carrier) (aleph2In K.carrier) :=
    ZFSet.mem_insert _ _
  let P := fsIterPoset K.carrier b hb hbf (aleph2In K.carrier) hκ
  have hccc : HasCCC K.carrier P := fsIter_hasCCC K hb hbf _ hκ
  obtain ⟨G, hG, -⟩ := exists_generic K P P.one_mem_P
  let M := (K.extend P hG).carrier
  have hMA : b3MAaleph1SigmaCentred M :=
    b3_fsIter_satisfies_MA_aleph1_sigmaCentred K hb hbf hHit hG
  have hCH : ¬ CHIn M := fun h ↦ b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMA
    (chIn_implies_boundingNumberEqAleph1In h)
  have h2 : HasInjectionIn M (aleph2In M) (powersetIn M ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH
  obtain ⟨h0, h1, -⟩ := ccc_aleph2_poset_cardinal_bounds K P hccc hasInjectionIn_fsDomain_aleph2
    hGCH hG
  have hs : K.carrier ⊆ M := subset_genericExtension P hG.one_mem
  exact ⟨K, K.extend P hG, hs, hGCH, ccc_aleph1In_eq K P hccc hG, ⟨W, hs hW,
    fsIter_sigmaCentred_preserves_binarySouslinTree K hb hbf
      (fun β hβ hGood Gβ hGβ ↦ (b3_fsIter_isSigmaCentred_iff K hb hbf
        (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ) hGood.1).mp
        (hSC β hβ hGood) Gβ hGβ) hκ hG hW hWT⟩,
    pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
      (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn
        (b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMA ⟨h2, h0⟩)), hCH, h1⟩

/-- A model `N` which has the properties needed of the start of an iteration and which keeps the
cardinals of a model of `𝔱 = 𝔠 = ℵ₂`. The data `d` describe an escaping sequence in `N` whose
parameters are the subsets of `ω` in a model `K` of the continuum hypothesis. -/
structure Base (K M N : CTM.{u}) (d : EscapeData.{u}) : Prop where
  keeps : KeepsCardinals M N
  tower : TowerNumberEqContinuumIn M.carrier
  not_ch : ¬ CHIn M.carrier
  subset : K.carrier ⊆ N.carrier
  ch : CHIn K.carrier
  aleph1 : aleph1In N.carrier = aleph1In K.carrier
  pow : HasInjectionIn N.carrier (powersetIn N.carrier (aleph1In N.carrier)) (aleph2In N.carrier)
  tree : ExistsBinarySouslinTreeIn N.carrier
  data : d.In N.carrier
  index : d.W = aleph1In N.carrier
  points : d.L = cantorRealsIn N.carrier
  labels : d.Z = powersetIn K.carrier ZFSet.omega
  finite : d.F = b3FinSubsetsIn K.carrier ZFSet.omega
  join : ∃ j ∈ N.carrier, IsJoin d j
  escapes : d.Escapes N.carrier

/-- There is a suitable start of an iteration over a model of `𝔱 = 𝔠 = ℵ₂`. -/
theorem exists_base : ∃ (K M N : CTM.{u}) (d : EscapeData.{u}), Base K M N d := by
  obtain ⟨K, M, hKM, hGCH, h1, ⟨T, hT, hST⟩, ht, hCH, hpow⟩ := exists_ctm_tower_over_gch.{u}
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
  refine ⟨K, M, M.extend _ hG, { cohenData hG with
      Z := powersetIn K.carrier ZFSet.omega, F := b3FinSubsetsIn K.carrier ZFSet.omega },
    { keeps := keepsCardinals_of_ccc M _ hccc hG
      tower := ht
      not_ch := hCH
      subset := hKM.trans hMN
      ch := gchIn_implies_chIn hGCH
      aleph1 := h1N.trans h1
      pow := (ccc_aleph2_poset_pow1To2_of_pow1To2 M _ hccc hsmall hpow hG).2
      tree := ⟨T, hMN hT, cohenPoset_preserves_binarySouslinTree M aleph1In_mem hG hT hST⟩
      data := ⟨hd.W, hd.l, hd.L, hMN hZ, hMN hF, hd.func⟩
      index := (cohenData_W hG).trans h1N.symm
      points := cohenData_L hG
      labels := rfl
      finite := rfl
      join := ⟨j, hMN (hKM hj), ?_, ?_⟩
      escapes := (cohenData_escapes hG).restrict ?_ ?_ (hMN hF) }⟩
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

end CompactnessFails

end TopologyByExample.Forcing

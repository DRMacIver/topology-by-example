/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.FSRandom.Real
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Iteration.FiniteSupport.Coordinates

/-!
# A Cohen real read from the first bits of random reals

Given a sequence of stages, read one bit from each stage. The resulting sequence
is a real in the extension. A ground table of singleton conditions allows us to
express, in the ground model, the dense sets used to avoid nowhere dense trees.

This argument was written by Gemini (Google's AI model) under the direction of
David R. MacIver. Codex (OpenAI's AI model) separated the argument under the
direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

namespace TopologyByExample.Forcing

open ZFSet

universe u

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The Cohen real extracted from the 0-th bits of the `ω`-sequence of stage random reals along
`seqα : ω → ω₂^M`. -/
def fsRandomCohenReal (bitIdx seqα GSet : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      pr = ZFSet.pair n b ∧ ∃ p ∈ GSet,
      ZFSet.pair (apply seqα n) (apply bitIdx (ZFSet.pair (apply seqα n) (ZFSet.pair ∅ b))) ∈ p)
    (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2))

/-- Helper: `fsRandomCohenReal bitIdx seqα (genericSet P₂ G) ∈ cantorRealsIn MG`. -/
theorem fsRandomCohenReal_mem_cantorRealsIn (M : CTM.{u})
    {book eBook bitIdx seqα : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (rndBitTree n b)) ∈ apply eBook γ)
    (hSeqM : seqα ∈ M.carrier)
    (hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} (aleph2In M.carrier) seqα)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)
    fsRandomCohenReal bitIdx seqα (genericSet P₂ G) ∈ cantorRealsIn (M.extend P₂ hG).carrier := by
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  let MG := (M.extend P₂ hG).carrier
  have : TransitiveModel MG := (M.extend P₂ hG).model
  have hSubMG : M.carrier ⊆ MG := subset_genericExtension P₂ hG.toIsFilter.one_mem
  have hGSetMG : genericSet P₂ G ∈ MG := genericSet_mem_genericExtension P₂ hG.toIsFilter
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have hTwoMG : zfNat.{u} 2 ∈ MG := TransitiveModel.trans hWMG (zfNat_mem_omega 2)
  have hcMG : fsRandomCohenReal bitIdx seqα (genericSet P₂ G) ∈ MG := by
    have hSeq := hSubMG hSeqM
    have hBit := hSubMG hBitM
    exact TransitiveModel.sep_mem_of_definable (by zfdef)
      (TransitiveModel.prod_mem hWMG hTwoMG)
  refine (mem_cantorRealsIn (M := MG)).mpr ⟨hcMG, ZFSet.sep_subset, fun n hn => ?_⟩
  have hγ2 : apply seqα n ∈ aleph2In M.carrier := apply_mem_codomain hSeqFunc hn
  have hrC := (fsRndReal_mem_cantorRealsIn M hBookM hBookFunc heBookFunc hAllStageWith
    hAllGood hBitM hBitFunc hBitSpec hγ2 hG).1
  have hrF := ((mem_cantorRealsIn (M := MG)).mp hrC).2
  obtain ⟨b, h0b, hUniq⟩ := hrF.2 ∅ ZFSet.omega_zero
  have hb2 : b ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hrF.1 h0b)).2
  have hIff : ∀ b' ∈ zfNat.{u} 2,
      ZFSet.pair n b' ∈ fsRandomCohenReal bitIdx seqα (genericSet P₂ G) ↔
      ZFSet.pair (∅ : ZFSet.{u}) b' ∈ fsRndReal bitIdx (genericSet P₂ G) (apply seqα n) := by
    intro b' hb'
    simp only [fsRandomCohenReal, fsRndReal, ZFSet.mem_sep, ZFSet.pair_mem_prod, hn, hb',
      ZFSet.omega_zero, true_and]
    constructor
    · rintro ⟨_, _, _, _, hp, hEx⟩; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨∅, ZFSet.omega_zero, b', hb', rfl, hEx⟩
    · rintro ⟨_, _, _, _, hp, hEx⟩; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨n, hn, b', hb', rfl, hEx⟩
  refine ⟨b, (hIff b hb2).mpr h0b, fun b' hb' => ?_⟩
  have hb'2 : b' ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hb')).2
  exact hUniq b' ((hIff b' hb'2).mp hb')

/-- Helper: build the ground-model table `singMap : (ω × 2) → P₂.P` mapping `(n, b)` to
`{(apply seqα n, apply bitIdx (apply seqα n, (∅, b)))}`. -/
theorem exists_fsRandom_singMap {bitIdx seqα : ZFSet.{u}}
    (hBitM : bitIdx ∈ M)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M) bitIdx)
    (hSeqM : seqα ∈ M) (hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} (aleph2In M) seqα) :
    ∃ singMap ∈ M,
      ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)) (fsDomain M (aleph2In M)) singMap ∧
      ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
        apply singMap (ZFSet.pair n b) =
          {(ZFSet.pair (apply seqα n)
            (apply bitIdx (ZFSet.pair (apply seqα n) (ZFSet.pair ∅ b))))} := by
  have hWM : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hTwoM : zfNat.{u} 2 ∈ M := TransitiveModel.trans hWM (zfNat_mem_omega 2)
  let R (x q : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, ∃ b ∈ zfNat 2,
    x = ZFSet.pair n b ∧
      q = {ZFSet.pair (apply seqα n) (apply bitIdx (ZFSet.pair (apply seqα n) (ZFSet.pair ∅ b)))}
  have hd : Definable2 M R := by zfdef
  have he : ∀ x ∈ ZFSet.prod ZFSet.omega (zfNat 2), ∃ q ∈ fsDomain M (aleph2In M), R x q := by
    intro x hx
    obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp hx
    have hγ := apply_mem_codomain hSeqFunc hn
    have hξ := apply_mem_codomain hBitFunc
      (ZFSet.pair_mem_prod.mpr ⟨hγ, ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, hb⟩⟩)
    exact ⟨_, singleton_mem_fsDomain aleph2In_mem hγ hξ, n, hn, b, hb, rfl, rfl⟩
  obtain ⟨f, hf, hff, hs⟩ := exists_selector_of_definable
    (TransitiveModel.prod_mem hWM hTwoM) (fsDomain_mem aleph2In_mem) hd he
  refine ⟨f, hf, hff, fun n hn b hb ↦ ?_⟩
  obtain ⟨_, _, _, _, hp, hq⟩ := hs _ (ZFSet.pair_mem_prod.mpr ⟨hn, hb⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  exact hq

/-- Helper: definability in `M` of the density set `D` for `fsRandom_cohenReal_avoids_nwd`. -/
theorem fsRandom_cohen_dense_set_mem (M : CTM.{u}) {book α F_T singMap : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hFTFuns : F_T ∈ TransitiveModel.funsIn M.carrier rndBinSeqs.{u}
      (antichainsIn M.carrier (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2))))
    (hSingM : singMap ∈ M.carrier) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    ZFSet.sep (fun p =>
      (∃ s ∈ rndBinSeqs.{u}, ∀ t ∈ rndBinSeqs.{u}, s ⊆ t →
        ∀ u ∈ Pα.P, Pα.Le u (restrict p α) →
          ∃ v ∈ Pα.P, Pα.Le v u ∧ ∃ w ∈ apply F_T t, Pα.Le v w) ∨
      (∃ t ∈ rndBinSeqs.{u},
        (∀ w ∈ apply F_T t, ∀ v ∈ Pα.P, ¬ (Pα.Le v (restrict p α) ∧ Pα.Le v w)) ∧
        ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ZFSet.pair n b ∈ t →
          P₂.Le p (apply singMap (ZFSet.pair n b)))) P₂.P ∈ M.carrier := by
  intro _ P₂ _ Pα
  have hαM := TransitiveModel.trans aleph2In_mem hα2
  have hFTM := TransitiveModel.trans
    (TransitiveModel.funsIn_mem rndBinSeqs_mem (antichainsIn_mem Pα)) hFTFuns
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hWM : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hTwoM : zfNat.{u} 2 ∈ M.carrier := TransitiveModel.trans hWM (zfNat_mem_omega 2)
  have hP := Pα.P_mem
  have hle := definable_le Pα
  have hle₂ := definable_le P₂
  exact TransitiveModel.sep_mem_of_definable (by zfdef [hle, hle₂]) P₂.P_mem

end TopologyByExample.Forcing

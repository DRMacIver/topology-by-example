/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.FSRandom.CohenAvoidance
import TopologyByExample.Forcing.Iteration.CaptureFamilies
import TopologyByExample.Forcing.Iteration.FiniteSupport.Coordinates

/-!
# Cardinal characteristics of the finite support iteration of random forcing

This module proves the cardinal-arithmetic and Cichoń's-diagram invariants of the length-`ω₂`
finite-support iteration of single-real random forcing over a countable transitive model
`M ⊨ GCH` (Model A):

* `fsRandom_cardinals`: `𝔠 = 2^{ℵ₁} = ℵ₂`, `¬ CH`, and `¬ (ℵ_ω ≤ 2^𝔠)`.
* `fsRandom_not_meagreUniformityEqAleph1In` and `fsRandom_not_existsLuzinSetIn`:
  `non(ℳ) > ℵ₁` (and hence no Luzin set), because every `X ⊆ 2^ω` of size `≤ ℵ₁` lies in
  `M[G_α]` and is covered by the countable Rothberger-XOR nowhere-dense family centered at the
  fresh stage-`α` random real `r_α`.
* `fsRandom_not_meagreCoveringEqAleph1In`, `fsRandom_not_dominatingNumberEqAleph1In`, and
  `fsRandom_not_existsSierpinskiSetIn`: `cov(ℳ) > ℵ₁` (and hence `𝔡 > ℵ₁` and no Sierpiński
  set), because for any family `ℱ ⊆ M[G_α]` of nowhere-dense trees, the `ω`-sequence of 0-th bits
  `c(n) := r_{α + n}(0)` of the next `ω` random reals is Cohen-generic over `M[G_α]`.

The stage argument uses the positive witnesses of Vinicius de Oliveira Rodrigues,
*Teoria dos Conjuntos*, Theorem 16.4.10, via `StageCapture.finiteSupport_family`.

This file was written by Gemini (Google's AI model) and the stage argument revised by
Codex (OpenAI's AI model) working under the direction of David R. MacIver.
Codex separated the Cohen real argument and applied the common stage lemmas under the
direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

namespace TopologyByExample.Forcing

open ZFSet

universe u

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ## Cardinal Arithmetic (`𝔠 = 2^{ℵ₁} = ℵ₂`, `¬ CH`) -/

/-- **Cardinal arithmetic in FS-iterated random forcing over `M ⊨ GCH`:**
`𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠 = ℵ₂`, `¬ CH`, and `¬ (ℵ_ω ≤ 2^𝔠)`. -/
theorem fsRandom_cardinals (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {book eBook bitIdx : ZFSet.{u}}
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
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let MG := (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier
    ContinuumEqAleph2In MG ∧ PowerAleph1EqContinuumIn MG ∧
      ¬ CHIn MG ∧ ¬ PowerContinuumGeAlephOmegaIn MG := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have hCCC₂ : HasCCC M.carrier P₂ := fsIter_hasCCC M hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let MG := (M.extend P₂ hG).carrier
  have : TransitiveModel MG := (M.extend P₂ hG).model
  have h2Eq : aleph2In MG = aleph2In M.carrier := ccc_aleph2In_eq M P₂ hCCC₂ hG
  have ⟨hPowWTo2, hPow1To2, hNotPowGe⟩ :=
    ccc_aleph2_poset_cardinal_bounds M P₂ hCCC₂ (hasInjectionIn_fsDomain_aleph2 (M := M.carrier))
      hGCH hG
  have h2ToC : HasInjectionIn MG (aleph2In MG) (cantorRealsIn MG) := h2Eq.symm ▸
    fsRndReal_inj_aleph2 M hBookM hBookFunc heBookFunc hAllStageWith hAllGood
      hBitM hBitFunc hBitSpec hG
  have h2ToPowW : HasInjectionIn MG (aleph2In MG)
      (TransitiveModel.powersetIn MG ZFSet.omega.{u}) :=
    hasInjectionIn_trans aleph2In_mem cantorRealsIn_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) h2ToC
      (hasInjectionIn_cantorRealsIn_powerset_omega (M := MG))
  have hC2 : ContinuumEqAleph2In MG := ⟨h2ToPowW, hPowWTo2⟩
  have hP1 : PowerAleph1EqContinuumIn MG :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1To2 h2ToPowW
  exact ⟨hC2, hP1, continuumEqAleph2In_implies_not_chIn hC2, hNotPowGe⟩

/-! ## `non(ℳ) > ℵ₁` and No Luzin Set -/

/-- **Meagre uniformity fails to be `ℵ₁` (`non(ℳ) > ℵ₁`)** in FS-iterated random forcing:
every `X ⊆ 2^ω` of size `≤ ℵ₁` in `M[G]` is absorbed into `M[G_α]` and covered by the countable
nowhere-dense Rothberger-XOR family centered at the fresh random real `r_α`. -/
theorem fsRandom_not_meagreUniformityEqAleph1In (M : CTM.{u})
    {book eBook bitIdx : ZFSet.{u}}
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
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ MeagreUniformityEqAleph1In (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let MG := (M.extend P₂ hG).carrier
  have : TransitiveModel MG := (M.extend P₂ hG).model
  have hSubMG : M.carrier ⊆ MG := subset_genericExtension P₂ hG.toIsFilter.one_mem
  rintro ⟨X, hXMG, hXInj, hXSub, hXNonMeag⟩
  let NB := ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)
  have hWM : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hTwoM : zfNat.{u} 2 ∈ M.carrier := TransitiveModel.trans hWM (zfNat_mem_omega 2)
  have hNBM : NB ∈ M.carrier := TransitiveModel.prod_mem hWM hTwoM
  have hNBInj : HasInjectionIn M.carrier NB (aleph1In M.carrier) := by
    have hSubWW : NB ⊆ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} := fun z hz => by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩
    have hCardW : IsCardinalIn M.carrier ZFSet.omega.{u} := isCardinalIn_alephNatIn 0
    exact hasInjectionIn_trans hNBM hWM aleph1In_mem
      (hasInjectionIn_trans hNBM (TransitiveModel.prod_mem hWM hWM) hWM
        (hasInjectionIn_of_subset hNBM hSubWW)
        (hasInjectionIn_card_prod_self hWM hCardW (fun _ h => h)))
      (hasInjectionIn_of_subset hWM omega_subset_aleph1In)
  have hXSubPow : X ⊆ TransitiveModel.powersetIn MG NB := fun x hxX => by
    obtain ⟨hxM, hxF⟩ := (mem_cantorRealsIn (M := MG)).mp (hXSub hxX)
    exact (TransitiveModel.mem_powersetIn (hSubMG hNBM)).mpr ⟨hxM, hxF.1⟩
  obtain ⟨α, hα2, hXInα⟩ := fsIter_aleph1_subset_stage M hBookM hBookFunc hNBM hNBInj hG
    hXMG hXSubPow hXInj
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns
    (fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ) hG
  let MGα := (M.extend Pα hGα).carrier
  have : TransitiveModel MGα := (M.extend Pα hGα).model
  have hSubMGα : M.carrier ⊆ MGα := subset_genericExtension Pα hGα.toIsFilter.one_mem
  have hCardW : IsCardinalIn M.carrier ZFSet.omega.{u} := isCardinalIn_alephNatIn 0
  obtain ⟨π₀, hπ₀M, hπ₀Inj⟩ := hasInjectionIn_card_prod_self (M := M.carrier) hWM
    hCardW (fun _ h => h)
  let r := fsRndReal bitIdx (genericSet P₂ G) α
  have hrC : r ∈ cantorRealsIn MG := (fsRndReal_mem_cantorRealsIn M hBookM hBookFunc heBookFunc
    hAllStageWith hAllGood hBitM hBitFunc hBitSpec hα2 hG).1
  obtain ⟨hrMG, hrF⟩ := (mem_cantorRealsIn (M := MG)).mp hrC
  obtain ⟨cr, hcrMG, hcrFunc, _, hcrApp⟩ :=
    exists_xorRothCode (M := MG) (hSubMG hπ₀M) hπ₀Inj hrMG hrF
  let ℱ := ran cr
  have hℱMG : ℱ ∈ MG := ran_mem hcrMG
  have hℱCnt : IsCountableIn MG ℱ := isCountableIn_of_hasSurjectionIn hℱMG TransitiveModel.omega_mem
    ⟨cr, hcrMG, ⟨fun pr hpr => let ⟨k, hk, _, _, hE⟩ := ZFSet.mem_prod.mp (hcrFunc.1 hpr)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hk, mem_ran.mpr ⟨k, hE ▸ hpr⟩⟩, hcrFunc.2⟩,
     fun T hT => let ⟨k, hkT⟩ := mem_ran.mp hT
        ⟨k, (ZFSet.pair_mem_prod.mp (hcrFunc.1 hkT)).1, hkT⟩⟩ isCountableIn_omega
  have hℱNwd : ∀ T ∈ ℱ, IsNowhereDenseTree T := fun T hT => by
    obtain ⟨kW, hkT⟩ := mem_ran.mp hT
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hcrFunc.1 hkT)).1
    have hTEq : T = xorRothTree π₀ r (zfNat.{u} k) :=
      (apply_eq_of_mem (isFunction_of_isFunc hcrFunc) hkT).symm.trans (hcrApp k)
    exact hTEq ▸ xorRothTree_isNowhereDense hπ₀Inj hrF (zfNat_mem_omega k)
  obtain ⟨x, hxX, hxMiss⟩ := hXNonMeag ℱ hℱMG hℱCnt hℱNwd
  have hxMGα : x ∈ MGα := hXInα x hxX
  have hxF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) x :=
    ((mem_cantorRealsIn (M := MG)).mp (hXSub hxX)).2
  obtain ⟨cx, hcxMGα, _, hcxNull, hcxApp⟩ :=
    exists_xorRothCode (M := MGα) (hSubMGα hπ₀M) hπ₀Inj hxMGα hxF
  have hNotNull := fsRndReal_avoids_nullCode M hBookM hBookFunc heBookFunc hAllStageWith hAllGood
    hBitM hBitFunc hBitSpec hα2 hG cx hcxMGα hcxNull
  unfold InNullCode at hNotNull; push Not at hNotNull
  obtain ⟨k, hkBody⟩ := hNotNull
  rw [hcxApp k] at hkBody
  have hxBody : InTreeBody x (xorRothTree π₀ r (zfNat.{u} k)) :=
    xorRothTree_inTreeBody_symm hrF hxF hkBody
  have hMemℱ : xorRothTree π₀ r (zfNat.{u} k) ∈ ℱ := by
    rw [← hcrApp k]
    exact mem_ran.mpr ⟨zfNat k, pair_apply_mem (isFunction_of_isFunc hcrFunc)
      ((dom_eq_of_isFunc hcrFunc).symm ▸ zfNat_mem_omega k)⟩
  exact hxMiss _ hMemℱ hxBody

/-- **No Luzin set** in FS-iterated random forcing. -/
theorem fsRandom_not_existsLuzinSetIn (M : CTM.{u}) {book eBook bitIdx : ZFSet.{u}}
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
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ ExistsLuzinSetIn (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier := fun hLuz =>
  fsRandom_not_meagreUniformityEqAleph1In M hBookM hBookFunc heBookFunc hAllStageWith hAllGood
    hBitM hBitFunc hBitSpec hG (existsLuzinSetIn_implies_meagreUniformityEqAleph1In hLuz)

/-- **Meagre covering fails to be `ℵ₁` (`cov(ℳ) > ℵ₁`)** in FS-iterated random forcing:
any family `ℱ` of `≤ ℵ₁` nowhere-dense trees in `M[G]` is absorbed into `M[G_α]`, and the
`ω`-sequence of 0-th bits of the next `ω` random reals avoids every `T ∈ ℱ`. -/
theorem fsRandom_not_meagreCoveringEqAleph1In (M : CTM.{u})
    {book eBook bitIdx : ZFSet.{u}}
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
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ MeagreCoveringEqAleph1In (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let MG := (M.extend P₂ hG).carrier
  have : TransitiveModel MG := (M.extend P₂ hG).model
  rintro ⟨ℱ, hℱMG, hℱInj, hℱNwd, hℱCov⟩
  have hBInj1 : HasInjectionIn M.carrier rndBinSeqs.{u} (aleph1In M.carrier) :=
    hasInjectionIn_trans rndBinSeqs_mem TransitiveModel.omega_mem aleph1In_mem
      (isCountableIn_rndBinSeqs (M := M.carrier))
      (hasInjectionIn_of_subset TransitiveModel.omega_mem omega_subset_aleph1In)
  have hℱSubPow : ℱ ⊆ TransitiveModel.powersetIn MG rndBinSeqs.{u} := fun T hT =>
    (TransitiveModel.mem_powersetIn rndBinSeqs_mem).mpr
      ⟨TransitiveModel.trans hℱMG hT, (hℱNwd T hT).1⟩
  obtain ⟨α, hα2, hℱInα⟩ := fsIter_aleph1_subset_stage M hBookM hBookFunc rndBinSeqs_mem hBInj1 hG
    hℱMG hℱSubPow hℱInj
  obtain ⟨seqα, hSeqM, hSeqFunc, _, _, hSeqLt, hSeqSub⟩ := exists_aleph2In_succSeq hα2
  have hcC := fsRandomCohenReal_mem_cantorRealsIn M hBookM hBookFunc heBookFunc hAllStageWith
    hAllGood hBitM hBitFunc hBitSpec hSeqM hSeqFunc hG
  obtain ⟨T, hTℱ, hcT⟩ := hℱCov _ hcC
  exact fsRandom_cohenReal_avoids_nwd M hBookM hBookFunc heBookFunc hAllStageWith hAllGood
    hBitM hBitFunc hBitSpec hα2 hSeqM hSeqFunc hSeqLt hSeqSub hG T (hℱInα T hTℱ) (hℱNwd T hTℱ) hcT

/-- **Dominating number exceeds `ℵ₁` (`𝔡 > ℵ₁`)** in FS-iterated random forcing. -/
theorem fsRandom_not_dominatingNumberEqAleph1In (M : CTM.{u})
    {book eBook bitIdx : ZFSet.{u}}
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
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ DominatingNumberEqAleph1In (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier := fun hD =>
  fsRandom_not_meagreCoveringEqAleph1In M hBookM hBookFunc heBookFunc hAllStageWith hAllGood
    hBitM hBitFunc hBitSpec hG (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hD)

/-- **No Sierpiński set** in FS-iterated random forcing. -/
theorem fsRandom_not_existsSierpinskiSetIn (M : CTM.{u})
    {book eBook bitIdx : ZFSet.{u}}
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
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ ExistsSierpinskiSetIn (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier := fun hS =>
  fsRandom_not_meagreCoveringEqAleph1In M hBookM hBookFunc heBookFunc hAllStageWith hAllGood
    hBitM hBitFunc hBitSpec hG (existsSierpinskiSetIn_implies_meagreCoveringEqAleph1In hS)

end TopologyByExample.Forcing

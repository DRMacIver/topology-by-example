/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SmallSplitting.ManySplit
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.LargeMAModel
import all TopologyByExample.Forcing.HechlerIteration.Ground

/-!
# Cohen stages in iterations with an arbitrary bookkeeping function

A finite support iteration of length `ℵ_{ω+1}` adds `ℵ_{ω+1}` reals and gives `𝔰 ≤ ℵ₂` if a name `F`
for the Cohen poset is used at arbitrarily late stages, whatever happens at the other stages.

* `IsCohenName`: `F` is a name for the finite binary sequences, coded by countable ordinals.
* `exists_isCohenName`: there is such a name.
* `IsCohenName.manySplitIn`: all but `ℵ₁` of `ℵ₂` Cohen reals split a given infinite set.
* `IsCohenName.lambda_reals`: there are at least `ℵ_{ω+1}` reals.
* `LargeMASplitting.manySplitIn` and `LargeMASplitting.splittingNumberLeAleph2In`: the case in which
  every name is used at arbitrarily late stages.

The proof of `IsCohenName.lambda_reals` is adapted from
`TopologyByExample.Forcing.Examples.LargeMAModel`, which was written by Gemini (Google's AI model)
working under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel LargeMASplitting

/-- In the iteration with the bookkeeping function `book`, the name `F` is evaluated to the reverse
inclusion of the finite binary sequences, which are enumerated by `dec`. -/
structure IsCohenName (M : CTM.{u}) {book : ZFSet.{u}} (hB : book ∈ M.carrier)
    (hF : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (dec F : ZFSet.{u}) : Prop where
  /-- The enumeration belongs to the model. -/
  dec_mem : dec ∈ M.carrier
  /-- The enumeration is a function. -/
  dec_func : ZFSet.IsFunc (aleph1In M.carrier) rndBinSeqs.{u} dec
  /-- The empty sequence is the first one. -/
  dec_empty : apply dec ∅ = ∅
  /-- All finite binary sequences are enumerated. -/
  dec_surj : ∀ s ∈ rndBinSeqs.{u}, ∃ ξ ∈ aleph1In M.carrier, apply dec ξ = s
  /-- `F` is a nice name. -/
  mem : F ∈ lmaNicePreorders M.carrier
  /-- The value of the name. -/
  eval : ∀ (α : ZFSet.{u}) (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (K : Set ZFSet.{u}), IsGeneric (lmaIterPoset M.carrier book hB hF α hα) K →
      ∀ ξ η : ZFSet.{u}, ZFSet.pair ξ η ∈ fsEvalRel M.carrier F
        (genericSet (lmaIterPoset M.carrier book hB hF α hα) K) ↔
          ξ ∈ aleph1In M.carrier ∧ η ∈ aleph1In M.carrier ∧ apply dec η ⊆ apply dec ξ
  /-- The name is valid at all stages. -/
  good : ∀ α ∈ lmaLambda M.carrier, LMAStageGood M.carrier α (lmaIterLe M.carrier book α) F

variable (M : CTM.{u}) {book : ZFSet.{u}} (hB : book ∈ M.carrier)
  (hF : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)

/-- There is a name for the Cohen poset. -/
theorem exists_isCohenName : ∃ dec F, IsCohenName M hB hF dec F := by
  obtain ⟨dec, hD, hDf, hD0, hDs⟩ := lma_cohen_decode (M := M.carrier)
  obtain ⟨F, hFN, hFe, hFg⟩ := lma_cohen_nice M hB hF hD hDf hD0
  exact ⟨dec, F, hD, hDf, hD0, hDs, hFN, hFe, hFg⟩

namespace IsCohenName

variable {M hB hF} {dec F : ZFSet.{u}} (hC : IsCohenName M hB hF dec F)

include hC

/-- The values of the conditions at the stages with the name `F` give both digits of a Cohen
real. -/
theorem catching : ∃ W₀ ∈ M.carrier, ∃ W₁ ∈ M.carrier,
    (∀ m η, ZFSet.pair m η ∈ W₀ → ZFSet.pair m η ∉ W₁) ∧
    ∀ S, (∀ ξ ∈ S, ξ ∈ lmaLambda M.carrier ∧ apply book ξ = F) →
      ∀ W, W = W₀ ∨ W = W₁ → Catching M.carrier book S W ∧ Persistent M.carrier book S W := by
  obtain ⟨hD, hDf, hD0, hDs, hFN, hFe, hFg⟩ := hC
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hR : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hDn := isFunction_of_isFunc hDf
  have hDd := dom_eq_of_isFunc hDf
  -- the order of the iterand
  have key {ξ q ζ η : ZFSet.{u}} (hξ : ξ ∈ lmaLambda M.carrier) (hq : q ∈ fsDomain M.carrier ξ)
      (hζ : ζ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier) :
      FSNameMem (fsDomain M.carrier ξ) (lmaIterLe M.carrier book ξ) F q ζ η ↔
        apply dec η ⊆ apply dec ζ := by
    have hσ := ZFSet.mem_insert_of_mem (lmaLambda M.carrier) hξ
    rw [lmaNameMem_iff_forall_generic M hB hF hσ hFN hq hζ hη]
    constructor
    · intro h
      obtain ⟨K, hK, hqK⟩ := exists_generic M (lmaIterPoset M.carrier book hB hF ξ hσ) hq
      exact ((hFe ξ hσ K hK ζ η).mp (h K hK hqK)).2.2
    · exact fun h K hK _ ↦ (hFe ξ hσ K hK ζ η).mpr ⟨hζ, hη, h⟩
  let W (j : ZFSet.{u}) := ZFSet.pairSep (fun m η ↦ ∃ s ∈ rndBinSeqs.{u},
    ZFSet.pair η s ∈ dec ∧ ZFSet.pair m j ∈ s) ZFSet.omega.{u} (aleph1In M.carrier)
  have hWm {j m η : ZFSet.{u}} : ZFSet.pair m η ∈ W j ↔
      m ∈ ZFSet.omega.{u} ∧ η ∈ aleph1In M.carrier ∧ ZFSet.pair m j ∈ apply dec η := by
    constructor
    · intro h
      obtain ⟨m', hm, η', hη, he, s, -, hs, hj⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hm, hη, apply_eq_of_mem hDn hs ▸ hj⟩
    · rintro ⟨hm, hη, hj⟩
      exact ZFSet.mem_pairSep.mpr ⟨m, hm, η, hη, rfl, _, apply_mem_codomain hDf hη,
        pair_apply_mem hDn (hDd.symm ▸ hη), hj⟩
  have hWV (n : ℕ) : W (zfNat n) ∈ M.carrier := by
    have hn : zfNat.{u} n ∈ M.carrier := trans hw (zfNat_mem_omega n)
    exact pairSep_mem (by zfdef) hw h1
  refine ⟨W (zfNat 0), hWV 0, W (zfNat 1), hWV 1, fun m η h h' ↦ ?_,
    fun S hS W' hW' ↦ ?_⟩
  · obtain ⟨-, hη, h⟩ := hWm.mp h
    obtain ⟨n, -, hs⟩ := mem_finSeqs.mp (apply_mem_codomain hDf hη)
    have he := (isFunction_of_isFunc hs).2 _ _ _ h (hWm.mp h').2.2
    exact absurd (zfNat_injective he) (by decide)
  obtain ⟨n, hn, rfl⟩ : ∃ n < 2, W' = W (zfNat n) := by
    rcases hW' with rfl | rfl
    exacts [⟨0, by decide, rfl⟩, ⟨1, by decide, rfl⟩]
  refine ⟨⟨fun ξ hξ η hη ↦ ?_⟩, fun α hα ξ hξ r r' hr m η hη hmη hr' ↦ ?_⟩
  · obtain ⟨hξL, hbξ⟩ := hS ξ hξ
    have hsB := apply_mem_codomain hDf hη
    obtain ⟨k, hk, hs⟩ := mem_finSeqs.mp hsB
    refine ⟨k, hk, fun m hm hkm ↦ ?_⟩
    obtain ⟨s', hs', hss, hms⟩ := exists_prolong hsB hm (fun i hi ↦
      (isOrdinal_omega.mem hm).isTransitive _ hkm (dom_eq_of_isFunc hs ▸ hi))
      (zfNat_mem_iff.mpr hn)
    obtain ⟨ζ, hζ, rfl⟩ := hDs s' hs'
    refine ⟨ζ, hζ, hWm.mpr ⟨hm, hζ, hms⟩, fun q hq ↦ ?_⟩
    rw [hbξ]
    exact (key hξL hq hζ hη).mpr hss
  · obtain ⟨hξL, hbξ⟩ := hS ξ hξ
    have hrP := hr.right hα
    have hrP' := hr.left hα
    obtain ⟨-, -, hd, hc⟩ := (mem_lmaIterLe_iff hα.sub hα.mem).mp hr
    have hrf := ((mem_fsDomain hα.mem).mp hrP).2.2.1
    obtain ⟨-, hrs', hrf', -⟩ := (mem_fsDomain hα.mem).mp hrP'
    have hξd := mem_dom.mpr ⟨_, hr'⟩
    have hv := pair_apply_mem hrf' (hd hξd)
    obtain ⟨hξα, hη'⟩ := ZFSet.pair_mem_prod.mp (hrs' hv)
    have h := hc ξ hξd (hbξ ▸ hFg ξ hξL)
    rw [hbξ, apply_eq_of_mem hrf hr'] at h
    have hle := (key hξL (restrict_dom hα (hα.down hξα) (hα.subset_of_mem hξα) hrP') hη' hη).mp h
    obtain ⟨hm, -, hj⟩ := hWm.mp hmη
    exact ⟨_, hη', hWm.mpr ⟨hm, hη', hle hj⟩, hv⟩

/-- **All but `ℵ₁` of the `ℵ₂` Cohen reals split a given infinite set**, if the name for the Cohen
poset is used at arbitrarily late stages. -/
theorem manySplitIn (hH : ∀ α₀ ∈ lmaLambda M.carrier,
      ∃ α ∈ lmaLambda M.carrier, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (lmaIterPoset M.carrier book hB hF (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ManySplitIn (M.extend (lmaIterPoset M.carrier book hB hF (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier := by
  have hLs : IsStage M.carrier (lmaLambda M.carrier) := ZFSet.mem_insert _ _
  let P := lmaIterPoset M.carrier book hB hF (lmaLambda M.carrier) hLs
  let N := (M.extend P hG).carrier
  have hsub : M.carrier ⊆ N := fun _ hx ↦ subset_genericExtension P hG.one_mem hx
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hLV : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  obtain ⟨W₀, hW₀, W₁, hW₁, hdis, hcoh⟩ := hC.catching
  have hFV : F ∈ M.carrier := trans lmaNicePreorders_mem hC.mem
  have hbf := isFunction_of_isFunc hF
  have hbd := dom_eq_of_isFunc hF
  let S := ZFSet.sep (fun ξ ↦ ZFSet.pair ξ F ∈ book) (lmaLambda M.carrier)
  have hS : S ∈ M.carrier := sep_mem_of_definable (by zfdef) hLV
  have hSp : ∀ ξ ∈ S, ξ ∈ lmaLambda M.carrier ∧ apply book ξ = F := fun ξ hξ ↦
    ⟨(ZFSet.mem_sep.mp hξ).1, apply_eq_of_mem hbf (ZFSet.mem_sep.mp hξ).2⟩
  have hLS : HasInjectionIn M.carrier (lmaLambda M.carrier) S :=
    lma_unbounded_inj_lambda hS ZFSet.sep_subset fun α₀ hα₀ ↦ by
      obtain ⟨α, hα, h, he⟩ := hH α₀ hα₀
      exact ⟨α, ZFSet.mem_sep.mpr ⟨hα, he ▸ pair_apply_mem hbf (hbd.symm ▸ hα)⟩, h⟩
  have h2L : HasInjectionIn M.carrier (aleph2In M.carrier) (lmaLambda M.carrier) :=
    hasInjectionIn_of_subset aleph2In_mem fun _ h ↦ isOrdinal_lmaLambda.isTransitive _
      alephOmegaIn_mem_lmaLambda (alephNatIn_subset_alephOmegaIn 2 h)
  obtain ⟨S', hS', hS'S, hS'n, hS'2⟩ := exists_subset_aleph2
    (hasInjectionIn_trans aleph2In_mem hLV hS h2L hLS)
  have nar {W : ZFSet.{u}} (hWV : W ∈ M.carrier) (h : W = W₀ ∨ W = W₁) :
      Narrow M.carrier book S W (lmaLambda M.carrier) :=
    narrow hB hF hWV (hcoh S hSp W h).1 (fun α hα ↦ thin M hB hF hα (hcoh S hSp W h).2) _ hLs
  -- the Cohen reals in the extension
  have hGS := genericSet_mem_genericExtension P hG.toIsFilter
  let A := ZFSet.pairSep (fun ξ m ↦ ∃ p ∈ genericSet P G, ∃ η ∈ aleph1In M.carrier,
    ZFSet.pair m η ∈ W₁ ∧ ZFSet.pair ξ η ∈ p) S' ZFSet.omega.{u}
  have hA : A ∈ N := by
    have hGS' : genericSet P G ∈ N := hGS
    have h1' : aleph1In M.carrier ∈ N := hsub h1
    have hW' : W₁ ∈ N := hsub hW₁
    exact pairSep_mem (by zfdef) (hsub hS') (hsub hw)
  have hAm {ξ m : ZFSet.{u}} (hξ : ξ ∈ S') (hm : m ∈ ZFSet.omega.{u}) : ZFSet.pair ξ m ∈ A ↔
      ∃ p ∈ G, ∃ η ∈ aleph1In M.carrier, ZFSet.pair m η ∈ W₁ ∧ ZFSet.pair ξ η ∈ p := by
    constructor
    · intro h
      obtain ⟨ξ', -, m', -, he, p, hp, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨p, (mem_genericSet hG.subset).mp hp, h⟩
    · rintro ⟨p, hp, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨ξ, hξ, m, hm, rfl, p, (mem_genericSet hG.subset).mpr hp, h⟩
  have h2 : aleph2In N = aleph2In M.carrier :=
    ccc_aleph2In_eq M P (lmaIter_hasCCC M hB hF _ hLs) hG
  have h1' : aleph1In N = aleph1In M.carrier :=
    ccc_aleph1In_eq M P (lmaIter_hasCCC M hB hF _ hLs) hG
  have up {a b : ZFSet.{u}} (h : HasInjectionIn M.carrier a b) : HasInjectionIn N a b :=
    let ⟨f, hf, h⟩ := h; ⟨f, hsub hf, h⟩
  have hs' {T : ZFSet.{u}} (h : IsSmall M.carrier T) : IsSmall N T := by
    change HasInjectionIn N T (aleph1In N)
    rw [h1']
    exact up h
  refine ⟨S', hsub hS', A, hA, fun hs ↦ ?_, h2 ▸ up hS'2, ?_⟩
  · refine not_hasInjectionIn_aleph2In_aleph1In (M := N) (hasInjectionIn_trans aleph2In_mem
      (hsub hS') aleph1In_mem ?_ hs)
    rw [h2]
    exact up (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hS' h1 hS'n)
  · rintro x ⟨τ, hτ, hτn, rfl⟩ hx
    obtain ⟨B, hB', -, hBv⟩ := ccc_nice_antichain_map M P hw hτ hτn
    obtain ⟨hBV, hBf⟩ := (mem_funsIn hw (antichainsIn_mem P)).mp hB'
    have hBn := isFunction_of_isFunc hBf
    have hBd := dom_eq_of_isFunc hBf
    have hP : fsDomain M.carrier (lmaLambda M.carrier) ∈ M.carrier := P.P_mem
    have hleV : lmaIterLe M.carrier book (lmaLambda M.carrier) ∈ M.carrier := P.le_mem
    have hrB := ran_mem hBV
    let X := ZFSet.pairSep (fun m t ↦ ∃ C ∈ ran B, ZFSet.pair m C ∈ B ∧ t ∈ C) ZFSet.omega.{u}
      (fsDomain M.carrier (lmaLambda M.carrier))
    have hX : X ∈ M.carrier := pairSep_mem (by zfdef) hw hP
    have hXv {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega.{u}) :
        m ∈ val G τ ↔ ∃ t ∈ G, ZFSet.pair m t ∈ X := by
      rw [hBv m hm G hG]
      have hp := pair_apply_mem hBn (hBd.symm ▸ hm)
      constructor
      · rintro ⟨t, ht, htG⟩
        exact ⟨t, htG, ZFSet.mem_pairSep.mpr ⟨m, hm, t, hG.subset htG, rfl, _,
          mem_ran.mpr ⟨m, hp⟩, hp, ht⟩⟩
      · rintro ⟨t, htG, h⟩
        obtain ⟨m', -, t', -, he, C, -, hC, ht⟩ := ZFSet.mem_pairSep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨t, apply_eq_of_mem hBn hC ▸ ht, htG⟩
    let Y (k : ZFSet.{u}) := ZFSet.pairSep (fun m t ↦ k ∈ m ∧ ZFSet.pair m t ∈ X) ZFSet.omega.{u}
      (fsDomain M.carrier (lmaLambda M.carrier))
    have hY {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) : Y k ∈ M.carrier := by
      have hkV := trans hw hk
      exact pairSep_mem (by zfdef) hw hP
    have good {W ξ k : ZFSet.{u}} (hWV : W ∈ M.carrier) (hξ : ξ ∈ S') (hk : k ∈ ZFSet.omega.{u})
        (ha : ∀ m ∈ ZFSet.omega.{u}, k ∈ m → m ∈ val G τ → ∀ q ∈ G, ∀ η ∈ aleph1In M.carrier,
          ZFSet.pair m η ∈ W → ZFSet.pair ξ η ∉ q) :
        ∃ p ∈ fsDomain M.carrier (lmaLambda M.carrier), Good (aleph1In M.carrier)
          (fsDomain M.carrier (lmaLambda M.carrier))
          (lmaIterLe M.carrier book (lmaLambda M.carrier)) (Y k) W p ξ := by
      refine exists_good M hB hF hLs hG (hY hk) hWV (trans hS' hξ) (fun k' hk' ↦ ?_)
        fun m hm p hp hmp ↦ ?_
      · obtain ⟨l, hl, hkl, hkl'⟩ : ∃ l ∈ ZFSet.omega.{u}, k ⊆ l ∧ k' ⊆ l := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hk)
            (isOrdinal_omega.mem hk') with h | rfl | h
          · exact ⟨k', hk', (isOrdinal_omega.mem hk').isTransitive _ h, fun _ h ↦ h⟩
          · exact ⟨k, hk, fun _ h ↦ h, fun _ h ↦ h⟩
          · exact ⟨k, hk, fun _ h ↦ h, (isOrdinal_omega.mem hk).isTransitive _ h⟩
        obtain ⟨m, hm, hlm, hmx⟩ := hx (insert l l) (ZFSet.omega_succ hl)
        have hmo := isOrdinal_omega.mem hm
        have hlm' : l ∈ m := hmo.isTransitive _ hlm (ZFSet.mem_insert _ _)
        have up {i : ZFSet.{u}} (hi : i ∈ ZFSet.omega.{u}) (hil : i ⊆ l) : i ∈ m := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hi) hmo with h | rfl | h
          · exact h
          · exact (ZFSet.mem_irrefl l (hil hlm')).elim
          · exact (ZFSet.mem_irrefl m (hmo.isTransitive _ hlm' (hil h))).elim
        obtain ⟨t, ht, hmt⟩ := (hXv hm).mp hmx
        exact ⟨m, hm, up hk' hkl', t, ht,
          ZFSet.mem_pairSep.mpr ⟨m, hm, t, hG.subset ht, rfl, up hk hkl, hmt⟩⟩
      · obtain ⟨m', -, t', -, he, hkm, hmt⟩ := ZFSet.mem_pairSep.mp hmp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ha m hm hkm ((hXv hm).mpr ⟨p, hp, hmt⟩)
    -- the stages with a good condition for some tail
    have hgood := definable3_good (V := M.carrier) h1 hP hleV hW₀
    have hgood' := definable3_good (V := M.carrier) h1 hP hleV hW₁
    have hprod := prod_mem hw hP
    have hpow := powersetIn_mem hprod
    let T := ZFSet.sep (fun ξ ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ Z ∈ powersetIn M.carrier
        (ZFSet.prod ZFSet.omega (fsDomain M.carrier (lmaLambda M.carrier))),
      (∀ m ∈ ZFSet.omega.{u}, ∀ t ∈ fsDomain M.carrier (lmaLambda M.carrier),
        ZFSet.pair m t ∈ Z ↔ k ∈ m ∧ ZFSet.pair m t ∈ X) ∧
      ∃ p ∈ fsDomain M.carrier (lmaLambda M.carrier),
        Good (aleph1In M.carrier) (fsDomain M.carrier (lmaLambda M.carrier))
          (lmaIterLe M.carrier book (lmaLambda M.carrier)) Z W₀ p ξ ∨
        Good (aleph1In M.carrier) (fsDomain M.carrier (lmaLambda M.carrier))
          (lmaIterLe M.carrier book (lmaLambda M.carrier)) Z W₁ p ξ) S'
    have hT : T ∈ M.carrier := sep_mem_of_definable (by zfdef [hgood, hgood']) hS'
    have hYs (k : ZFSet.{u}) : Y k ⊆ ZFSet.prod ZFSet.omega
        (fsDomain M.carrier (lmaLambda M.carrier)) := fun z hz ↦ by
      obtain ⟨m, hm, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hm, ht⟩
    have hYm {k m t : ZFSet.{u}} (hm : m ∈ ZFSet.omega.{u})
        (ht : t ∈ fsDomain M.carrier (lmaLambda M.carrier)) :
        ZFSet.pair m t ∈ Y k ↔ k ∈ m ∧ ZFSet.pair m t ∈ X := by
      refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_pairSep.mpr ⟨m, hm, t, ht, rfl, h⟩⟩
      obtain ⟨m', -, t', -, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    have hTS : T ⊆ S' := ZFSet.sep_subset
    have hTs : IsSmall M.carrier T := by
      refine isSmall_tails M (nar hW₀ (.inl rfl)) hW₀ (nar hW₁ (.inr rfl)) hW₁ hX hT
        (fun _ h ↦ hS'S (hTS h)) (fun _ h ↦ (hSp _ (hS'S (hTS h))).1) (fun ξ hξ ↦ ?_) hleV
      obtain ⟨-, k, hk, Z, hZ, he, p, hp, hg⟩ := ZFSet.mem_sep.mp hξ
      have hZs := ((mem_powersetIn hprod).mp hZ).2
      obtain rfl : Z = Y k := by
        ext z
        constructor
        · intro hz
          obtain ⟨m, hm, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hZs hz)
          exact (hYm hm ht).mpr ((he m hm t ht).mp hz)
        · intro hz
          obtain ⟨m, hm, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hYs k hz)
          exact (he m hm t ht).mpr ((hYm hm ht).mp hz)
      exact ⟨k, hk, p, hp, hg⟩
    refine ⟨T, hsub hT, hs' hTs, fun ξ hξ hξT ↦ by_contra fun hno ↦ hξT ?_⟩
    suffices hk : ∃ k ∈ ZFSet.omega.{u}, ∃ p ∈ fsDomain M.carrier (lmaLambda M.carrier),
        Good (aleph1In M.carrier) (fsDomain M.carrier (lmaLambda M.carrier))
          (lmaIterLe M.carrier book (lmaLambda M.carrier)) (Y k) W₀ p ξ ∨
        Good (aleph1In M.carrier) (fsDomain M.carrier (lmaLambda M.carrier))
          (lmaIterLe M.carrier book (lmaLambda M.carrier)) (Y k) W₁ p ξ by
      obtain ⟨k, hk, h⟩ := hk
      exact ZFSet.mem_sep.mpr ⟨hξ, k, hk, Y k, (mem_powersetIn hprod).mpr ⟨hY hk, hYs k⟩,
        fun m hm t ht ↦ hYm hm ht, h⟩
    by_cases hin : Hechler.Often fun j ↦ ZFSet.pair ξ j ∈ A ∧ j ∈ val G τ
    · -- almost all of the set is contained in the Cohen real
      have hout : ¬ Hechler.Often fun j ↦ ZFSet.pair ξ j ∉ A ∧ j ∈ val G τ :=
        fun h ↦ hno ⟨hin, h⟩
      unfold Hechler.Often at hout
      push Not at hout
      obtain ⟨k, hk, hout⟩ := hout
      suffices h : _ from (good hW₀ hξ hk h).elim fun p h ↦ ⟨k, hk, p, h.1, .inl h.2⟩
      intro m hm hkm hmx q hq η hη hmη hξq
      have hmA : ZFSet.pair ξ m ∈ A := by_contra fun h ↦ hout m hm hkm h hmx
      obtain ⟨p, hp, η', hη', hmη', hξp⟩ := (hAm hξ hm).mp hmA
      obtain ⟨r, hr, hrq, hrp⟩ := hG.directed hq hp
      obtain ⟨ζ, -, hmζ, hζ⟩ :=
        (hcoh S hSp W₀ (.inl rfl)).2 _ hLs ξ (hS'S hξ) q r hrq m η hη hmη hξq
      obtain ⟨ζ', -, hmζ', hζ'⟩ :=
        (hcoh S hSp W₁ (.inr rfl)).2 _ hLs ξ (hS'S hξ) p r hrp m η' hη' hmη' hξp
      have hrf := ((mem_fsDomain hLV).mp (hG.subset hr)).2.2.1
      exact hdis m ζ hmζ (hrf.2 _ _ _ hζ hζ' ▸ hmζ')
    · unfold Hechler.Often at hin
      push Not at hin
      obtain ⟨k, hk, hin⟩ := hin
      obtain ⟨p, hp, hg⟩ := good hW₁ hξ hk fun m hm hkm hmx q hq η hη hmη hξq ↦
        hin m hm hkm ((hAm hξ hm).mpr ⟨q, hq, η, hη, hmη, hξq⟩) hmx
      exact ⟨k, hk, p, hp, .inr hg⟩

/-- **There are at least `ℵ_{ω+1}` reals**, if the name for the Cohen poset is used at arbitrarily
late stages. -/
theorem lambda_reals (hH : ∀ α₀ ∈ lmaLambda M.carrier,
      ∃ α ∈ lmaLambda M.carrier, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hB hF (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let MG := (M.extend
      (lmaIterPoset M.carrier book hB hF (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier
    HasInjectionIn MG (lmaLambda M.carrier) (TransitiveModel.powersetIn MG ZFSet.omega.{u}) := by
  let hLIns : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let PL := lmaIterPoset M.carrier book hB hF (lmaLambda M.carrier) hLIns
  let MG := (M.extend PL hG).carrier
  dsimp only
  have hSubMG : M.carrier ⊆ MG := fun _ hx => subset_genericExtension PL hG.toIsFilter.one_mem hx
  have hWM : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem (M := M.carrier)
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hBM : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem (M := M.carrier)
  have hLM : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  have h1M : zfNat.{u} 1 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 1)
  obtain ⟨hDecM, hDecFunc, hDec0, hDecSurj, hFcN, hFcEval, hFcGood⟩ := hC
  have hFcM : F ∈ M.carrier := TransitiveModel.trans (M := M.carrier) lmaNicePreorders_mem hFcN
  let S := ZFSet.sep (fun α => ZFSet.pair α F ∈ book) (lmaLambda M.carrier)
  have hSM : S ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M.carrier) [F, book]
      (by simp [hFcM, hB])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hLM
  have hSInj : HasInjectionIn M.carrier (lmaLambda M.carrier) S :=
    lma_unbounded_inj_lambda (M := M.carrier) hSM ZFSet.sep_subset fun α₀ hα₀ => by
      obtain ⟨α, hαL, hα₀α, hApp⟩ := hH α₀ hα₀
      exact ⟨α, ZFSet.mem_sep.mpr ⟨hαL, hApp ▸ pair_apply_mem (isFunction_of_isFunc hF)
        ((dom_eq_of_isFunc hF).symm ▸ hαL)⟩, hα₀α⟩
  let GSet := genericSet PL G
  have hGSetMG : GSet ∈ MG := genericSet_mem_genericExtension PL hG.toIsFilter
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem (M := MG)
  have hPowWMG : TransitiveModel.powersetIn MG ZFSet.omega.{u} ∈ MG :=
    TransitiveModel.powersetIn_mem (M := MG) hWMG
  let realOf (G' α : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun n =>
    ∃ p ∈ G', ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair α ξ ∈ p ∧
      ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair ξ s ∈ dec ∧ ZFSet.pair n (zfNat.{u} 1) ∈ s) ZFSet.omega.{u}
  have hRealMem : ∀ (N : Set ZFSet.{u}) [TransitiveModel N], M.carrier ⊆ N →
      ∀ G' ∈ N, ∀ α ∈ N, realOf G' α ∈ N := by
    intro N _ hSubN G' hG'N α hαN
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ ξ ∈ ρ 2, ZFSet.pair (ρ 3) ξ ∈ p ∧
          ∃ s ∈ ρ 4, ZFSet.pair ξ s ∈ ρ 5 ∧ ZFSet.pair (ρ 0) (ρ 6) ∈ s) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 5 0 1).and
        (PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 8).and (PureDelta0.pair_mem 3 9 0)))))
    have hD1 := hRaw.toDefinable1 (M := N)
      [G', aleph1In M.carrier, α, rndBinSeqs.{u}, dec, zfNat.{u} 1]
      (by simp [hG'N, hSubN hω1M, hαN, hSubN hBM, hSubN hDecM, hSubN h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (hSubN hWM)
  let R := ZFSet.sep (fun pr =>
    ∃ α ∈ S, ∃ r ∈ TransitiveModel.powersetIn MG ZFSet.omega.{u}, pr = ZFSet.pair α r ∧
      ∀ n ∈ ZFSet.omega.{u}, (n ∈ r ↔
        ∃ p ∈ GSet, ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair α ξ ∈ p ∧
          ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair ξ s ∈ dec ∧ ZFSet.pair n (zfNat.{u} 1) ∈ s))
    (ZFSet.prod S (TransitiveModel.powersetIn MG ZFSet.omega.{u}))
  have hRMG : R ∈ MG := by
    have : TransitiveModel MG := (M.extend PL hG).model
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ r ∈ ρ 2, ρ 0 = ZFSet.pair α r ∧
          ∀ n ∈ ρ 3, (n ∈ r ↔
            ∃ p ∈ ρ 4, ∃ ξ ∈ ρ 5, ZFSet.pair α ξ ∈ p ∧
              ∃ s ∈ ρ 6, ZFSet.pair ξ s ∈ ρ 7 ∧ ZFSet.pair n (ρ 8) ∈ s)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff
          (PureDelta0.bex 7 (PureDelta0.bex 9 ((PureDelta0.pair_mem 4 0 1).and
            (PureDelta0.bex 11 ((PureDelta0.pair_mem 1 0 13).and
              (PureDelta0.pair_mem 3 14 0))))))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [S, TransitiveModel.powersetIn MG ZFSet.omega.{u}, ZFSet.omega.{u}, GSet,
        aleph1In M.carrier, rndBinSeqs.{u}, dec, zfNat.{u} 1]
      (by simp [hSubMG hSM, hPowWMG, hWMG, hGSetMG, hSubMG hω1M, hSubMG hBM, hSubMG hDecM,
        hSubMG h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem (hSubMG hSM) hPowWMG)
  have hRChar : ∀ α ∈ S, ∀ r, ZFSet.pair α r ∈ R ↔ r = realOf GSet α := by
    intro α hαS r
    have hαMG : α ∈ MG := hSubMG (TransitiveModel.trans (M := M.carrier) hSM hαS)
    have hrPow : realOf GSet α ∈ TransitiveModel.powersetIn MG ZFSet.omega.{u} :=
      (TransitiveModel.mem_powersetIn (M := MG) hWMG).mpr
        ⟨hRealMem MG hSubMG GSet hGSetMG α hαMG, ZFSet.sep_subset⟩
    constructor
    · intro hMem
      obtain ⟨_, α', _, r', hr'Pow, hpr, hIff⟩ := ZFSet.mem_sep.mp hMem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
      have hrSub := ((TransitiveModel.mem_powersetIn (M := MG) hWMG).mp hr'Pow).2
      ext n; rw [ZFSet.mem_sep]
      exact ⟨fun hn => ⟨hrSub hn, (hIff n (hrSub hn)).mp hn⟩, fun ⟨hnW, h⟩ => (hIff n hnW).mpr h⟩
    · rintro rfl
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαS, hrPow⟩, α, hαS, realOf GSet α,
        hrPow, rfl, fun n hnW => ?_⟩
      simp only [realOf, ZFSet.mem_sep, hnW, true_and]
  have hSInjPow : HasInjectionIn MG S (TransitiveModel.powersetIn MG ZFSet.omega.{u}) := by
    refine ⟨R, hRMG, ⟨ZFSet.sep_subset, fun α hαS => ⟨realOf GSet α, (hRChar α hαS _).mpr rfl,
      fun r hr => (hRChar α hαS r).mp hr⟩⟩, fun α hαS β hβS r _ hαr hβr => ?_⟩
    have hEqR : realOf GSet α = realOf GSet β :=
      ((hRChar α hαS r).mp hαr).symm.trans ((hRChar β hβS r).mp hβr)
    have hαL := (ZFSet.mem_sep.mp hαS).1
    have hβL := (ZFSet.mem_sep.mp hβS).1
    have hαOrd := isOrdinal_lmaLambda.mem hαL
    have hβOrd := isOrdinal_lmaLambda.mem hβL
    rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd hβOrd with hlt | heq | hgt
    · have hBookβ := apply_eq_of_mem (isFunction_of_isFunc hF) (ZFSet.mem_sep.mp hβS).2
      exact (lma_cohen_stage_sep M hB hF hDecM hDecFunc hDecSurj hFcEval hFcGood hG
        hαL hβL hBookβ hlt hEqR).elim
    · exact heq
    · have hBookα := apply_eq_of_mem (isFunction_of_isFunc hF) (ZFSet.mem_sep.mp hαS).2
      exact (lma_cohen_stage_sep M hB hF hDecM hDecFunc hDecSurj hFcEval hFcGood hG
        hβL hαL hBookα hgt hEqR.symm).elim
  obtain ⟨fS, hfSM, hfSInj⟩ := hSInj
  exact hasInjectionIn_trans (M := MG) (hSubMG hLM) (hSubMG hSM) hPowWMG
    ⟨fS, hSubMG hfSM, hfSInj⟩ hSInjPow

end IsCohenName

namespace LargeMASplitting

section Iteration

variable (hH : ∀ F ∈ lmaNicePreorders M.carrier, ∀ α₀ ∈ lmaLambda M.carrier,
    ∃ α ∈ lmaLambda M.carrier, α₀ ∈ α ∧ apply book α = F)
  {G : Set ZFSet.{u}} (hG : IsGeneric (lmaIterPoset M.carrier book hB hF (lmaLambda M.carrier)
    (ZFSet.mem_insert _ _)) G)

include hH

/-- **All but `ℵ₁` of the `ℵ₂` Cohen reals split a given infinite set in the large-continuum
iteration.** -/
theorem manySplitIn : ManySplitIn (M.extend (lmaIterPoset M.carrier book hB hF
    (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) hG).carrier := by
  obtain ⟨dec, F, hC⟩ := exists_isCohenName M hB hF
  exact hC.manySplitIn (hH F hC.mem) hG

/-- **The large-continuum iteration has a splitting family of size `ℵ₂`.** -/
theorem splittingNumberLeAleph2In : SplittingNumberLeAleph2In (M.extend (lmaIterPoset M.carrier
    book hB hF (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) hG).carrier :=
  (manySplitIn M hB hF hH hG).splittingNumberLeAleph2In

end Iteration

end LargeMASplitting

end TopologyByExample.Forcing

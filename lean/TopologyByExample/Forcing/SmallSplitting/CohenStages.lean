/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.LargeMASplitting.Cohen
public import TopologyByExample.Forcing.SmallSplitting.ManySplit
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Cohen stages in iterations with an arbitrary bookkeeping function

A finite support iteration of length `ℵ_{ω+1}` gives `𝔰 ≤ ℵ₂` if a name `F` for the Cohen poset is
used at arbitrarily late stages, whatever happens at the other stages.

* `IsCohenName.manySplitIn`: all but `ℵ₁` of `ℵ₂` Cohen reals split a given infinite set.
* `LargeMASplitting.manySplitIn` and `LargeMASplitting.splittingNumberLeAleph2In`: the case in which
  every name is used at arbitrarily late stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel LargeMASplitting

variable (M : CTM.{u}) {book : ZFSet.{u}} (hB : book ∈ M.carrier)
  (hF : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)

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
    refine ((lmaFrame M.carrier).nameMem_iff_forall_generic hB hF hσ hFN hq hζ hη).trans ?_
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
    have hζ := omega_subset_aleph1In (M := M.carrier) hζ
    refine ⟨ζ, hζ, hWm.mpr ⟨hm, hζ, hms⟩, fun q hq ↦ ?_⟩
    rw [hbξ]
    exact (key hξL hq hζ hη).mpr hss
  · obtain ⟨hξL, hbξ⟩ := hS ξ hξ
    have hrP := hr.right hα
    have hrP' := hr.left hα
    obtain ⟨-, -, hd, hc⟩ := ((lmaFrame M.carrier).mem_le_iff hα.sub hα.mem).mp hr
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
    narrow hB hWV (hcoh S hSp W h).1 (fun α hα ↦ thin M hB hF hα (hcoh S hSp W h).2) _ hLs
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
  have hs' {T : ZFSet.{u}} (h : SmallIn M.carrier T) : SmallIn N T := by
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
    have hTs : SmallIn M.carrier T := by
      refine smallIn_tails M (nar hW₀ (.inl rfl)) hW₀ (nar hW₁ (.inr rfl)) hW₁ hX hT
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

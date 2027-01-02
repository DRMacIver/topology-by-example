/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.FSRandom.CoverSoundness
public import TopologyByExample.Forcing.Random.CylinderExhaustion

/-!
# Witnesses of finite exhaustion in the random iteration

If a finite union of effective trees covers at least three quarters of a cylinder
in a stage extension, some condition in the generic filter forces the covering.
The converse is `fsRndUnionCovers_sound`. The finite exhaustion theorem for the
trees themselves is `rnd_predense_exhaust_cyl` in `Random.CylinderExhaustion`.

This argument was written by Gemini (Google's AI model) under the direction of
David R. MacIver. Codex (OpenAI's AI model) separated the argument and applied
the common cylinder estimates under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

namespace TopologyByExample.Forcing

open ZFSet

universe u

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Helper: given `3 * |AL| ≤ 4 * |BL|` for `AL = rndLevelSet (cyl s) L` and `BL ⊆ AL`, build a
finite injection `f ∈ fsRndCylInjSet M` witnessing `fsRndIsCylInj s (zfNat L) f` into `BL`. -/
private theorem exists_cyl_inj_in_model {n L : ℕ} {s U : ZFSet.{u}}
    (hs : s ∈ rndLevel (zfNat.{u} n)) (hnL : n ≤ L)
    (hUSub : U ⊆ rndPrefixTree s)
    (hBound : 3 * (rndLevelSet (rndPrefixTree s) L).card ≤ 4 * (rndLevelSet U L).card) :
    ∃ f ∈ fsRndCylInjSet M, fsRndIsCylInj s (zfNat.{u} L) f ∧
      ∀ pr ∈ f, ∃ a ∈ ZFSet.prod (zfNat.{u} 3) rndBinSeqs.{u},
        ∃ j ∈ zfNat.{u} 4, ∃ y ∈ U, pr = ZFSet.pair a (ZFSet.pair j y) := by
  classical
  let AL := rndLevelSet (rndPrefixTree s) L
  let BL := rndLevelSet U L
  let Dom : Finset (Fin 3 × (Fin L → Bool)) := Finset.univ ×ˢ AL
  let Cod : Finset (Fin 4 × (Fin L → Bool)) := Finset.univ ×ˢ BL
  have hCardLe : Dom.card ≤ Cod.card := by
    simp only [Dom, Cod, Finset.card_product, Finset.card_univ, Fintype.card_fin]
    exact hBound
  have hc : Fintype.card Dom ≤ Fintype.card Cod := by
    simpa only [Fintype.card_coe] using hCardLe
  obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le hc
  let embed : (Fin 3 × (Fin L → Bool)) → (Fin 4 × (Fin L → Bool)) := fun p =>
    if h : p ∈ Dom then (e ⟨p, h⟩).val else default
  have hEmbedMem : ∀ p ∈ Dom, embed p ∈ Cod := fun p hp => by
    simp only [embed, hp, ↓reduceDIte]
    exact (e _).property
  have hEmbedInj : ∀ p₁ ∈ Dom, ∀ p₂ ∈ Dom, embed p₁ = embed p₂ → p₁ = p₂ := by
    intro p₁ h1 p₂ h2 hEq
    simp only [embed, h1, h2, ↓reduceDIte] at hEq
    exact congrArg Subtype.val (e.injective (Subtype.ext hEq))
  let pairOf : (Fin 3 × (Fin L → Bool)) → ZFSet.{u} := fun p =>
    ZFSet.pair (ZFSet.pair (zfNat.{u} p.1.val) (rndOfFinBool.{u} p.2))
      (ZFSet.pair (zfNat.{u} (embed p).1.val) (rndOfFinBool.{u} (embed p).2))
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let Cont := ZFSet.prod (ZFSet.prod (zfNat.{u} 3) rndBinSeqs.{u})
    (ZFSet.prod (zfNat.{u} 4) rndBinSeqs.{u})
  have hContM : Cont ∈ M := TransitiveModel.prod_mem
    (TransitiveModel.prod_mem (hTrans hW (zfNat_mem_omega 3)) rndBinSeqs_mem)
    (TransitiveModel.prod_mem (hTrans hW (zfNat_mem_omega 4)) rndBinSeqs_mem)
  have hPairInC : ∀ p ∈ Dom, pairOf p ∈ Cont := fun p _ =>
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_iff.mpr p.1.isLt, rndOfFinBool_mem_binSeqs p.2⟩,
      ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_iff.mpr (embed p).1.isLt, rndOfFinBool_mem_binSeqs (embed p).2⟩⟩
  let f := ZFSet.sep (fun z => ∃ p ∈ Dom, z = pairOf p) Cont
  have mem_f : ∀ p ∈ Dom, pairOf p ∈ f := fun p hp =>
    ZFSet.mem_sep.mpr ⟨hPairInC p hp, p, hp, rfl⟩
  have hfM : f ∈ fsRndCylInjSet M :=
    finset_image_mem_finSubsetsIn hContM Dom pairOf hPairInC (fun z => by
      simp only [f, ZFSet.mem_sep]
      exact ⟨fun ⟨_, p, hp, h⟩ => ⟨p, hp, h.symm⟩,
        fun ⟨p, hp, h⟩ => ⟨h ▸ hPairInC p hp, p, hp, h.symm⟩⟩)
  refine ⟨f, hfM, ?_, ?_⟩
  · refine ⟨fun pr hpr => ?_, fun i hi x hxB hxD hsx => ?_,
      fun a _ b₁ _ b₂ _ h1 h2 => ?_, fun a₁ _ a₂ _ b _ h1 h2 => ?_⟩
    · obtain ⟨_, p, hpD, rfl⟩ := ZFSet.mem_sep.mp hpr
      have hpAL := (Finset.mem_product.mp hpD).2
      have hEmbBL := (Finset.mem_product.mp (hEmbedMem p hpD)).2
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr p.1.isLt, rndOfFinBool_mem_binSeqs p.2⟩,
        _, ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_iff.mpr (embed p).1.isLt, rndOfFinBool_mem_binSeqs (embed p).2⟩, rfl,
        ⟨zfNat p.1.val, zfNat_mem_iff.mpr p.1.isLt, rndOfFinBool p.2, rndOfFinBool_mem_binSeqs p.2,
          rfl, dom_eq_of_isFunc (rndOfFinBool_isFunc p.2),
          cyl_sub_of_mem_ge hs hnL (Finset.mem_filter.mp hpAL).2⟩,
        ⟨zfNat (embed p).1.val, zfNat_mem_iff.mpr (embed p).1.isLt, rndOfFinBool (embed p).2,
          rndOfFinBool_mem_binSeqs (embed p).2, rfl,
          dom_eq_of_isFunc (rndOfFinBool_isFunc (embed p).2),
          cyl_sub_of_mem_ge hs hnL (hUSub (Finset.mem_filter.mp hEmbBL).2)⟩⟩
    · obtain ⟨in_, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 3) hi)
      have hin : in_ < 3 := zfNat_mem_iff.mp hi
      obtain ⟨_, _, hxF⟩ := mem_finSeqs.mp hxB
      rw [← dom_eq_of_isFunc hxF, hxD] at hxF
      obtain ⟨v, rfl⟩ := exists_rndOfFinBool hxF
      have hvAL : v ∈ AL := Finset.mem_filter.mpr
        ⟨Finset.mem_univ v, ZFSet.mem_sep.mpr ⟨hxB, Or.inr hsx⟩⟩
      have hpD : (⟨in_, hin⟩, v) ∈ Dom := Finset.mem_product.mpr ⟨Finset.mem_univ _, hvAL⟩
      exact ⟨_, ZFSet.pair_mem_prod.mpr
        ⟨zfNat_mem_iff.mpr (embed (⟨in_, hin⟩, v)).1.isLt,
          rndOfFinBool_mem_binSeqs (embed (⟨in_, hin⟩, v)).2⟩,
        mem_f (⟨in_, hin⟩, v) hpD⟩
    · obtain ⟨_, p₁, _, hE1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, p₂, _, hE2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨hA1, hB1⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨hA2, hB2⟩ := ZFSet.pair_inj.mp hE2
      obtain ⟨hI, hV⟩ := ZFSet.pair_inj.mp (hA1.symm.trans hA2)
      have hpEq : p₁ = p₂ := Prod.ext (Fin.ext (zfNat_injective hI)) (rndOfFinBool_injective hV)
      rw [hB1, hB2, hpEq]
    · obtain ⟨_, p₁, hp₁, hE1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, p₂, hp₂, hE2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨hA1, hB1⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨hA2, hB2⟩ := ZFSet.pair_inj.mp hE2
      obtain ⟨hJ, hW'⟩ := ZFSet.pair_inj.mp (hB1.symm.trans hB2)
      have hEmbEq : embed p₁ = embed p₂ :=
        Prod.ext (Fin.ext (zfNat_injective hJ)) (rndOfFinBool_injective hW')
      have hpEq := hEmbedInj p₁ hp₁ p₂ hp₂ hEmbEq
      rw [hA1, hA2, hpEq]
  · intro pr hpr
    obtain ⟨_, p, hpD, rfl⟩ := ZFSet.mem_sep.mp hpr
    have hEmbBL := (Finset.mem_product.mp (hEmbedMem p hpD)).2
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr p.1.isLt, rndOfFinBool_mem_binSeqs p.2⟩,
      zfNat (embed p).1.val, zfNat_mem_iff.mpr (embed p).1.isLt,
      rndOfFinBool (embed p).2, (Finset.mem_filter.mp hEmbBL).2, rfl⟩

/-- Helper for `exists_cond_fsRndUnionCovers`: at each level `L ≥ n`, some `u ∈ K` witnesses
a finite cylinder injection `f ∈ fsRndCylInjSet M` into `⋃_{ξ ∈ S} effTree ξ`. -/
private theorem exists_cond_fsRndUnionCovers_at_level (M : CTM.{u})
    {book eBook β s S : ZFSet.{u}} {n L : ℕ}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      apply eBook α ∈
        TransitiveModel.funsIn M.carrier (aleph1In M.carrier) (fsRndTreeNames M.carrier α))
    (hβ2 : β ∈ aleph2In M.carrier) (hs : s ∈ rndLevel (zfNat.{u} n)) (hnL : n ≤ L)
    (hSSub : S ⊆ aleph1In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)) K)
    (hGe : let hβIns : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
        ZFSet.mem_insert_of_mem _ hβ2
      let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β hβIns
      let GSet := genericSet Pβ K
      (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n) ≤
        rndMeas (rndPrefixTree s ∩
          ZFSet.sep (fun t => ∃ ξ ∈ S, t ∈ fsRndEffTree (apply eBook β) GSet ξ) rndBinSeqs.{u})) :
    ∃ u ∈ K, ∃ f ∈ fsRndCylInjSet M.carrier,
      fsRndIsCylInj s (zfNat.{u} L) f ∧
      fsRndCylInjInUnion M.carrier β
        (fsIterLe M.carrier book (aleph2In M.carrier)) eBook S u f := by
  classical
  let hβIns : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hβ2
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β hβIns
  let GSet := genericSet Pβ K
  let U := rndPrefixTree s ∩
    ZFSet.sep (fun t => ∃ ξ ∈ S, t ∈ fsRndEffTree (apply eBook β) GSet ξ) rndBinSeqs.{u}
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hβM : β ∈ M.carrier := hTrans aleph2In_mem hβ2
  have hβSub : β ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hβ2
  have hGe' : (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n) ≤ rndMeas U := hGe
  have hALCard : ((rndLevelSet (rndPrefixTree s) L).card : ℝ) / (2 : ℝ) ^ L = 1 / (2 : ℝ) ^ n :=
    rndDensity_rndPrefixTree hs hnL
  have hBLGe : (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n) ≤ ((rndLevelSet U L).card : ℝ) / (2 : ℝ) ^ L := by
    have hD := rndMeas_le_density U L
    exact hGe'.trans hD
  have hBoundR : (3 : ℝ) * ((rndLevelSet (rndPrefixTree s) L).card : ℝ) ≤
      (4 : ℝ) * ((rndLevelSet U L).card : ℝ) := by
    have hPowL : (0 : ℝ) < (2 : ℝ) ^ L := by positivity
    have h1 : (3 : ℝ) * (((rndLevelSet (rndPrefixTree s) L).card : ℝ) / (2 : ℝ) ^ L) ≤
        (4 : ℝ) * (((rndLevelSet U L).card : ℝ) / (2 : ℝ) ^ L) := by linarith
    rw [← mul_div_assoc, ← mul_div_assoc, div_le_div_iff_of_pos_right hPowL] at h1
    exact h1
  have hBound : 3 * (rndLevelSet (rndPrefixTree s) L).card ≤ 4 * (rndLevelSet U L).card := by
    exact_mod_cast hBoundR
  obtain ⟨f, hfM, hCyl, hfRange⟩ :=
    exists_cyl_inj_in_model (M := M.carrier) hs hnL (fun _ ht => (ZFSet.mem_inter.mp ht).1) hBound
  have heβ := (TransitiveModel.mem_funsIn aleph1In_mem (fsRndTreeNames_mem hβM)).mp
    (heBookSpec β hβ2)
  -- Refine inside K one string at a time, keeping all the previous witnesses.
  have hFold (T : Finset (Fin L → Bool)) (hSub : T ⊆ rndLevelSet U L) :
      ∃ u ∈ K, ∀ v ∈ T, ∃ ξ ∈ S,
        fsRndEffMem M.carrier β Pβ.le (apply eBook β) u ξ (rndOfFinBool.{u} v) := by
    induction T using Finset.induction_on with
    | empty => exact ⟨Pβ.one, hK.one_mem, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
    | @insert v T _ ih =>
      obtain ⟨p, hpK, hp⟩ := ih (fun x hx ↦ hSub (Finset.mem_insert_of_mem hx))
      have hvU := (Finset.mem_filter.mp (hSub (Finset.mem_insert_self v T))).2
      obtain ⟨_, ξ, hξS, hvEff⟩ := ZFSet.mem_sep.mp (ZFSet.mem_inter.mp hvU).2
      obtain ⟨u, huK, hup, hu⟩ := exists_cond_forcing_effMem M hBookM hBookFunc hβ2
        heβ.2 (hSSub hξS) hK hpK hvEff
      refine ⟨u, huK, fun x hx ↦ ?_⟩
      rcases Finset.mem_insert.mp hx with rfl | hxT
      · exact ⟨ξ, hξS, hu⟩
      · obtain ⟨ζ, hζS, hEff⟩ := hp x hxT
        exact ⟨ζ, hζS, fun q hq hqu ↦ hEff q hq (Pβ.le_trans hqu hup)⟩
  obtain ⟨u, huK, huAll⟩ := hFold (rndLevelSet U L) (fun _ h ↦ h)
  exact ⟨u, huK, f, hfM, hCyl, fun pr hpr => by
    obtain ⟨a, ha, j, hj, y, hyU, hEq⟩ := hfRange pr hpr
    obtain ⟨_, _, _, _, hEq1, _, _, _, y', hy'B, hEq2, hy'D, _⟩ := hCyl.1 pr hpr
    obtain ⟨_, hP⟩ := ZFSet.pair_inj.mp (hEq.symm.trans hEq1)
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hP.trans hEq2)
    obtain ⟨_, _, hyF⟩ := mem_finSeqs.mp hy'B
    rw [← dom_eq_of_isFunc hyF, hy'D] at hyF
    obtain ⟨v, rfl⟩ := exists_rndOfFinBool hyF
    obtain ⟨ξ, hξS, hEff⟩ := huAll v (Finset.mem_filter.mpr ⟨Finset.mem_univ v, hyU⟩)
    exact ⟨a, ha, j, hj, rndOfFinBool v, hy'B, hEq, ξ, hξS,
      (fsRndEffMem_le2_iff hβSub hβM (hK.subset huK)).mpr hEff⟩⟩

/-- **Completeness of `fsRndUnionCovers`**: if
`(3 / 4) * (1 / 2^n) ≤ rndMeas (cyl s ∩ ⋃_{ξ ∈ S} effTree ξ)` holds in `M[K]`, then some
`w ∈ K` satisfies `fsRndUnionCovers`. -/
theorem exists_cond_fsRndUnionCovers (M : CTM.{u}) {book eBook β s S : ZFSet.{u}} {n : ℕ}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookM : eBook ∈ M.carrier)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      apply eBook α ∈
        TransitiveModel.funsIn M.carrier (aleph1In M.carrier) (fsRndTreeNames M.carrier α))
    (hβ2 : β ∈ aleph2In M.carrier) (hs : s ∈ rndLevel (zfNat.{u} n))
    (hSM : S ∈ M.carrier) (hSSub : S ⊆ aleph1In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)) K)
    (hGe : let hβIns : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
        ZFSet.mem_insert_of_mem _ hβ2
      let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β hβIns
      let GSet := genericSet Pβ K
      (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n) ≤
        rndMeas (rndPrefixTree s ∩
          ZFSet.sep (fun t => ∃ ξ ∈ S, t ∈ fsRndEffTree (apply eBook β) GSet ξ) rndBinSeqs.{u})) :
    ∃ w ∈ K, fsRndUnionCovers M.carrier β (fsIterLe M.carrier book (aleph2In M.carrier))
      eBook w s S := by
  classical
  let hβIns : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hβ2
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β hβIns
  let le₂ := fsIterLe M.carrier book (aleph2In M.carrier)
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hβM : β ∈ M.carrier := hTrans aleph2In_mem hβ2
  have hβSub : β ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hβ2
  have hsB := mem_rndLevel_mem_binSeqs hs
  have hsM : s ∈ M.carrier := hTrans rndBinSeqs_mem hsB
  have hDomS := mem_rndLevel_dom hs
  have hle₂M : le₂ ∈ M.carrier := (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
    (ZFSet.mem_insert _ _)).le_mem
  have hExAtL : ∀ L : ℕ, n ≤ L → ∃ u ∈ K, ∃ f ∈ fsRndCylInjSet M.carrier,
      fsRndIsCylInj s (zfNat.{u} L) f ∧ fsRndCylInjInUnion M.carrier β le₂ eBook S u f :=
    fun L hnL => exists_cond_fsRndUnionCovers_at_level M hBookM hBookFunc heBookSpec hβ2 hs hnL
      hSSub hK hGe
  let E := ZFSet.sep (fun w =>
      fsRndUnionCovers M.carrier β le₂ eBook w s S ∨
      ∃ L ∈ ZFSet.omega.{u}, dom s ⊆ L ∧
        ∀ u ∈ Pβ.P, ZFSet.pair u w ∈ le₂ →
          ∀ f ∈ fsRndCylInjSet M.carrier, fsRndIsCylInj s L f →
            ¬ fsRndCylInjInUnion M.carrier β le₂ eBook S u f) Pβ.P
  have hEM : E ∈ M.carrier := by
    have hP := Pβ.P_mem
    have hF : fsRndCylInjSet M.carrier ∈ M.carrier := fsRndCylInjSet_mem
    have he := apply_mem heBookM hβM
    have hc := definable_fsRndUnionCovers hβM hle₂M he
    have hu := definable_fsRndCylInjInUnion hβM hle₂M he
    exact TransitiveModel.sep_mem_of_definable
      (by zfdef [hc, hu, definable_fsRndIsCylInj (M := M.carrier)]) hP
  have hEDense : Pβ.IsDense E := fun q hq => by
    by_cases hC : fsRndUnionCovers M.carrier β le₂ eBook q s S
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inl hC⟩, Pβ.le_refl q hq⟩
    · unfold fsRndUnionCovers at hC; dsimp only at hC; push Not at hC
      obtain ⟨L, hLW, hDomL, w, hwP, hwq2, hNoU⟩ := hC
      refine ⟨w, ZFSet.mem_sep.mpr ⟨hwP, Or.inr ⟨L, hLW, hDomL, fun u hu huw2 f hf hCyl => ?_⟩⟩,
        (mem_fsIterLe_iff_aleph2 hβSub hβM hwP hq).mpr hwq2⟩
      exact hNoU u hu huw2 f hf hCyl
  obtain ⟨w, hwK, hwE⟩ := hK.meets_dense E hEM hEDense
  rcases (ZFSet.mem_sep.mp hwE).2 with hCov | ⟨LW, hLW, hDomL, hNoU⟩
  · exact ⟨w, hwK, hCov⟩
  · exfalso
    obtain ⟨L, rfl⟩ := mem_omega_iff.mp hLW
    have hnL : n ≤ L := zfNat_subset_iff.mp (hDomS ▸ hDomL)
    obtain ⟨u₁, hu₁K, f, hf, hCyl, hInj⟩ := hExAtL L hnL
    obtain ⟨u, huK, huw, hu1⟩ := hK.directed hwK hu₁K
    have huw2 := (mem_fsIterLe_iff_aleph2 hβSub hβM (hK.subset huK) (hK.subset hwK)).mp huw
    have hu12 := (mem_fsIterLe_iff_aleph2 hβSub hβM (hK.subset huK) (hK.subset hu₁K)).mp hu1
    refine hNoU u (hK.subset huK) huw2 f hf hCyl (fun pr hpr => ?_)
    obtain ⟨a, ha, j, hj, y, hy, hEq, ξ, hξ, hEff⟩ := hInj pr hpr
    refine ⟨a, ha, j, hj, y, hy, hEq, ξ, hξ, fun q hq hqu => hEff q hq ?_⟩
    exact (mem_fsIterLe_iff_aleph2 hβSub hβM hq (hK.subset hu₁K)).mp (Pβ.le_trans
      ((mem_fsIterLe_iff_aleph2 hβSub hβM hq (hK.subset huK)).mpr hqu) hu1)

end TopologyByExample.Forcing

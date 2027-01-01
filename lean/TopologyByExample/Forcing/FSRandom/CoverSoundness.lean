/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.FSRandom.Covers
public import TopologyByExample.Forcing.FSRandom.TreeSpec
public import TopologyByExample.Forcing.Random.TreeEstimates

/-!
# Soundness of the cylinder covering predicate

In a generic extension containing a condition that forces a covering, the witnesses
give cardinal inequalities at every sufficiently long level. Taking the infimum of
the corresponding densities gives the required lower bound on tree measure.

This argument was written by Gemini (Google's AI model) under the direction of
David R. MacIver. Codex (OpenAI's AI model) applied the common tree measure
under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

namespace TopologyByExample.Forcing

open ZFSet

universe u

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- **Soundness of `fsRndUnionCovers`**: if `w ∈ K` satisfies `fsRndUnionCovers`, then in `M[K]`,
`(3 / 4) * (1 / 2^n) ≤ rndMeas (rndPrefixTree s ∩ ⋃_{ξ ∈ S} fsRndEffTree (eBook β) G_β ξ)`. -/
theorem fsRndUnionCovers_sound (M : CTM.{u}) {book eBook β w s S : ZFSet.{u}} {n : ℕ}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      apply eBook α ∈
        TransitiveModel.funsIn M.carrier (aleph1In M.carrier) (fsRndTreeNames M.carrier α))
    (hβ2 : β ∈ aleph2In M.carrier) (hs : s ∈ rndLevel (zfNat.{u} n))
    (hSM : S ∈ M.carrier) (hSSub : S ⊆ aleph1In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)) K)
    (hwK : w ∈ K)
    (hCov : fsRndUnionCovers M.carrier β (fsIterLe M.carrier book (aleph2In M.carrier))
      eBook w s S) :
    let hβIns : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hβ2
    let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β hβIns
    let GSet := genericSet Pβ K
    (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n) ≤
      rndMeas (rndPrefixTree s ∩
        ZFSet.sep (fun t => ∃ ξ ∈ S, t ∈ fsRndEffTree (apply eBook β) GSet ξ) rndBinSeqs.{u}) := by
  classical
  dsimp only
  let hβIns : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hβ2
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β hβIns
  let GSet := genericSet Pβ K
  let U := rndPrefixTree s ∩
    ZFSet.sep (fun t => ∃ ξ ∈ S, t ∈ fsRndEffTree (apply eBook β) GSet ξ) rndBinSeqs.{u}
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hβM : β ∈ M.carrier := hTrans aleph2In_mem hβ2
  have hβSub : β ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hβ2
  have hsB := mem_rndLevel_mem_binSeqs hs
  have hDomS := mem_rndLevel_dom hs
  have hUTree : rndIsTree U := by
    refine ⟨fun t ht => (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp ht).1).1, fun t ht d hd hSub => ?_⟩
    obtain ⟨htCyl, _, ξ, hξS, htEff⟩ := ZFSet.mem_inter.mp ht |>.imp id ZFSet.mem_sep.mp
    have hResCyl := (rndPrefixTree_isPrunedTree hsB).1.2 t htCyl d hd hSub
    exact ZFSet.mem_inter.mpr ⟨hResCyl, ZFSet.mem_sep.mpr
      ⟨(rndPrefixTree_isPrunedTree hsB).1.1 hResCyl, ξ, hξS,
       (fsRndEffTree_isPrunedTree (apply eBook β) GSet ξ).1.2 t htEff d hd hSub⟩⟩
  rw [le_rndMeas_iff]; intro L
  -- It suffices to prove `(3/4) / 2^n ≤ rndDensity U L'` for `L' = max L n` (since `U` is a tree!).
  let L' := max L n
  suffices hL' : (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n) ≤ rndDensity U L' from
    hL'.trans (rndDensity_antitone hUTree (le_max_left L n))
  have hnL' : n ≤ L' := le_max_right L n
  -- The set of `u ∈ Pβ` witnessing a cylinder injection at level `L'` is dense below `w` in `M`.
  let le₂ := fsIterLe M.carrier book (aleph2In M.carrier)
  have hle₂M : le₂ ∈ M.carrier := (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
    (ZFSet.mem_insert _ _)).le_mem
  have hsM := hTrans (rndBinSeqs_mem (M := M.carrier)) hsB
  have heβ := (TransitiveModel.mem_funsIn aleph1In_mem (fsRndTreeNames_mem hβM)).mp
    (heBookSpec β hβ2)
  have hF : fsRndCylInjSet M.carrier ∈ M.carrier := fsRndCylInjSet_mem
  have hd : Definable1 M.carrier fun u ↦ ∃ f ∈ fsRndCylInjSet M.carrier,
      fsRndIsCylInj s (zfNat.{u} L') f ∧ fsRndCylInjInUnion M.carrier β le₂ eBook S u f := by
    zfdef [definable_fsRndCylInjInUnion hβM hle₂M heβ.1,
      definable_fsRndIsCylInj (M := M.carrier)]
  obtain ⟨u, huK, ⟨f, -, hCyl, hInj⟩, -⟩ :=
    hK.meets_definable_denseBelow hwK hd fun q hq hqw ↦ by
      have hqw2 := (mem_fsIterLe_iff_aleph2 hβSub hβM hq (hK.subset hwK)).mp hqw
      obtain ⟨u, hu, huq2, h⟩ :=
        hCov (zfNat L') (zfNat_mem_omega L') (hDomS.symm ▸ zfNat_subset_iff.mpr hnL') q hq hqw2
      exact ⟨u, hu, (mem_fsIterLe_iff_aleph2 hβSub hβM hu hq).mpr huq2, h⟩
  have huP := hK.subset huK
  -- Count the level sets using the injection obtained from the generic filter.
  let AL := rndLevelSet (rndPrefixTree s) L'
  let BL := rndLevelSet U L'
  have hMap : ∀ p : Fin 3 × (Fin L' → Bool), p ∈ (Finset.univ : Finset (Fin 3)) ×ˢ AL →
      ∃ q : Fin 4 × (Fin L' → Bool), q ∈ (Finset.univ : Finset (Fin 4)) ×ˢ BL ∧
        ZFSet.pair (ZFSet.pair (zfNat.{u} p.1.val) (rndOfFinBool.{u} p.2))
          (ZFSet.pair (zfNat.{u} q.1.val) (rndOfFinBool.{u} q.2)) ∈ f := by
    intro p hp
    have hpAL : p.2 ∈ AL := (Finset.mem_product.mp hp).2
    have hSubS := cyl_sub_of_mem_ge hs hnL' (Finset.mem_filter.mp hpAL).2
    obtain ⟨b, _, hPairf⟩ := hCyl.2.1 (zfNat p.1.val) (zfNat_mem_iff.mpr p.1.isLt)
      (rndOfFinBool p.2) (rndOfFinBool_mem_binSeqs p.2)
      (dom_eq_of_isFunc (rndOfFinBool_isFunc p.2)) hSubS
    obtain ⟨_, _, _, _, hEq1, _, j, hj4, y, hyB, hEq2, hyD, hsy⟩ := hCyl.1 _ hPairf
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
    obtain ⟨_, _, j', hj4', y', hyB', hEq3, ξ, hξS, hEff2⟩ := hInj _ hPairf
    obtain ⟨_, hP3⟩ := ZFSet.pair_inj.mp hEq3
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq2.symm.trans hP3)
    obtain ⟨jn, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 4) hj4)
    have hjn : jn < 4 := zfNat_mem_iff.mp hj4
    obtain ⟨_, _, hyF⟩ := mem_finSeqs.mp hyB
    rw [← dom_eq_of_isFunc hyF, hyD] at hyF
    obtain ⟨v, rfl⟩ := exists_rndOfFinBool hyF
    -- Use `fsRndEffMem_iff_forall_generic` to get `rndOfFinBool v ∈ fsRndEffTree (eBook β) GSet ξ`!
    have hEffβ : fsRndEffMem M.carrier β (fsIterLe M.carrier book β) (apply eBook β) u ξ
        (rndOfFinBool.{u} v) := (fsRndEffMem_le2_iff hβSub hβM huP).mp hEff2
    have heFuns' := (TransitiveModel.mem_funsIn aleph1In_mem (fsRndTreeNames_mem hβM)).mp
      (heBookSpec β hβ2)
    have hvEff : rndOfFinBool.{u} v ∈ fsRndEffTree (apply eBook β) GSet ξ :=
      (fsRndEffMem_iff_forall_generic M hBookM hBookFunc hβ2 heFuns'.2 huP
        (hSSub hξS) hyB).mp hEffβ K hK huK
    have hvU : rndOfFinBool.{u} v ∈ U := ZFSet.mem_inter.mpr
      ⟨ZFSet.mem_sep.mpr ⟨hyB, Or.inr hsy⟩, ZFSet.mem_sep.mpr ⟨hyB, ξ, hξS, hvEff⟩⟩
    exact ⟨(⟨jn, hjn⟩, v), Finset.mem_product.mpr ⟨Finset.mem_univ _,
      Finset.mem_filter.mpr ⟨Finset.mem_univ v, hvU⟩⟩, hEq2 ▸ hPairf⟩
  let φ : Fin 3 × (Fin L' → Bool) → Fin 4 × (Fin L' → Bool) := fun p =>
    if h : p ∈ (Finset.univ : Finset (Fin 3)) ×ˢ AL then (hMap p h).choose
    else (⟨0, by omega⟩, fun _ => false)
  have hφMem : ∀ p ∈ (Finset.univ : Finset (Fin 3)) ×ˢ AL,
      φ p ∈ (Finset.univ : Finset (Fin 4)) ×ˢ BL :=
    fun p hp => by simp only [φ, hp, ↓reduceDIte]; exact (hMap p hp).choose_spec.1
  have hφInj : Set.InjOn φ (((Finset.univ : Finset (Fin 3)) ×ˢ AL : Finset _) : Set _) := by
    intro p₁ hp₁ p₂ hp₂ hEq
    have h1 := (hMap p₁ hp₁).choose_spec.2
    have h2 := (hMap p₂ hp₂).choose_spec.2
    have hEq' : (hMap p₁ hp₁).choose = (hMap p₂ hp₂).choose := by
      have hp₁' : p₁ ∈ (Finset.univ : Finset (Fin 3)) ×ˢ AL := hp₁
      have hp₂' : p₂ ∈ (Finset.univ : Finset (Fin 3)) ×ˢ AL := hp₂
      simpa only [φ, hp₁', hp₂', ↓reduceDIte] using hEq
    rw [hEq'] at h1
    have hAEq := hCyl.2.2.2
      _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr p₁.1.isLt, rndOfFinBool_mem_binSeqs p₁.2⟩)
      _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr p₂.1.isLt, rndOfFinBool_mem_binSeqs p₂.2⟩)
      _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (hMap p₂ hp₂).choose.1.isLt,
        rndOfFinBool_mem_binSeqs (hMap p₂ hp₂).choose.2⟩) h1 h2
    obtain ⟨hF, hS⟩ := ZFSet.pair_inj.mp hAEq
    exact Prod.ext (Fin.ext (zfNat_injective hF)) (rndOfFinBool_injective hS)
  have hCard := Finset.card_le_card_of_injOn φ (fun p hp => hφMem p hp) hφInj
  rw [Finset.card_product, Finset.card_product, Finset.card_univ, Finset.card_univ,
    Fintype.card_fin, Fintype.card_fin] at hCard
  have hALGe : 1 / (2 : ℝ) ^ n ≤ rndDensity (rndPrefixTree s) L' := by
    have hEq := rndMeas_rndPrefixTree hs
    exact hEq ▸ rndMeas_le_density (rndPrefixTree s) L'
  have hPowPos : (0 : ℝ) < (2 : ℝ) ^ L' := by positivity
  have hCardR : (3 : ℝ) * (AL.card : ℝ) ≤ (4 : ℝ) * (BL.card : ℝ) := by exact_mod_cast hCard
  unfold rndDensity at hALGe ⊢
  have hDiv := div_le_div_of_nonneg_right hCardR hPowPos.le
  rw [mul_div_assoc, mul_div_assoc] at hDiv
  linarith

end TopologyByExample.Forcing

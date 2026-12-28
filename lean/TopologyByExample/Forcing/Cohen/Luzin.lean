/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.Cohen.Covering
public import TopologyByExample.Forcing.Cohen.Reals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Cohen reals form a Luzin set

The first `ℵ₁` Cohen reals form a Luzin set, so `non(ℳ) = ℵ₁`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section CohenCichon

/-- For any `κ ∈ M` with `ℵ₁^M ⊆ κ`, the first `ℵ₁` Cohen reals added by `Add(ω, κ)` form a Luzin
set in `2^ω` inside `M[G]`. -/
theorem cohenPoset_existsLuzinSetIn (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (h1Sub : aleph1In M.carrier ⊆ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    ExistsLuzinSetIn (M.extend (cohenPoset M.carrier κ hκM) hG).carrier := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have hccc := cohenPoset_hasCCC (M := M.carrier) hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  let F := ZFSet.sUnion (genericSet poset G)
  have hFFn : IsFunction F := by
    refine ⟨fun z hz => ?_, fun x y₁ y₂ h1 h2 => ?_⟩
    · obtain ⟨p, hpG, hzp⟩ := ZFSet.mem_sUnion.mp hz
      have : TransitiveModel M.carrier := M.model
      exact ((mem_cohenPoset_P hκM).mp
        (hG.subset ((mem_genericSet hG.subset).mp hpG))).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁G, h1p⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂G, h2p⟩ := ZFSet.mem_sUnion.mp h2
      obtain ⟨q, hqG, hqp₁, hqp₂⟩ := hG.directed ((mem_genericSet hG.subset).mp hp₁G)
        ((mem_genericSet hG.subset).mp hp₂G)
      have : TransitiveModel M.carrier := M.model
      exact ((mem_cohenPoset_P hκM).mp (hG.subset hqG)).2.2.1.2 x y₁ y₂
        (((cohenPoset_le_iff hκM).mp hqp₁).2.2 h1p) (((cohenPoset_le_iff hκM).mp hqp₂).2.2 h2p)
  -- Build the indexing map `e : aleph1In MG → cantorRealsIn MG` sending `ξ ↦ cohenReal M hκM G ξ`.
  have : TransitiveModel MG := (M.extend poset hG).model
  have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ MG := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hω1MG : aleph1In MG ∈ MG := aleph1In_mem
  have hFMG : F ∈ MG :=
    TransitiveModel.sUnion_mem (genericSet_mem_genericExtension poset hG.toIsFilter)
  let e := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In MG, ∃ x ∈ cantorRealsIn MG,
      pr = ZFSet.pair ξ x ∧ ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
        (ZFSet.pair m b ∈ x ↔ ZFSet.pair (ZFSet.pair ξ m) b ∈ F))
    (ZFSet.prod (aleph1In MG) (cantorRealsIn MG))
  have heMG : e ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair ξ x ∧
          ∀ m ∈ ρ 3, ∀ b ∈ ρ 4, (ZFSet.pair m b ∈ x ↔ ZFSet.pair (ZFSet.pair ξ m) b ∈ ρ 5)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 2).iff
          (rnd_pureDelta0_pairPairMem 3 1 0 9))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [aleph1In MG, cantorRealsIn MG, ZFSet.omega.{u}, zfNat.{u} 2, F]
      (by simp [hω1MG, cantorRealsIn_mem, hW, h2M, hFMG])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hω1MG cantorRealsIn_mem)
  have heInj : IsInjection (aleph1In MG) (cantorRealsIn MG) e := by
    refine ⟨⟨ZFSet.sep_subset, fun ξ hξ1 => ?_⟩, fun ξ₁ hξ₁ ξ₂ hξ₂ x hxC h1 h2 => ?_⟩
    · have hξκ : ξ ∈ κ := h1Sub (h1Eq ▸ hξ1)
      have hxC := (cohenReal_mem_cantorRealsIn M hκM hξκ hG).1
      refine ⟨cohenReal M hκM G ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hxC⟩,
        ξ, hξ1, cohenReal M hκM G ξ, hxC, rfl, fun m hm b hb =>
          ⟨fun h => by
            obtain ⟨_, _, _, _, _, hp, hF⟩ := (mem_cohenReal M hκM).mp h
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hF,
           fun hF => (mem_cohenReal M hκM).mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hb⟩, m, hm, b, hb, rfl, hF⟩⟩⟩,
        fun x' hx' => ?_⟩
      obtain ⟨_, _, _, _, hx'C, hp, hIff⟩ := ZFSet.mem_sep.mp hx'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hx'F := (mem_cantorRealsIn.mp hx'C).2
      apply ZFSet.ext; intro pr; constructor
      · intro hpr
        obtain ⟨m, hm, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hx'F.1 hpr)
        exact (mem_cohenReal M hκM).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hb⟩, m, hm, b, hb, rfl,
          (hIff m hm b hb).mp hpr⟩
      · intro hpr
        obtain ⟨_, m, hm, b, hb, rfl, hF⟩ := (mem_cohenReal M hκM).mp hpr
        exact (hIff m hm b hb).mpr hF
    · by_contra hne
      obtain ⟨_, _, _, _, _, hp1, hIff1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hp2, hIff2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      obtain ⟨hDM, hDDense⟩ :=
        cohenPoset_dense_diff (M := M.carrier) hκM (h1Sub (h1Eq ▸ hξ₁)) (h1Sub (h1Eq ▸ hξ₂)) hne
      obtain ⟨p, hpG, hpD⟩ := hG.meets_dense _ hDM hDDense
      obtain ⟨_, m, hmW, h1p, h0p⟩ := ZFSet.mem_sep.mp hpD
      have h1F : ZFSet.pair (ZFSet.pair ξ₁ m) (zfNat.{u} 1) ∈ F :=
        ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hpG, h1p⟩
      have h0F : ZFSet.pair (ZFSet.pair ξ₂ m) ∅ ∈ F :=
        ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hpG, h0p⟩
      have h1x : ZFSet.pair m (zfNat.{u} 1) ∈ x :=
        (hIff1 m hmW (zfNat 1) (zfNat_mem_iff.mpr (by omega))).mpr h1F
      have h1F2 : ZFSet.pair (ZFSet.pair ξ₂ m) (zfNat.{u} 1) ∈ F :=
        (hIff2 m hmW (zfNat 1) (zfNat_mem_iff.mpr (by omega))).mp h1x
      exact zfNat_zero_ne_zfNat_one (hFFn.2 _ ∅ (zfNat 1) h0F h1F2)
  have heApp : ∀ ξ ∈ aleph1In MG, apply e ξ = cohenReal M hκM G ξ := fun ξ hξ1 => by
    have hξκ : ξ ∈ κ := h1Sub (h1Eq ▸ hξ1)
    have hxC := (cohenReal_mem_cantorRealsIn M hκM hξκ hG).1
    exact apply_eq_of_mem (isFunction_of_isFunc heInj.1) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hxC⟩, ξ, hξ1, cohenReal M hκM G ξ, hxC, rfl,
        fun m hm b hb => ⟨fun h => by
            obtain ⟨_, _, _, _, _, hp, hF⟩ := (mem_cohenReal M hκM).mp h
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hF,
          fun hF => (mem_cohenReal M hκM).mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hb⟩, m, hm, b, hb, rfl, hF⟩⟩⟩)
  let L := ran e
  have hLMG : L ∈ MG := ran_mem heMG
  have hLSub : L ⊆ cantorRealsIn MG := fun x hx => by
    obtain ⟨ξ, hξx⟩ := mem_ran.mp hx; exact (ZFSet.pair_mem_prod.mp (heInj.1.1 hξx)).2
  have hLUnc : ¬ IsCountableIn MG L := fun hLCnt =>
    not_hasInjectionIn_cardSuccIn (M := MG) hW (hasInjectionIn_trans hω1MG hLMG hW
      ⟨e, heMG, ⟨fun pr hpr => let ⟨ξ, hξ, _, _, hE⟩ := ZFSet.mem_prod.mp (heInj.1.1 hpr)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, mem_ran.mpr ⟨ξ, hE ▸ hpr⟩⟩, heInj.1.2⟩,
       fun ξ₁ hξ₁ ξ₂ hξ₂ x hx h1 h2 => heInj.2 ξ₁ hξ₁ ξ₂ hξ₂ x (hLSub hx) h1 h2⟩ hLCnt)
  refine ⟨L, hLMG, hLUnc, hLSub, fun T hTMG hTNwd => ?_⟩
  -- Find a nice antichain map `Φ : rndBinSeqs → antichainsIn M poset` for `T ⊆ rndBinSeqs`.
  have ⟨τ, hτM, hτName, hTeq⟩ := hTMG
  have hBM : rndBinSeqs.{u} ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model; exact rndBinSeqs_mem
  obtain ⟨Φ, hΦFuns, _, hΦIff⟩ := ccc_nice_antichain_map M poset hBM hτM hτName
  -- The coordinate support `I ⊆ κ` of `Φ` is countable in `M` (hence in `MG`).
  obtain ⟨hIM, hICntM⟩ :
      let I := ZFSet.sep (fun ξ => ∃ s ∈ rndBinSeqs.{u}, ∃ p ∈ apply Φ s,
        ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ m) b ∈ p) κ
      I ∈ M.carrier ∧ IsCountableIn M.carrier I := by
    have : TransitiveModel M.carrier := M.model
    exact cohenPoset_support_card_le hκM rndBinSeqs_mem TransitiveModel.omega_mem
      isOrdinal_omega (fun _ h => h) isCountableIn_rndBinSeqs hΦFuns
  let I := ZFSet.sep (fun ξ => ∃ s ∈ rndBinSeqs.{u}, ∃ p ∈ apply Φ s,
      ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ m) b ∈ p) κ
  have hIMG : I ∈ MG := subset_genericExtension poset hG.one_mem hIM
  have hICntMG : IsCountableIn MG I := by
    obtain ⟨g, hgM, hgInj⟩ := hICntM
    exact ⟨g, subset_genericExtension poset hG.one_mem hgM, hgInj⟩
  -- Every `x ∈ L ∩ [T]` must equal `e(ξ)` for some `ξ ∈ aleph1In MG ∩ I`.
  let J := aleph1In MG ∩ I
  have hJMG : J ∈ MG := TransitiveModel.inter_mem hω1MG hIMG
  have hJCntMG : IsCountableIn MG J := hasInjectionIn_trans hJMG hIMG hW
    (hasInjectionIn_of_subset hJMG fun _ h => (ZFSet.mem_inter.mp h).2) hICntMG
  have hSepSub : ZFSet.sep (fun x => InTreeBody x T) L ⊆ ran (restrict e J) := by
    intro x hx
    obtain ⟨hxL, hxInT⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨ξ, hξx⟩ := mem_ran.mp hxL
    have hξ1 : ξ ∈ aleph1In MG := (ZFSet.pair_mem_prod.mp (heInj.1.1 hξx)).1
    have hxEq : x = cohenReal M hκM G ξ :=
      (apply_eq_of_mem (isFunction_of_isFunc heInj.1) hξx).symm.trans (heApp ξ hξ1)
    have hξI : ξ ∈ I := by
      by_contra hNotI
      have hFresh : ∀ s ∈ rndBinSeqs.{u}, ∀ u ∈ apply Φ s,
          ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ m) b ∉ u :=
        fun s hs u hu m hm b hb hmem =>
          hNotI (ZFSet.mem_sep.mpr ⟨h1Sub (h1Eq ▸ hξ1), s, hs, u, hu, m, hm, b, hb, hmem⟩)
      exact cohenPoset_fresh_real_avoids_nwd_tree M hκM (h1Sub (h1Eq ▸ hξ1)) hG hΦFuns
        (fun s hs => hTeq ▸ hΦIff s hs G hG) hFresh hTNwd (hxEq ▸ hxInT)
    exact mem_ran.mpr ⟨ξ, mem_restrict.mpr ⟨hξx, ξ, ZFSet.mem_inter.mpr ⟨hξ1, hξI⟩, x, rfl⟩⟩
  have hRanCnt : IsCountableIn MG (ran (restrict e J)) := isCountableIn_of_hasSurjectionIn
    (ran_mem (restrict_mem heMG hJMG)) hJMG ⟨restrict e J, restrict_mem heMG hJMG,
      ⟨fun pr hpr => let ⟨_, ξ, hξJ, _, hE⟩ := mem_restrict.mp hpr
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hξJ, mem_ran.mpr ⟨ξ, hE ▸ hpr⟩⟩,
       fun ξ hξJ => let ⟨x, hξx, hU⟩ := heInj.1.2 ξ (ZFSet.mem_inter.mp hξJ).1
          ⟨x, mem_restrict.mpr ⟨hξx, ξ, hξJ, x, rfl⟩, fun x' hx' => hU x' (mem_restrict.mp hx').1⟩⟩,
      fun x hx => by
        obtain ⟨ξ, hξx⟩ := mem_ran.mp hx
        obtain ⟨_, ξ', hξ'J, _, hp⟩ := mem_restrict.mp hξx
        exact ⟨ξ, (ZFSet.pair_inj.mp hp).1 ▸ hξ'J, hξx⟩⟩ hJCntMG
  exact hasInjectionIn_trans (sep_inTreeBody_mem hLMG hTMG) (ran_mem (restrict_mem heMG hJMG)) hW
    (hasInjectionIn_of_subset (sep_inTreeBody_mem hLMG hTMG) hSepSub) hRanCnt

/-- For any `κ ∈ M` with `ℵ₁^M ⊆ κ`, forcing with `Add(ω, κ)` satisfies
`MeagreUniformityEqAleph1In`. -/
theorem cohenPoset_meagreUniformityEqAleph1In (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (h1Sub : aleph1In M.carrier ⊆ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    MeagreUniformityEqAleph1In (M.extend (cohenPoset M.carrier κ hκM) hG).carrier :=
  letI : TransitiveModel (M.extend (cohenPoset M.carrier κ hκM) hG).carrier :=
    (M.extend (cohenPoset M.carrier κ hκM) hG).model
  existsLuzinSetIn_implies_meagreUniformityEqAleph1In (cohenPoset_existsLuzinSetIn M hκM h1Sub hG)

end CohenCichon

end TopologyByExample.Forcing

/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.Cohen.Reals
public import TopologyByExample.Forcing.Cohen.Covering

/-!
# Many Cohen reals and covers by nowhere dense trees

Let `δ` be an infinite cardinal of a countable transitive model. After adding more than `δ` Cohen
reals, the Cantor set is not covered by the bodies of `δ` nowhere dense trees. A family of `δ`
trees has a nice name that mentions at most `δ` coordinates, and a Cohen real with another
coordinate is in none of the bodies. The proof is the one given for `δ = ℵ₁` in
`TopologyByExample.Forcing.cohenPoset_not_meagreCoveringEqAleph1In`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. It adapts a proof written by Gemini (Google's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LongChain

/-- In the model there are at most `δ` nowhere dense trees whose bodies cover the Cantor set. -/
def CoveredBy (M : Set ZFSet.{u}) [TransitiveModel M] (δ : ZFSet.{u}) : Prop :=
  ∃ ℱ ∈ M, HasInjectionIn M ℱ δ ∧ (∀ T ∈ ℱ, IsNowhereDenseTree T) ∧
    ∀ x ∈ cantorRealsIn M, ∃ T ∈ ℱ, InTreeBody x T

/-- After adding more than `δ` Cohen reals, no `δ` nowhere dense trees cover the Cantor set. -/
theorem cohenPoset_not_coveredBy (M : CTM.{u}) {κ δ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hδM : δ ∈ M.carrier) (hδ : IsCardinalIn M.carrier δ) (hωδ : ZFSet.omega ⊆ δ)
    (hκBig : ¬ HasInjectionIn M.carrier κ δ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    ¬ CoveredBy (M.extend (cohenPoset M.carrier κ hκM) hG).carrier δ := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have hccc := cohenPoset_hasCCC (M := M.carrier) hκM
  rintro ⟨ℱ, hℱMG, hℱInj, hℱNwd, hℱCov⟩
  have hℱNe : ∃ T₀, T₀ ∈ ℱ := by
    have : TransitiveModel MG := (M.extend poset hG).model
    have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
    let z0 := ZFSet.prod ZFSet.omega.{u} {(∅ : ZFSet.{u})}
    have hz0In : z0 ∈ cantorRealsIn MG := mem_cantorRealsIn.mpr
      ⟨TransitiveModel.prod_mem hW (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG)),
       fun pr hpr => let ⟨n, hn, b, hb, hE⟩ := ZFSet.mem_prod.mp hpr
         hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hb ▸ zero_mem_two⟩,
       fun n hn => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩,
         fun b hb => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩
    obtain ⟨T₀, hT₀, _⟩ := hℱCov z0 hz0In
    exact ⟨T₀, hT₀⟩
  obtain ⟨T₀, hT₀ℱ⟩ := hℱNe
  let Dom := ZFSet.prod (δ) rndBinSeqs.{u}
  obtain ⟨e, heMG, heFunc, heSurj, X, hXMG, hXMem⟩ :
      ∃ e ∈ MG, ZFSet.IsFunc (δ) ℱ e ∧
        (∀ T ∈ ℱ, ∃ α ∈ δ, ZFSet.pair α T ∈ e) ∧
      ∃ X ∈ MG, ∀ α ∈ δ, ∀ s ∈ rndBinSeqs.{u},
          ZFSet.pair α s ∈ X ↔ s ∈ apply e α := by
    have : TransitiveModel MG := (M.extend poset hG).model
    have h1MG : δ ∈ MG := subset_genericExtension poset hG.one_mem hδM
    obtain ⟨e, heMG, heFunc, heSurj⟩ :=
      hasSurjectionIn_of_hasInjectionIn hℱMG h1MG hT₀ℱ hℱInj
    let X := ZFSet.sep (fun pr => ∃ α ∈ δ, ∃ s ∈ rndBinSeqs.{u},
        pr = ZFSet.pair α s ∧ ∃ T ∈ ℱ, ZFSet.pair α T ∈ e ∧ s ∈ T) Dom
    have hXMG : X ∈ MG := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ α ∈ ρ 1, ∃ s ∈ ρ 2, ρ 0 = ZFSet.pair α s ∧ ∃ T ∈ ρ 3, ZFSet.pair α T ∈ ρ 4 ∧ s ∈ T) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.mem 1 0)))))
      have hD1 := hRaw.toDefinable1 (M := MG) [δ, rndBinSeqs.{u}, ℱ, e]
        (by simp [MG, poset, h1MG, rndBinSeqs_mem, hℱMG, heMG])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem h1MG rndBinSeqs_mem)
    refine ⟨e, heMG, heFunc, heSurj, X, hXMG, fun α hα s hs => ?_⟩
    simp only [X, Dom, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, _, _, _, _, hp, T, _, hαT, hsT⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact (apply_eq_of_mem (isFunction_of_isFunc heFunc) hαT) ▸ hsT
    · intro hsT
      have hαT := pair_apply_mem (isFunction_of_isFunc heFunc) ((dom_eq_of_isFunc heFunc).symm ▸ hα)
      exact ⟨⟨hα, hs⟩, α, hα, s, hs, rfl, apply e α,
        (ZFSet.pair_mem_prod.mp (heFunc.1 hαT)).2, hαT, hsT⟩
  have hDomM : Dom ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    exact TransitiveModel.prod_mem hδM rndBinSeqs_mem
  obtain ⟨τ, hτM, hτName, hXeq⟩ := hXMG
  obtain ⟨Φ, hΦFuns, _, hΦIff⟩ := ccc_nice_antichain_map M poset hDomM hτM hτName
  -- Find a fresh coordinate `ξ₀ ∈ κ` outside the `≤ ℵ₁` coordinate support of `Φ`.
  obtain ⟨ξ₀, hξ₀κ, hξ₀Fresh⟩ : ∃ ξ₀ ∈ κ, ∀ u ∈ Dom, ∀ p ∈ apply Φ u,
      ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ₀ m) b ∉ p := by
    have : TransitiveModel M.carrier := M.model
    have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
    have hω1M : δ ∈ M.carrier := hδM
    have hDomInj1 : HasInjectionIn M.carrier Dom (δ) :=
      hasInjectionIn_trans hDomM (TransitiveModel.prod_mem hω1M hω1M) hω1M
        (hasInjectionIn_prod_map hω1M rndBinSeqs_mem hω1M hω1M
          (hasInjectionIn_of_subset hω1M fun _ h => h)
          (hasInjectionIn_trans rndBinSeqs_mem hW hω1M isCountableIn_rndBinSeqs
            (hasInjectionIn_of_subset hW hωδ)))
        (hasInjectionIn_card_prod_self hω1M hδ hωδ)
    obtain ⟨hIM, hIInj1⟩ := cohenPoset_support_card_le hκM hDomM hω1M hδ.1
      hωδ hDomInj1 hΦFuns
    have hEx : ∃ ξ₀ ∈ κ, ξ₀ ∉ ZFSet.sep (fun ξ => ∃ u ∈ Dom, ∃ p ∈ apply Φ u,
        ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ m) b ∈ p) κ := by
      by_contra hAll; push Not at hAll
      exact hκBig (hasInjectionIn_trans hκM hIM hω1M (hasInjectionIn_of_subset hκM hAll) hIInj1)
    obtain ⟨ξ₀, hξ₀κ, hξ₀Not⟩ := hEx
    exact ⟨ξ₀, hξ₀κ, fun u hu p hp m hm b hb hmem =>
      hξ₀Not (ZFSet.mem_sep.mpr ⟨hξ₀κ, u, hu, p, hp, m, hm, b, hb, hmem⟩)⟩
  -- `cohenReal M hκM G ξ₀` must lie in `[T]` for some `T = e(α) ∈ ℱ`.
  obtain ⟨T, hTℱ, hxInT⟩ := hℱCov (cohenReal M hκM G ξ₀)
    (cohenReal_mem_cantorRealsIn M hκM hξ₀κ hG).1
  obtain ⟨α, hα1, hαT⟩ := heSurj T hTℱ
  have hTeq : apply e α = T := apply_eq_of_mem (isFunction_of_isFunc heFunc) hαT
  -- Slice `Φ` at `α` to obtain `Φα : rndBinSeqs → antichainsIn M poset`.
  have : TransitiveModel M.carrier := M.model
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hαM : α ∈ M.carrier := TransitiveModel.trans hδM hα1
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let Φα := ZFSet.sep (fun pr => ∃ s ∈ rndBinSeqs.{u}, ∃ A ∈ antichainsIn M.carrier poset,
      pr = ZFSet.pair s A ∧ ZFSet.pair (ZFSet.pair α s) A ∈ Φ)
    (ZFSet.prod rndBinSeqs.{u} (antichainsIn M.carrier poset))
  have hΦαM : Φα ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ A ∈ ρ 2, ρ 0 = ZFSet.pair s A ∧ ZFSet.pair (ZFSet.pair (ρ 3) s) A ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (rnd_pureDelta0_pairPairMem 5 1 0 6)))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [rndBinSeqs.{u}, antichainsIn M.carrier poset, α, Φ]
      (by simp [hB, antichainsIn_mem poset, hαM, hΦM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hB (antichainsIn_mem poset))
  have hΦαFunc : ZFSet.IsFunc rndBinSeqs.{u} (antichainsIn M.carrier poset) Φα := by
    refine ⟨ZFSet.sep_subset, fun s hsB => ?_⟩
    obtain ⟨A, hαsA, hU⟩ := hΦFunc.2 (ZFSet.pair α s) (ZFSet.pair_mem_prod.mpr ⟨hα1, hsB⟩)
    have hAP := (ZFSet.pair_mem_prod.mp (hΦFunc.1 hαsA)).2
    refine ⟨A, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsB, hAP⟩, s, hsB, A, hAP, rfl, hαsA⟩,
      fun A' hA' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, hαsA'⟩ := ZFSet.mem_sep.mp hA'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact hU A' hαsA'
  have hΦαApp : ∀ s ∈ rndBinSeqs.{u}, apply Φα s = apply Φ (ZFSet.pair α s) := fun s hsB => by
    have hαsDom : ZFSet.pair α s ∈ Dom := ZFSet.pair_mem_prod.mpr ⟨hα1, hsB⟩
    have hαsA := pair_apply_mem (isFunction_of_isFunc hΦFunc)
      ((dom_eq_of_isFunc hΦFunc).symm ▸ hαsDom)
    have hAP := (ZFSet.pair_mem_prod.mp (hΦFunc.1 hαsA)).2
    exact apply_eq_of_mem (isFunction_of_isFunc hΦαFunc) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hsB, hAP⟩, s, hsB, apply Φ (ZFSet.pair α s), hAP, rfl, hαsA⟩)
  exact cohenPoset_fresh_real_avoids_nwd_tree M hκM hξ₀κ hG
    ((TransitiveModel.mem_funsIn hB (antichainsIn_mem poset)).mpr ⟨hΦαM, hΦαFunc⟩)
    (fun s hsB => by
      rw [hΦαApp s hsB, ← hTeq, ← hXMem α hα1 s hsB, ← hXeq]
      exact hΦIff _ (ZFSet.pair_mem_prod.mpr ⟨hα1, hsB⟩) G hG)
    (fun s hsB u hu => hξ₀Fresh _ (ZFSet.pair_mem_prod.mpr ⟨hα1, hsB⟩) u (hΦαApp s hsB ▸ hu))
    (hℱNwd T hTℱ) hxInT

end TopologyByExample.Forcing.LongChain

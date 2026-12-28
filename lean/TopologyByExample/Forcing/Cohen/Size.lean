/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSequences
public import TopologyByExample.Forcing.Cohen.Poset

/-!
# The size of Cohen forcing

For an infinite cardinal `κ` the poset `Add(ω, κ)` has size at most `κ` in the model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Any Cohen forcing poset `Add(ω, κ)` for an infinite cardinal `κ ∈ M` injects into `κ` in `M`. -/
theorem hasInjectionIn_cohenPoset_card {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) :
    HasInjectionIn M (cohenPoset M κ hκM).P κ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  let B := ZFSet.prod (ZFSet.prod κ ZFSet.omega.{u}) (zfNat.{u} 2)
  have hBM : B ∈ M := TransitiveModel.prod_mem (TransitiveModel.prod_mem hκM hW) h2M
  have hPM := (cohenPoset M κ hκM).P_mem
  have hFB := finSeqs_mem_of_mem hBM
  have hFκ := finSeqs_mem_of_mem hκM
  -- Step 1: `finSeqs B` surjects onto `poset.P` via `s ↦ if ran s ∈ poset.P then ran s else ∅`.
  let Φ := ZFSet.sep (fun pr => ∃ s p, pr = ZFSet.pair s p ∧ s ∈ finSeqs B ∧
      p ∈ (cohenPoset M κ hκM).P ∧
      ((ran s ∈ (cohenPoset M κ hκM).P ∧ p = ran s) ∨
       (ran s ∉ (cohenPoset M κ hκM).P ∧ p = ∅)))
    (ZFSet.prod (finSeqs B) (cohenPoset M κ hκM).P)
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=FB, 2=P`
        ∃ s p, ρ 0 = ZFSet.pair s p ∧ s ∈ ρ 1 ∧ p ∈ ρ 2 ∧
          ((∃ r ∈ ρ 2, (∀ z ∈ r, z ∈ ran s) ∧ (∀ z ∈ ran s, z ∈ r) ∧ p = r) ∨
           ((∀ r ∈ ρ 2, ¬ ((∀ z ∈ r, z ∈ ran s) ∧ (∀ z ∈ ran s, z ∈ r))) ∧ p = ∅))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.bex 4 ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          ((PureDelta0.ball_ran 2 (PureDelta0.mem 0 1)).and (PureDelta0.eq 1 0)))).or
         ((PureDelta0.ball 4 (((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          (PureDelta0.ball_ran 2 (PureDelta0.mem 0 1))).not)).and (PureDelta0.isEmpty 0)))))
    have hD1 := hRaw.toDefinable1 (M := M) [finSeqs B, (cohenPoset M κ hκM).P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun s => exists_congr fun p => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun _ => ?_
      have hEqRan : ∀ r, ((∀ z ∈ r, z ∈ ran s) ∧ (∀ z ∈ ran s, z ∈ r)) ↔ r = ran s := fun r =>
        ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => ⟨h1 z, h2 z⟩,
         fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩
      exact or_congr
        ⟨fun ⟨r, hrP, h1, h2, hpr⟩ => by rw [hpr, ← (hEqRan r).mp ⟨h1, h2⟩]; exact ⟨hrP, rfl⟩,
         fun ⟨hrP, hpr⟩ => ⟨ran s, hrP, fun _ h => h, fun _ h => h, hpr⟩⟩
        (and_congr_left fun _ =>
          ⟨fun hall hrP => hall (ran s) hrP ⟨fun _ h => h, fun _ h => h⟩,
           fun hnot r hrP hiff => hnot ((hEqRan r).mp hiff ▸ hrP)⟩))
      (TransitiveModel.prod_mem hFB hPM)
  have hSurj : HasSurjectionIn M (finSeqs B) (cohenPoset M κ hκM).P := by
    refine ⟨Φ, hΦM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun s hs => ?_⟩, fun p hp => ?_⟩
    · by_cases hrP : ran s ∈ (cohenPoset M κ hκM).P
      · refine ⟨ran s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hrP⟩,
          s, ran s, rfl, hs, hrP, Or.inl ⟨hrP, rfl⟩⟩, fun p' hp' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨_, rfl⟩ | ⟨hno, _⟩⟩ := ZFSet.mem_sep.mp hp'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hno hrP).elim
      · have h0P := (cohenPoset M κ hκM).one_mem_P
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, h0P⟩,
          s, ∅, rfl, hs, h0P, Or.inr ⟨hrP, rfl⟩⟩, fun p' hp' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨hyes, _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hp'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hrP hyes).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨hpM, hpSub, hpFn, k, f, hfM, hfI, hfS⟩ := (mem_cohenPoset_P hκM).mp hp
      let s := compFunc (zfNat.{u} k) (dom p) B f
        (ZFSet.sep (fun q => ∃ x y, q = ZFSet.pair x y ∧ ∃ v, y = ZFSet.pair x v ∧ y ∈ p)
          (ZFSet.prod (dom p) B))
      have hEvalM : ZFSet.sep (fun q => ∃ x y, q = ZFSet.pair x y ∧
          ∃ v, y = ZFSet.pair x v ∧ y ∈ p) (ZFSet.prod (dom p) B) ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x y, ρ 0 = ZFSet.pair x y ∧ ∃ x' v, y = ZFSet.pair x' v ∧ x' = x ∧ y ∈ ρ 1) :=
          PureDelta0.bex_pair 0 (PureDelta0.bex_pair 0
            ((PureDelta0.eq 1 3).and (PureDelta0.mem 2 5)))
        have hD1 := hRaw.toDefinable1 (M := M) [p] (by simp [hpM])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
          refine exists_congr fun x => exists_congr fun y => and_congr_right fun _ =>
            ⟨fun ⟨_, v, hy, rfl, hyp⟩ => ⟨v, hy, hyp⟩, fun ⟨v, hy, hyp⟩ => ⟨x, v, hy, rfl, hyp⟩⟩)
          (TransitiveModel.prod_mem (dom_mem hpM) hBM)
      have hEvalFunc : ZFSet.IsFunc (dom p) B (ZFSet.sep (fun q => ∃ x y, q = ZFSet.pair x y ∧
          ∃ v, y = ZFSet.pair x v ∧ y ∈ p) (ZFSet.prod (dom p) B)) := by
        refine ⟨fun q hq => (ZFSet.mem_sep.mp hq).1, fun x hx => ?_⟩
        obtain ⟨v, hxv⟩ := mem_dom.mp hx
        refine ⟨ZFSet.pair x v, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hpSub hxv⟩,
          x, ZFSet.pair x v, rfl, v, rfl, hxv⟩, fun y hy => ?_⟩
        obtain ⟨_, _, _, hq, v', rfl, hxv'⟩ := ZFSet.mem_sep.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq
        rw [hpFn.2 x v' v hxv' hxv]
      have hsFunc : ZFSet.IsFunc (zfNat.{u} k) B s := isFunc_compFunc hfI.1 hEvalFunc
      have hsIn : s ∈ finSeqs B := mem_finSeqs.mpr ⟨zfNat k, zfNat_mem_omega k, hsFunc⟩
      have hRanEq : ran s = p := by
        ext y; rw [mem_ran]
        constructor
        · rintro ⟨i, hiy⟩
          obtain ⟨_, _, x, _, _, hxy⟩ := pair_mem_compFunc.mp hiy
          obtain ⟨_, _, _, hq, v, rfl, hxv⟩ := ZFSet.mem_sep.mp hxy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq; exact hxv
        · intro hyp
          obtain ⟨x, v, rfl⟩ := hpFn.1 y hyp
          obtain ⟨i, hik, hix⟩ := hfS.2 x (mem_dom.mpr ⟨v, hyp⟩)
          exact ⟨i, pair_mem_compFunc.mpr ⟨hik, hpSub hyp, x, mem_dom.mpr ⟨v, hyp⟩, hix,
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨v, hyp⟩, hpSub hyp⟩,
              x, ZFSet.pair x v, rfl, v, rfl, hyp⟩⟩⟩
      exact ⟨s, hsIn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsIn, hp⟩,
        s, p, rfl, hsIn, hp, Or.inl ⟨hRanEq.symm ▸ hp, hRanEq.symm⟩⟩⟩
  -- Step 2: `B = (κ × ω) × 2 ↪ κ`, so `finSeqs B ↪ finSeqs κ ↪ κ`.
  have hBInj : HasInjectionIn M B κ := by
    have hκ2 := hasInjectionIn_card_prod_self hκM hκCard hWκ
    have hκW : HasInjectionIn M (ZFSet.prod κ ZFSet.omega.{u}) κ :=
      hasInjectionIn_trans (TransitiveModel.prod_mem hκM hW) (TransitiveModel.prod_mem hκM hκM) hκM
        (hasInjectionIn_prod_map hκM hW hκM hκM (hasInjectionIn_refl hκM)
          (hasInjectionIn_of_subset hW hWκ)) hκ2
    have h2Sub : zfNat.{u} 2 ⊆ κ := fun z hz =>
      hWκ (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hz)
    exact hasInjectionIn_trans hBM (TransitiveModel.prod_mem hκM hκM) hκM
      (hasInjectionIn_prod_map (TransitiveModel.prod_mem hκM hW) h2M hκM hκM
        hκW (hasInjectionIn_of_subset h2M h2Sub)) hκ2
  have hFBInj : HasInjectionIn M (finSeqs B) (finSeqs κ) :=
    hasInjectionIn_finSeqs_map hBM hκM hBInj
  exact hasInjectionIn_trans hPM hFB hκM (hasInjectionIn_of_hasSurjectionIn hPM hFB hSurj)
    (hasInjectionIn_trans hFB hFκ hκM hFBInj (hasInjectionIn_finSeqs_card hκM hκCard hWκ hFκ))

end TopologyByExample.Forcing

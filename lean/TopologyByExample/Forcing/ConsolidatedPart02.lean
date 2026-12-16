/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Order.DirSupClosed
public import Mathlib.Order.Interval.Set.InitialSeg
public import Mathlib.Order.SuccPred.InitialSeg
public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Forcing.ConsolidatedPart01

/-!
# `TopologyByExample.Forcing.ConsolidatedPart02`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Forcing.Internal.DeltaSystem
section _Consolidated_001

/-!
# Indexed Unions of Countable Sets, Partial Function Spaces, and the `Δ`-System Lemma

This file builds on `Internal.Cardinals` inside any `[TransitiveModel M]`:

* `hasInjectionIn_sUnion_of_indexed_countable`: if `a × ω ↪ a` in `M` and `F ∈ M` indexes
  countable sets over `a`, then `⋃₀ (ran F)` injects into `a` inside `M`.
* `isCountableIn_sUnion_of_isCountableIn`: a countable union of countable sets in `M` is
  countable in `M`.
* Finite-set closure properties (`isFiniteIn_empty`, `isFiniteIn_insert`,
  `isFiniteIn_sdiff_singleton`, `isFiniteIn_of_subset`, `isFiniteIn_union`) and definable
  spaces of finite/countable partial functions (`finSubsetsIn`, `finPartialFunsIn`,
  `cntPartialFunsIn`).
* `delta_system_lemma`: every uncountable family `A ∈ M` of finite sets contains an uncountable
  `Δ`-system `B ⊆ A` (`B ∈ M`) with root `r ∈ M`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Indexed Unions of Countable Sets in `M` -/

/-- If `a × ω` injects into `a` inside `M`, and `F ∈ M` is a function with `dom F = a` whose
values `apply F x` are all countable in `M`, then `⋃₀ (ran F)` injects into `a` inside `M`. -/
theorem hasInjectionIn_sUnion_of_indexed_countable {a F : ZFSet.{u}}
    (ha : a ∈ M) (hProd : HasInjectionIn M (ZFSet.prod a ZFSet.omega) a)
    (hFM : F ∈ M) (hFunc : IsFunction F) (hdom : dom F = a)
    (hcnt : ∀ x ∈ a, IsCountableIn M (apply F x)) :
    HasInjectionIn M (ZFSet.sUnion (ran F)) a := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let U := ZFSet.sUnion (ran F)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hFM)
  let W := TransitiveModel.powersetIn M (ZFSet.prod U ZFSet.omega)
  have hWM : W ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hUM hW)
  obtain ⟨δ, hδM, hδOrd, d, hdM, hdFunc, hdSurj⟩ := TransitiveModel.choice ha
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hWM
  -- Separate `h ⊆ U × (a × ω)` mapping `y ∈ U` to `(x(y), n(y))` where `x(y)` is the `d`-least
  -- index with `y ∈ F(x(y))` and `n(y)` is the value of the `e`-least injection `F(x(y)) ↪ ω`.
  have hCond1 : Delta0Pred M (fun ρ =>
      ∃ η ∈ δ, ZFSet.pair η (ρ 1) ∈ d ∧
        (∃ s ∈ ran F, ZFSet.pair (ρ 1) s ∈ F ∧ ρ 2 ∈ s) ∧
        ∀ η' ∈ η, ∀ x' ∈ a, ZFSet.pair η' x' ∈ d →
          ∀ s' ∈ ran F, ZFSet.pair x' s' ∈ F → ρ 2 ∉ s') :=
    Delta0Pred.bex_const hTrans hδM
      ((Delta0Pred.pair_mem_const hTrans hNe hdM 0 2).and
        ((Delta0Pred.bex_const hTrans (ran_mem hFM)
          ((Delta0Pred.pair_mem_const hTrans hNe hFM 3 0).and (Delta0Pred.mem hNe 4 0))).and
          (Delta0Pred.ball hTrans 0
            (Delta0Pred.ball_const hTrans ha
              ((Delta0Pred.pair_mem_const hTrans hNe hdM 1 0).imp
                (Delta0Pred.ball_const hTrans (ran_mem hFM)
                  ((Delta0Pred.pair_mem_const hTrans hNe hFM 1 0).imp
                    (Delta0Pred.mem hNe 6 0).not)))))))
  have hCond2 : Delta0Pred M (fun ρ =>
      ∃ s ∈ ran F, ZFSet.pair (ρ 1) s ∈ F ∧
        ∃ ξ ∈ γ, ∃ g ∈ W, ZFSet.pair ξ g ∈ e ∧ IsInjection s ZFSet.omega g ∧
          ZFSet.pair (ρ 2) (ρ 0) ∈ g ∧
          ∀ ξ' ∈ ξ, ∀ g' ∈ W, ZFSet.pair ξ' g' ∈ e → ¬ IsInjection s ZFSet.omega g') :=
    Delta0Pred.bex_const hTrans (ran_mem hFM)
      ((Delta0Pred.pair_mem_const hTrans hNe hFM 2 0).and
        (Delta0Pred.bex_const hTrans hγM
          (Delta0Pred.bex_const hTrans hWM
            ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).and
              (((Delta0Pred.isInjection hTrans hNe 3 0 1).spec hW).and
                ((Delta0Pred.pair_mem hTrans hNe 5 3 0).and
                  (Delta0Pred.ball hTrans 1
                    (Delta0Pred.ball_const hTrans hWM
                      ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).imp
                        ((Delta0Pred.isInjection hTrans hNe 5 0 1).spec hW).not)))))))))
  let h := ZFSet.sep (fun p => ∃ y ∈ U, ∃ x ∈ a, ∃ n ∈ ZFSet.omega,
      p = ZFSet.pair y (ZFSet.pair x n) ∧
      (∃ η ∈ δ, ZFSet.pair η x ∈ d ∧
        (∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧ y ∈ s) ∧
        ∀ η' ∈ η, ∀ x' ∈ a, ZFSet.pair η' x' ∈ d →
          ∀ s' ∈ ran F, ZFSet.pair x' s' ∈ F → y ∉ s') ∧
      (∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧
        ∃ ξ ∈ γ, ∃ g ∈ W, ZFSet.pair ξ g ∈ e ∧ IsInjection s ZFSet.omega g ∧
          ZFSet.pair y n ∈ g ∧
          ∀ ξ' ∈ ξ, ∀ g' ∈ W, ZFSet.pair ξ' g' ∈ e → ¬ IsInjection s ZFSet.omega g'))
    (ZFSet.prod U (ZFSet.prod a ZFSet.omega))
  have hhM : h ∈ M := by
    have hP : Definable1 M (fun p => ∃ y ∈ U, ∃ x ∈ a, ∃ n ∈ ZFSet.omega,
        (∃ u ∈ M, u = ZFSet.pair x n ∧ p = ZFSet.pair y u) ∧
        (∃ η ∈ δ, ZFSet.pair η x ∈ d ∧
          (∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧ y ∈ s) ∧
          ∀ η' ∈ η, ∀ x' ∈ a, ZFSet.pair η' x' ∈ d →
            ∀ s' ∈ ran F, ZFSet.pair x' s' ∈ F → y ∉ s') ∧
        (∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧
          ∃ ξ ∈ γ, ∃ g ∈ W, ZFSet.pair ξ g ∈ e ∧ IsInjection s ZFSet.omega g ∧
            ZFSet.pair y n ∈ g ∧
            ∀ ξ' ∈ ξ, ∀ g' ∈ W, ZFSet.pair ξ' g' ∈ e → ¬ IsInjection s ZFSet.omega g')) :=
      DefinablePred.bex_const hTrans hUM (DefinablePred.bex_const hTrans ha
        (DefinablePred.bex_const hTrans hW ((DefinablePred.ex
          ((Delta0Pred.isPair hTrans hNe 2 1 0).toDefinable.and
            (Delta0Pred.isPair hTrans hNe 3 0 4).toDefinable)).and
          (hCond1.toDefinable.and hCond2.toDefinable))))
    have hP' : Definable1 M (fun p => ∃ y ∈ U, ∃ x ∈ a, ∃ n ∈ ZFSet.omega,
        p = ZFSet.pair y (ZFSet.pair x n) ∧
        (∃ η ∈ δ, ZFSet.pair η x ∈ d ∧
          (∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧ y ∈ s) ∧
          ∀ η' ∈ η, ∀ x' ∈ a, ZFSet.pair η' x' ∈ d →
            ∀ s' ∈ ran F, ZFSet.pair x' s' ∈ F → y ∉ s') ∧
        (∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧
          ∃ ξ ∈ γ, ∃ g ∈ W, ZFSet.pair ξ g ∈ e ∧ IsInjection s ZFSet.omega g ∧
            ZFSet.pair y n ∈ g ∧
            ∀ ξ' ∈ ξ, ∀ g' ∈ W, ZFSet.pair ξ' g' ∈ e → ¬ IsInjection s ZFSet.omega g')) := by
      refine hP.of_iff fun ρ _ => exists_congr fun y => and_congr_right fun hy =>
        exists_congr fun x => and_congr_right fun hx =>
        exists_congr fun n => and_congr_right fun hn => and_congr_left fun _ => ?_
      exact ⟨fun ⟨u, _, h1, hp⟩ => h1 ▸ hp, fun hp =>
        ⟨_, TransitiveModel.pair_mem (hTrans ha hx) (hTrans hW hn), rfl, hp⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem hUM (TransitiveModel.prod_mem ha hW))
  have hhmem : ∀ y x n, ZFSet.pair y (ZFSet.pair x n) ∈ h ↔
      y ∈ U ∧ x ∈ a ∧ n ∈ ZFSet.omega ∧
      (∃ η ∈ δ, ZFSet.pair η x ∈ d ∧
        (∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧ y ∈ s) ∧
        ∀ η' ∈ η, ∀ x' ∈ a, ZFSet.pair η' x' ∈ d →
          ∀ s' ∈ ran F, ZFSet.pair x' s' ∈ F → y ∉ s') ∧
      (∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧
        ∃ ξ ∈ γ, ∃ g ∈ W, ZFSet.pair ξ g ∈ e ∧ IsInjection s ZFSet.omega g ∧
          ZFSet.pair y n ∈ g ∧
          ∀ ξ' ∈ ξ, ∀ g' ∈ W, ZFSet.pair ξ' g' ∈ e → ¬ IsInjection s ZFSet.omega g') := by
    intro y x n
    simp only [h, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hy, hx, hn⟩, y', _, x', _, n', _, hp, hc1, hc2⟩
      obtain ⟨rfl, hxn⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxn
      exact ⟨hy, hx, hn, hc1, hc2⟩
    · rintro ⟨hy, hx, hn, hc1, hc2⟩
      exact ⟨⟨hy, hx, hn⟩, y, hy, x, hx, n, hn, rfl, hc1, hc2⟩
  have hInj : IsInjection U (ZFSet.prod a ZFSet.omega) h := by
    have hfunc : ZFSet.IsFunc U (ZFSet.prod a ZFSet.omega) h := by
      refine ⟨ZFSet.sep_subset, fun y hy => ?_⟩
      -- Pick least `η₀ ∈ δ` with `y ∈ F(d η₀)`
      let S₁ : Set Ordinal.{u} :=
        { α | ∃ η ∈ δ, α = η.rank ∧ ∃ x ∈ a, ZFSet.pair η x ∈ d ∧
          ∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧ y ∈ s }
      have hS₁ne : S₁.Nonempty := by
        obtain ⟨s, hsran, hys⟩ := ZFSet.mem_sUnion.mp hy
        obtain ⟨x, hxs⟩ := mem_ran.mp hsran
        have hxa : x ∈ a := hdom ▸ mem_dom.mpr ⟨s, hxs⟩
        obtain ⟨η, hηδ, hηx⟩ := hdSurj x hxa
        exact ⟨η.rank, η, hηδ, rfl, x, hxa, hηx, s, hsran, hxs, hys⟩
      let α₁ := WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S₁ hS₁ne
      obtain ⟨η₀, hη₀δ, hη₀r, x₀, hx₀a, hη₀x₀, s₀, hs₀ran, hx₀s₀, hys₀⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S₁ hS₁ne
      have hmin₁ : ∀ η' ∈ η₀, ∀ x' ∈ a, ZFSet.pair η' x' ∈ d →
          ∀ s' ∈ ran F, ZFSet.pair x' s' ∈ F → y ∉ s' := by
        intro η' hη' x' hx' hη'x' s' hs' hx's' hys'
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S₁
          ⟨η', hδOrd.isTransitive.mem_trans hη' hη₀δ, rfl, x', hx', hη'x', s', hs', hx's', hys'⟩
          (hη₀r ▸ ZFSet.rank_lt_of_mem hη')
      -- Pick least `ξ₀ ∈ γ` with `e(ξ₀) : s₀ ↪ ω`
      let S₂ : Set Ordinal.{u} :=
        { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ g ∈ W, ZFSet.pair ξ g ∈ e ∧ IsInjection s₀ ZFSet.omega g }
      have hS₂ne : S₂.Nonempty := by
        have hs₀eq : s₀ = apply F x₀ := (apply_eq_of_mem hFunc hx₀s₀).symm
        obtain ⟨g, hgM, hginj⟩ := hcnt x₀ hx₀a
        rw [← hs₀eq] at hginj
        have hgW : g ∈ W := (TransitiveModel.mem_powersetIn
          (TransitiveModel.prod_mem hUM hW)).mpr ⟨hgM, fun p hp => by
            obtain ⟨z, hz, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hginj.1.1 hp)
            exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sUnion.mpr ⟨s₀, hs₀ran, hz⟩, hm⟩⟩
        obtain ⟨ξ, hξγ, hξg⟩ := heSurj g hgW
        exact ⟨ξ.rank, ξ, hξγ, rfl, g, hgW, hξg, hginj⟩
      let α₂ := WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S₂ hS₂ne
      obtain ⟨ξ₀, hξ₀γ, hξ₀r, g₀, hg₀W, hξ₀g₀, hg₀inj⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S₂ hS₂ne
      have hmin₂ : ∀ ξ' ∈ ξ₀, ∀ g' ∈ W, ZFSet.pair ξ' g' ∈ e → ¬ IsInjection s₀ ZFSet.omega g' := by
        intro ξ' hξ' g' hg' hξ'g' hinj'
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S₂
          ⟨ξ', hγOrd.isTransitive.mem_trans hξ' hξ₀γ, rfl, g', hg', hξ'g', hinj'⟩
          (hξ₀r ▸ ZFSet.rank_lt_of_mem hξ')
      obtain ⟨n₀, hyn₀, hn₀uniq⟩ := hg₀inj.1.2 y hys₀
      have hn₀w : n₀ ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hg₀inj.1.1 hyn₀)).2
      refine ⟨ZFSet.pair x₀ n₀, (hhmem y x₀ n₀).mpr ⟨hy, hx₀a, hn₀w,
        ⟨η₀, hη₀δ, hη₀x₀, ⟨s₀, hs₀ran, hx₀s₀, hys₀⟩, hmin₁⟩,
        ⟨s₀, hs₀ran, hx₀s₀, ξ₀, hξ₀γ, g₀, hg₀W, hξ₀g₀, hg₀inj, hyn₀, hmin₂⟩⟩, fun z hz => ?_⟩
      obtain ⟨x₁, hx₁a, n₁, hn₁w, rfl⟩ :=
        ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hz)).2
      obtain ⟨_, _, _, ⟨η₁, hη₁δ, hη₁x₁, ⟨s₁, hs₁ran, hx₁s₁, hys₁⟩, hmin₁'⟩,
        ⟨s₁', _, hx₁s₁', ξ₁, hξ₁γ, g₁, hg₁W, hξ₁g₁, hg₁inj, hyn₁, hmin₂'⟩⟩ := (hhmem y x₁ n₁).mp hz
      have hηeq : η₁ = η₀ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hδOrd.mem hη₁δ) (hδOrd.mem hη₀δ) with
          hlt | heq | hgt
        · exact (hmin₁ η₁ hlt x₁ hx₁a hη₁x₁ s₁ hs₁ran hx₁s₁ hys₁).elim
        · exact heq
        · exact (hmin₁' η₀ hgt x₀ hx₀a hη₀x₀ s₀ hs₀ran hx₀s₀ hys₀).elim
      have hxeq : x₁ = x₀ := (isFunction_of_isFunc hdFunc).2 η₀ x₁ x₀ (hηeq ▸ hη₁x₁) hη₀x₀
      subst hxeq
      have hs'eq : s₁' = s₀ := hFunc.2 x₁ s₁' s₀ hx₁s₁' hx₀s₀
      subst hs'eq
      have hξeq : ξ₁ = ξ₀ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁γ) (hγOrd.mem hξ₀γ) with
          hlt | heq | hgt
        · exact (hmin₂ ξ₁ hlt g₁ hg₁W hξ₁g₁ hg₁inj).elim
        · exact heq
        · exact (hmin₂' ξ₀ hgt g₀ hg₀W hξ₀g₀ hg₀inj).elim
      have hgeq : g₁ = g₀ := (isFunction_of_isFunc heFunc).2 ξ₀ g₁ g₀ (hξeq ▸ hξ₁g₁) hξ₀g₀
      subst hgeq
      rw [hn₀uniq n₁ hyn₁]
    refine ⟨hfunc, fun y₁ _ y₂ _ z hz h₁ h₂ => ?_⟩
    obtain ⟨x, _, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨_, _, _, _, ⟨s₁, _, hxs₁, ξ₁, hξ₁γ, g₁, hg₁W, hξ₁g₁, hg₁inj, hy₁n, hmin₁⟩⟩ :=
      (hhmem y₁ x n).mp h₁
    obtain ⟨_, _, _, _, ⟨s₂, _, hxs₂, ξ₂, hξ₂γ, g₂, hg₂W, hξ₂g₂, hg₂inj, hy₂n, hmin₂⟩⟩ :=
      (hhmem y₂ x n).mp h₂
    have hseq : s₁ = s₂ := hFunc.2 x s₁ s₂ hxs₁ hxs₂
    subst hseq
    have hξeq : ξ₁ = ξ₂ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁γ) (hγOrd.mem hξ₂γ) with hlt | heq | hgt
      · exact (hmin₂ ξ₁ hlt g₁ hg₁W hξ₁g₁ hg₁inj).elim
      · exact heq
      · exact (hmin₁ ξ₂ hgt g₂ hg₂W hξ₂g₂ hg₂inj).elim
    have hgeq : g₁ = g₂ := (isFunction_of_isFunc heFunc).2 ξ₂ g₁ g₂ (hξeq ▸ hξ₁g₁) hξ₂g₂
    subst hgeq
    have hy₁s : y₁ ∈ s₁ := (ZFSet.pair_mem_prod.mp (hg₁inj.1.1 hy₁n)).1
    have hy₂s : y₂ ∈ s₁ := (ZFSet.pair_mem_prod.mp (hg₁inj.1.1 hy₂n)).1
    exact hg₁inj.2 y₁ hy₁s y₂ hy₂s n hn hy₁n hy₂n
  exact hasInjectionIn_trans hUM (TransitiveModel.prod_mem ha hW) ha ⟨h, hhM, hInj⟩ hProd

/-- **A countable union of countable sets in `M` is countable in `M`.** -/
theorem isCountableIn_sUnion_of_isCountableIn {F : ZFSet.{u}}
    (hFM : F ∈ M) (hFc : IsCountableIn M F) (hmem : ∀ s ∈ F, IsCountableIn M s) :
    IsCountableIn M (ZFSet.sUnion F) := by
  rcases ZFSet.eq_empty_or_nonempty F with rfl | ⟨s₀, hs₀⟩
  · rw [ZFSet.sUnion_empty]
    exact isCountableIn_empty
  · obtain ⟨f, hfM, hfFunc, hfSurj⟩ :=
      hasSurjectionIn_of_hasInjectionIn hFM TransitiveModel.omega_mem hs₀ hFc
    have hran : ran f = F := by
      ext s
      rw [mem_ran]
      constructor
      · rintro ⟨n, hns⟩; exact (ZFSet.pair_mem_prod.mp (hfFunc.1 hns)).2
      · intro hs
        obtain ⟨n, _, hns⟩ := hfSurj s hs
        exact ⟨n, hns⟩
    rw [← hran]
    refine hasInjectionIn_sUnion_of_indexed_countable TransitiveModel.omega_mem
      hasInjectionIn_omega_prod_omega hfM (isFunction_of_isFunc hfFunc)
      (dom_eq_of_isFunc hfFunc) fun n hn => ?_
    exact hmem _ (apply_mem_codomain hfFunc hn)

theorem isCountableIn_singleton {x : ZFSet.{u}} (hx : x ∈ M) :
    IsCountableIn M ({x} : ZFSet.{u}) := by
  let f := ({ZFSet.pair x ∅} : ZFSet.{u})
  have hfM : f ∈ M := TransitiveModel.singleton_mem
    (TransitiveModel.pair_mem hx (TransitiveModel.empty_mem M))
  refine ⟨f, hfM, ⟨fun p hp => ?_, fun a ha => ?_⟩, fun a₁ _ a₂ _ _ _ h₁ h₂ => ?_⟩
  · rw [ZFSet.mem_singleton] at hp
    exact hp ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.omega_zero⟩
  · rw [ZFSet.mem_singleton] at ha
    subst ha
    refine ⟨∅, ZFSet.mem_singleton.mpr rfl, fun y hy => ?_⟩
    dsimp only [f] at hy
    rw [ZFSet.mem_singleton] at hy
    exact (ZFSet.pair_inj.mp hy).2
  · rw [ZFSet.mem_singleton] at h₁ h₂
    exact (ZFSet.pair_inj.mp h₁).1.trans (ZFSet.pair_inj.mp h₂).1.symm

theorem isCountableIn_upair {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) :
    IsCountableIn M ({x, y} : ZFSet.{u}) := by
  by_cases hxy : x = y
  · subst hxy
    simpa using isCountableIn_singleton hx
  · let f := ({ZFSet.pair x (zfNat 0), ZFSet.pair y (zfNat 1)} : ZFSet.{u})
    have hfM : f ∈ M := TransitiveModel.upair_mem
      (TransitiveModel.pair_mem hx
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 0)))
      (TransitiveModel.pair_mem hy
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)))
    have h01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h => by
      have := zfNat_injective h; omega
    refine ⟨f, hfM, ⟨fun p hp => ?_, fun a ha => ?_⟩, fun a₁ _ a₂ _ _ _ h₁ h₂ => ?_⟩
    · rcases ZFSet.mem_pair.mp hp with rfl | rfl
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (Or.inl rfl), zfNat_mem_omega 0⟩
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (Or.inr rfl), zfNat_mem_omega 1⟩
    · rcases ZFSet.mem_pair.mp ha with rfl | rfl
      · refine ⟨zfNat 0, ZFSet.mem_pair.mpr (Or.inl rfl), fun w hw => ?_⟩
        rcases ZFSet.mem_pair.mp hw with hp | hp
        · exact (ZFSet.pair_inj.mp hp).2
        · exact (hxy (ZFSet.pair_inj.mp hp).1).elim
      · refine ⟨zfNat 1, ZFSet.mem_pair.mpr (Or.inr rfl), fun w hw => ?_⟩
        rcases ZFSet.mem_pair.mp hw with hp | hp
        · exact (hxy (ZFSet.pair_inj.mp hp).1.symm).elim
        · exact (ZFSet.pair_inj.mp hp).2
    · rcases ZFSet.mem_pair.mp h₁ with hp₁ | hp₁ <;> rcases ZFSet.mem_pair.mp h₂ with hp₂ | hp₂
      · exact (ZFSet.pair_inj.mp hp₁).1.trans (ZFSet.pair_inj.mp hp₂).1.symm
      · exact (h01 ((ZFSet.pair_inj.mp hp₁).2.symm.trans (ZFSet.pair_inj.mp hp₂).2)).elim
      · exact (h01 ((ZFSet.pair_inj.mp hp₂).2.symm.trans (ZFSet.pair_inj.mp hp₁).2)).elim
      · exact (ZFSet.pair_inj.mp hp₁).1.trans (ZFSet.pair_inj.mp hp₂).1.symm

theorem isCountableIn_union {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hca : IsCountableIn M a) (hcb : IsCountableIn M b) :
    IsCountableIn M (a ∪ b) := by
  have heq : a ∪ b = ZFSet.sUnion ({a, b} : ZFSet.{u}) := by
    ext z; simp [ZFSet.mem_union]
  rw [heq]
  refine isCountableIn_sUnion_of_isCountableIn (TransitiveModel.upair_mem ha hb)
    (isCountableIn_upair ha hb) fun s hs => ?_
  rcases ZFSet.mem_pair.mp hs with rfl | rfl <;> assumption

theorem isCountableIn_insert {x a : ZFSet.{u}} (hx : x ∈ M) (ha : a ∈ M)
    (hca : IsCountableIn M a) : IsCountableIn M (insert x a) := by
  rw [ZFSet.insert_eq]
  exact isCountableIn_union (TransitiveModel.singleton_mem hx) ha (isCountableIn_singleton hx) hca

/-! ### Finite Sets and Definable Partial Function Spaces in `M` -/

theorem isFiniteIn_empty : IsFiniteIn M ∅ :=
  ⟨0, hasBijectionIn_refl (TransitiveModel.empty_mem M)⟩

theorem hasBijectionIn_insert_of_notMem {k : ℕ} {s x : ZFSet.{u}}
    (_hs : s ∈ M) (hx : x ∈ M) (hxns : x ∉ s) (hbij : HasBijectionIn M (zfNat.{u} k) s) :
    HasBijectionIn M (zfNat.{u} (k + 1)) (insert x s) := by
  obtain ⟨f, hfM, hfI, hfS⟩ := hbij
  have hkM : zfNat.{u} k ∈ M :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k)
  let g := insert (ZFSet.pair (zfNat.{u} k) x) f
  have hgM : g ∈ M := TransitiveModel.insert_mem (TransitiveModel.pair_mem hkM hx) hfM
  have hfunc : ZFSet.IsFunc (zfNat.{u} (k + 1)) (insert x s) g := by
    refine ⟨fun p hp => ?_, fun a ha => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hp with rfl | hpf
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
      · obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfI.1.1 hpf)
        exact ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_insert_iff.mpr (Or.inr hi), ZFSet.mem_insert_iff.mpr (Or.inr hy)⟩
    · rcases ZFSet.mem_insert_iff.mp ha with rfl | hak
      · refine ⟨x, ZFSet.mem_insert _ _, fun y hy => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy with hp | hpf
        · exact (ZFSet.pair_inj.mp hp).2
        · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hfI.1.1 hpf)).1).elim
      · obtain ⟨y, hay, hyuniq⟩ := hfI.1.2 a hak
        refine ⟨y, ZFSet.mem_insert_iff.mpr (Or.inr hay), fun y' hy' => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with hp | hpf
        · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hp).1 ▸ hak)).elim
        · exact hyuniq y' hpf
  refine ⟨g, hgM, ⟨hfunc, fun a₁ _ a₂ _ y _ h₁ h₂ => ?_⟩, hfunc, fun y hy => ?_⟩
  · rcases ZFSet.mem_insert_iff.mp h₁ with hp₁ | hf₁ <;>
      rcases ZFSet.mem_insert_iff.mp h₂ with hp₂ | hf₂
    · exact (ZFSet.pair_inj.mp hp₁).1.trans (ZFSet.pair_inj.mp hp₂).1.symm
    · have hys : y ∈ s := (ZFSet.pair_mem_prod.mp (hfI.1.1 hf₂)).2
      exact (hxns ((ZFSet.pair_inj.mp hp₁).2 ▸ hys)).elim
    · have hys : y ∈ s := (ZFSet.pair_mem_prod.mp (hfI.1.1 hf₁)).2
      exact (hxns ((ZFSet.pair_inj.mp hp₂).2 ▸ hys)).elim
    · have ha₁ := (ZFSet.pair_mem_prod.mp (hfI.1.1 hf₁)).1
      have ha₂ := (ZFSet.pair_mem_prod.mp (hfI.1.1 hf₂)).1
      have hys := (ZFSet.pair_mem_prod.mp (hfI.1.1 hf₁)).2
      exact hfI.2 a₁ ha₁ a₂ ha₂ y hys hf₁ hf₂
  · rcases ZFSet.mem_insert_iff.mp hy with rfl | hys
    · exact ⟨zfNat.{u} k, ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
    · obtain ⟨a, hak, hay⟩ := hfS.2 y hys
      exact ⟨a, ZFSet.mem_insert_iff.mpr (Or.inr hak), ZFSet.mem_insert_iff.mpr (Or.inr hay)⟩

theorem hasBijectionIn_sdiff_singleton {k : ℕ} {s x : ZFSet.{u}}
    (hs : s ∈ M) (hx : x ∈ s) (hbij : HasBijectionIn M (zfNat.{u} (k + 1)) s) :
    HasBijectionIn M (zfNat.{u} k) (s \ {x}) := by
  obtain ⟨f, hfM, hfI, hfS⟩ := hbij
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hxM : x ∈ M := hTrans hs hx
  have hkM : zfNat.{u} k ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega k)
  have hs'M : s \ {x} ∈ M := TransitiveModel.sdiff_mem hs (TransitiveModel.singleton_mem hxM)
  obtain ⟨j, hjk1, hjx⟩ := hfS.2 x hx
  have hjM : j ∈ M := hTrans (hTrans TransitiveModel.omega_mem (zfNat_mem_omega (k + 1))) hjk1
  obtain ⟨y, hky, _⟩ := hfI.1.2 (zfNat.{u} k) (ZFSet.mem_insert _ _)
  have hyM : y ∈ M := hTrans hs (ZFSet.pair_mem_prod.mp (hfI.1.1 hky)).2
  have hfn := isFunction_of_isFunc hfI.1
  -- Map `i ∈ zfNat k`: if `i = j` send to `y = f(k)`, else send to `f(i)`.
  let g := ZFSet.sep (fun p => ∃ i ∈ zfNat.{u} k, ∃ w ∈ s \ {x}, p = ZFSet.pair i w ∧
      ((i = j ∧ w = y) ∨ (i ≠ j ∧ ZFSet.pair i w ∈ f))) (ZFSet.prod (zfNat.{u} k) (s \ {x}))
  have hgM : g ∈ M := by
    have hP : Definable1 M (fun p => ∃ i ∈ zfNat.{u} k, ∃ w ∈ s \ {x}, p = ZFSet.pair i w ∧
        ((i = j ∧ w = y) ∨ (i ≠ j ∧ ZFSet.pair i w ∈ f))) :=
      ((Delta0Pred.bex_const hTrans hkM
        (Delta0Pred.bex_const hTrans hs'M
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            ((((Delta0Pred.eq hNe 2 0).spec hjM).and ((Delta0Pred.eq hNe 1 0).spec hyM)).or
              (((Delta0Pred.eq hNe 2 0).spec hjM).not.and
                (Delta0Pred.pair_mem_const hTrans hNe hfM 1 0)))))).toDefinable).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hkM hs'M)
  have hgmem : ∀ i w, ZFSet.pair i w ∈ g ↔ i ∈ zfNat.{u} k ∧ w ∈ s \ {x} ∧
      ((i = j ∧ w = y) ∨ (i ≠ j ∧ ZFSet.pair i w ∈ f)) := by
    intro i w
    simp only [g, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hi, hw⟩, i', _, w', _, hp, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hi, hw, h⟩
    · rintro ⟨hi, hw, h⟩; exact ⟨⟨hi, hw⟩, i, hi, w, hw, rfl, h⟩
  have hys' : j ≠ zfNat.{u} k → y ∈ s \ {x} := by
    intro hjne
    refine ZFSet.mem_sdiff.mpr ⟨(ZFSet.pair_mem_prod.mp (hfI.1.1 hky)).2, fun hyx => ?_⟩
    rw [ZFSet.mem_singleton] at hyx
    exact hjne (hfI.2 j hjk1 (zfNat.{u} k) (ZFSet.mem_insert _ _) x hx hjx (hyx ▸ hky))
  have hfunc : ZFSet.IsFunc (zfNat.{u} k) (s \ {x}) g := by
    refine ⟨ZFSet.sep_subset, fun i hi => ?_⟩
    by_cases hij : i = j
    · subst hij
      have hjne : i ≠ zfNat.{u} k := fun heq => ZFSet.mem_irrefl _ (heq ▸ hi)
      refine ⟨y, (hgmem _ _).mpr ⟨hi, hys' hjne, Or.inl ⟨rfl, rfl⟩⟩, fun w hw => ?_⟩
      obtain ⟨_, _, ⟨_, rfl⟩ | ⟨hne, _⟩⟩ := (hgmem _ _).mp hw
      · rfl
      · exact (hne rfl).elim
    · obtain ⟨w, hiw, hwuniq⟩ := hfI.1.2 i (ZFSet.mem_insert_iff.mpr (Or.inr hi))
      have hws' : w ∈ s \ {x} := by
        refine ZFSet.mem_sdiff.mpr ⟨(ZFSet.pair_mem_prod.mp (hfI.1.1 hiw)).2, fun hwx => ?_⟩
        rw [ZFSet.mem_singleton] at hwx
        exact hij (hfI.2 i (ZFSet.mem_insert_iff.mpr (Or.inr hi)) j hjk1 x hx (hwx ▸ hiw) hjx)
      refine ⟨w, (hgmem _ _).mpr ⟨hi, hws', Or.inr ⟨hij, hiw⟩⟩, fun w' hw' => ?_⟩
      obtain ⟨_, _, ⟨heq, _⟩ | ⟨_, hiw'⟩⟩ := (hgmem _ _).mp hw'
      · exact (hij heq).elim
      · exact hwuniq w' hiw'
  refine ⟨g, hgM, ⟨hfunc, fun i₁ hi₁ i₂ hi₂ w hw h₁ h₂ => ?_⟩, hfunc, fun w hw => ?_⟩
  · have hws : w ∈ s := (ZFSet.mem_sdiff.mp hw).1
    obtain ⟨_, _, ⟨rfl, hyw₁⟩ | ⟨hne₁, hf₁⟩⟩ := (hgmem _ _).mp h₁ <;>
      obtain ⟨_, _, ⟨rfl, hyw₂⟩ | ⟨hne₂, hf₂⟩⟩ := (hgmem _ _).mp h₂
    · rfl
    · have := hfI.2 (zfNat.{u} k) (ZFSet.mem_insert _ _) i₂
        (ZFSet.mem_insert_iff.mpr (Or.inr hi₂)) w hws (hyw₁ ▸ hky) hf₂
      exact (ZFSet.mem_irrefl _ (this ▸ hi₂)).elim
    · have := hfI.2 i₁ (ZFSet.mem_insert_iff.mpr (Or.inr hi₁)) (zfNat.{u} k)
        (ZFSet.mem_insert _ _) w hws hf₁ (hyw₂ ▸ hky)
      exact (ZFSet.mem_irrefl _ (this.symm ▸ hi₁)).elim
    · exact hfI.2 i₁ (ZFSet.mem_insert_iff.mpr (Or.inr hi₁)) i₂
        (ZFSet.mem_insert_iff.mpr (Or.inr hi₂)) w hws hf₁ hf₂
  · obtain ⟨hws, hwx⟩ := ZFSet.mem_sdiff.mp hw
    rw [ZFSet.mem_singleton] at hwx
    obtain ⟨i, hik1, hiw⟩ := hfS.2 w hws
    have hij : i ≠ j := fun heq => hwx (hfn.2 i w x hiw (heq ▸ hjx))
    rcases ZFSet.mem_insert_iff.mp hik1 with rfl | hik
    · have hwy : w = y := hfn.2 (zfNat.{u} k) w y hiw hky
      subst hwy
      have hjk : j ∈ zfNat.{u} k := by
        rcases ZFSet.mem_insert_iff.mp hjk1 with heq | h
        · exact (hij heq.symm).elim
        · exact h
      exact ⟨j, hjk, (hgmem _ _).mpr ⟨hjk, hw, Or.inl ⟨rfl, rfl⟩⟩⟩
    · exact ⟨i, hik, (hgmem _ _).mpr ⟨hik, hw, Or.inr ⟨hij, hiw⟩⟩⟩

theorem isFiniteIn_insert {x a : ZFSet.{u}} (hx : x ∈ M) (ha : a ∈ M)
    (hfin : IsFiniteIn M a) : IsFiniteIn M (insert x a) := by
  by_cases hxa : x ∈ a
  · have : insert x a = a := by ext z; simp [ZFSet.mem_insert_iff]; aesop
    rwa [this]
  · obtain ⟨k, hbij⟩ := hfin
    exact ⟨k + 1, hasBijectionIn_insert_of_notMem ha hx hxa hbij⟩

theorem isFiniteIn_of_subset {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hsub : a ⊆ b) (hfin : IsFiniteIn M b) : IsFiniteIn M a := by
  obtain ⟨n, hbij⟩ := hfin
  induction n generalizing a b with
  | zero =>
    have hb0 : b = ∅ := by
      ext y; simp only [ZFSet.notMem_empty, iff_false]
      intro hy
      obtain ⟨_, _, _, hfS⟩ := hbij
      obtain ⟨x, hx, _⟩ := hfS.2 y hy
      exact ZFSet.notMem_empty _ hx
    have ha0 : a = ∅ := by
      ext y; simp only [ZFSet.notMem_empty, iff_false]
      exact fun hy => ZFSet.notMem_empty _ (hb0 ▸ hsub hy)
    rw [ha0]; exact isFiniteIn_empty
  | succ k ih =>
    rcases ZFSet.eq_empty_or_nonempty a with rfl | ⟨x, hxa⟩
    · exact isFiniteIn_empty
    · have hxb : x ∈ b := hsub hxa
      have hxM : x ∈ M := TransitiveModel.trans ha hxa
      have ha'M : a \ {x} ∈ M := TransitiveModel.sdiff_mem ha (TransitiveModel.singleton_mem hxM)
      have hb'M : b \ {x} ∈ M := TransitiveModel.sdiff_mem hb (TransitiveModel.singleton_mem hxM)
      have hsub' : a \ {x} ⊆ b \ {x} := fun z hz => by
        obtain ⟨hza, hzx⟩ := ZFSet.mem_sdiff.mp hz
        exact ZFSet.mem_sdiff.mpr ⟨hsub hza, hzx⟩
      have hfin' := ih ha'M hb'M hsub' (hasBijectionIn_sdiff_singleton hb hxb hbij)
      have heq : a = insert x (a \ {x}) := by
        ext z
        rw [ZFSet.mem_insert_iff, ZFSet.mem_sdiff, ZFSet.mem_singleton]
        exact ⟨fun hz => by
            by_cases h : z = x
            · exact Or.inl h
            · exact Or.inr ⟨hz, h⟩,
          fun h => h.elim (· ▸ hxa) And.left⟩
      rw [heq]
      exact isFiniteIn_insert hxM ha'M hfin'

theorem isFiniteIn_union {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hfa : IsFiniteIn M a) (hfb : IsFiniteIn M b) : IsFiniteIn M (a ∪ b) := by
  obtain ⟨n, hbij⟩ := hfb
  induction n generalizing b with
  | zero =>
    have hb0 : b = ∅ := by
      ext y; simp only [ZFSet.notMem_empty, iff_false]
      intro hy; obtain ⟨_, _, _, hfS⟩ := hbij
      obtain ⟨x, hx, _⟩ := hfS.2 y hy; exact ZFSet.notMem_empty _ hx
    have : a ∪ ∅ = a := by ext z; simp
    rw [hb0, this]; exact hfa
  | succ k ih =>
    obtain ⟨f, hfM, hfI, hfS⟩ := hbij
    obtain ⟨x, hkx, _⟩ := hfS.1.2 (zfNat.{u} k) (ZFSet.mem_insert _ _)
    have hxb : x ∈ b := (ZFSet.pair_mem_prod.mp (hfS.1.1 hkx)).2
    have hxM : x ∈ M := TransitiveModel.trans hb hxb
    have hb'M : b \ {x} ∈ M := TransitiveModel.sdiff_mem hb (TransitiveModel.singleton_mem hxM)
    have hfin' := ih hb'M (hasBijectionIn_sdiff_singleton hb hxb ⟨f, hfM, hfI, hfS⟩)
    have heq : a ∪ b = insert x (a ∪ (b \ {x})) := by
      ext z
      rw [ZFSet.mem_union, ZFSet.mem_insert_iff, ZFSet.mem_union, ZFSet.mem_sdiff,
        ZFSet.mem_singleton]
      by_cases hzx : z = x
      · subst hzx; exact ⟨fun _ => Or.inl rfl, fun _ => Or.inr hxb⟩
      · simp [hzx]
    rw [heq]
    exact isFiniteIn_insert hxM (TransitiveModel.union_mem ha hb'M) hfin'

theorem definable1_isCountableIn : Definable1 M (IsCountableIn M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hD : DefinablePred M (fun ρ => ∃ f ∈ M, IsInjection (ρ 0) ZFSet.omega f) :=
    DefinablePred.ex ((Delta0Pred.isInjection hTrans hNe 2 0 1).spec hW).toDefinable
  exact hD.of_iff fun _ _ => Iff.rfl

theorem definable1_isFiniteIn : Definable1 M (IsFiniteIn M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hD : DefinablePred M (fun ρ =>
      ∃ n ∈ ZFSet.omega, ∃ f ∈ M, IsBijection n (ρ 0) f) :=
    DefinablePred.bex_const hTrans hW
      (DefinablePred.ex (Delta0Pred.isBijection hTrans hNe 1 2 0).toDefinable)
  refine hD.of_iff fun ρ _ => ?_
  unfold IsFiniteIn HasBijectionIn
  constructor
  · rintro ⟨n, hn, f, hfM, hbij⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨k, f, hfM, hbij⟩
  · rintro ⟨k, f, hfM, hbij⟩
    exact ⟨zfNat.{u} k, zfNat_mem_omega k, f, hfM, hbij⟩

/-- The set of finite partial functions from `a` to `b` inside `M`. -/
def finPartialFunsIn (M : Set ZFSet.{u}) [TransitiveModel M] (a b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun f => IsFunction f ∧ IsFiniteIn M (dom f))
    (TransitiveModel.powersetIn M (ZFSet.prod a b))

theorem mem_finPartialFunsIn {a b f : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    f ∈ finPartialFunsIn M a b ↔
      f ∈ M ∧ f ⊆ ZFSet.prod a b ∧ IsFunction f ∧ IsFiniteIn M (dom f) := by
  unfold finPartialFunsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem ha hb)]
  tauto

theorem finPartialFunsIn_mem {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    finPartialFunsIn M a b ∈ M := by
  unfold finPartialFunsIn
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hP : Definable1 M (fun f => IsFunction f ∧ ∃ d ∈ M, d = dom f ∧ IsFiniteIn M d) :=
    (Delta0Pred.isFunction hTrans hNe 0).toDefinable.and
      (DefinablePred.ex ((Delta0Pred.isDom hTrans hNe 1 0).toDefinable.and
        (definable1_isFiniteIn (M := M))))
  have hP' : Definable1 M (fun f => IsFunction f ∧ IsFiniteIn M (dom f)) := by
    refine hP.of_iff fun ρ hρ => and_congr_right fun _ => ?_
    exact ⟨fun ⟨_, _, rfl, h⟩ => h, fun h => ⟨dom (ρ 0), dom_mem (hρ 0), rfl, h⟩⟩
  exact TransitiveModel.sep_mem_of_definable hP'
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem ha hb))

/-- The set of countable partial functions from `a` to `b` inside `M`. -/
def cntPartialFunsIn (M : Set ZFSet.{u}) [TransitiveModel M] (a b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun f => IsFunction f ∧ IsCountableIn M (dom f))
    (TransitiveModel.powersetIn M (ZFSet.prod a b))

theorem mem_cntPartialFunsIn {a b f : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    f ∈ cntPartialFunsIn M a b ↔
      f ∈ M ∧ f ⊆ ZFSet.prod a b ∧ IsFunction f ∧ IsCountableIn M (dom f) := by
  unfold cntPartialFunsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem ha hb)]
  tauto

theorem cntPartialFunsIn_mem {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    cntPartialFunsIn M a b ∈ M := by
  unfold cntPartialFunsIn
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hP : Definable1 M (fun f => IsFunction f ∧ ∃ d ∈ M, d = dom f ∧ IsCountableIn M d) :=
    (Delta0Pred.isFunction hTrans hNe 0).toDefinable.and
      (DefinablePred.ex ((Delta0Pred.isDom hTrans hNe 1 0).toDefinable.and
        (definable1_isCountableIn (M := M))))
  have hP' : Definable1 M (fun f => IsFunction f ∧ IsCountableIn M (dom f)) := by
    refine hP.of_iff fun ρ hρ => and_congr_right fun _ => ?_
    exact ⟨fun ⟨_, _, rfl, h⟩ => h, fun h => ⟨dom (ρ 0), dom_mem (hρ 0), rfl, h⟩⟩
  exact TransitiveModel.sep_mem_of_definable hP'
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem ha hb))

/-! ### The `Δ`-System Lemma inside `TransitiveModel M` -/

/-- Step function for constructing an uncountable pairwise-disjoint subfamily by `wfRec` on
`ω₁^M`: given a surjection `e : γ ↠ A`, at each step pick `e(ξ)` for the least `ξ ∈ γ` disjoint
from `⋃₀ (ran r)`. -/
private def disjStep (γ e : ZFSet.{u}) (_ r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  let U := ZFSet.sUnion (ran r)
  if h : ∃ ξ ∈ γ, (apply e ξ) ∩ U = ∅ then
    let S : Set Ordinal.{u} := { α | ∃ ξ ∈ γ, α = ξ.rank ∧ (apply e ξ) ∩ U = ∅ }
    have hSne : S.Nonempty := by
      obtain ⟨ξ, hξ, hdisj⟩ := h
      exact ⟨ξ.rank, ξ, hξ, rfl, hdisj⟩
    apply e (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet
  else ∅

private theorem disjStep_eq_iff {γ e x r y : ZFSet.{u}}
    (hγOrd : ZFSet.IsOrdinal γ) (heFunc : IsFunction e) (heDom : dom e = γ) :
    y = disjStep γ e x r ↔
      (∃ ξ ∈ γ, ZFSet.pair ξ y ∈ e ∧
        (∀ z ∈ y, ∀ t ∈ ran r, z ∉ t) ∧
        ∀ η ∈ ξ, ∀ w ∈ ran e, ZFSet.pair η w ∈ e → ∃ z ∈ w, ∃ t ∈ ran r, z ∈ t) ∨
      ((∀ ξ ∈ γ, ∀ w ∈ ran e, ZFSet.pair ξ w ∈ e → ∃ z ∈ w, ∃ t ∈ ran r, z ∈ t) ∧ y = ∅) := by
  have hdisj_iff : ∀ w, w ∩ ZFSet.sUnion (ran r) = ∅ ↔ ∀ z ∈ w, ∀ t ∈ ran r, z ∉ t := by
    intro w
    constructor
    · intro h z hzw t htr hzt
      have : z ∈ w ∩ ZFSet.sUnion (ran r) :=
        ZFSet.mem_inter.mpr ⟨hzw, ZFSet.mem_sUnion.mpr ⟨t, htr, hzt⟩⟩
      exact ZFSet.notMem_empty _ (h ▸ this)
    · intro h
      ext z
      simp only [ZFSet.mem_inter, ZFSet.mem_sUnion, ZFSet.notMem_empty, iff_false, not_and,
        not_exists]
      exact fun hzw t htr hzt => h z hzw t htr hzt
  unfold disjStep
  dsimp only
  split_ifs with h
  · let S : Set Ordinal.{u} :=
      { α | ∃ ξ ∈ γ, α = ξ.rank ∧ (apply e ξ) ∩ ZFSet.sUnion (ran r) = ∅ }
    have hSne : S.Nonempty := by
      obtain ⟨ξ, hξ, hd⟩ := h; exact ⟨ξ.rank, ξ, hξ, rfl, hd⟩
    let α₀ := WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne
    obtain ⟨ξ₀, hξ₀γ, hξ₀r, hξ₀d⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hα₀eq : α₀.toZFSet = ξ₀ := by
      dsimp only [α₀]
      rw [hξ₀r, (hγOrd.mem hξ₀γ).toZFSet_rank_eq]
    have hξ₀pair : ZFSet.pair ξ₀ (apply e ξ₀) ∈ e := pair_apply_mem heFunc (heDom ▸ hξ₀γ)
    have hmin : ∀ η ∈ ξ₀, ∀ w ∈ ran e, ZFSet.pair η w ∈ e → ∃ z ∈ w, ∃ t ∈ ran r, z ∈ t := by
      intro η hη w _ hηw
      have hηγ : η ∈ γ := hγOrd.isTransitive.mem_trans hη hξ₀γ
      by_contra hno
      push Not at hno
      have hd : apply e η ∩ ZFSet.sUnion (ran r) = ∅ := by
        rw [apply_eq_of_mem heFunc hηw]
        exact (hdisj_iff w).mpr hno
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hηγ, rfl, hd⟩ (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
    constructor
    · intro hy
      left
      rw [hy, hα₀eq]
      exact ⟨ξ₀, hξ₀γ, hξ₀pair, (hdisj_iff _).mp hξ₀d, hmin⟩
    · rintro (⟨ξ, hξγ, hξy, hξd, hξmin⟩ | ⟨hnone, _⟩)
      · have hξeq : ξ = ξ₀ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξγ) (hγOrd.mem hξ₀γ) with
            hlt | heq | hgt
          · obtain ⟨z, hzy, t, htr, hzt⟩ := hmin ξ hlt y (mem_ran.mpr ⟨ξ, hξy⟩) hξy
            exact (hξd z hzy t htr hzt).elim
          · exact heq
          · obtain ⟨z, hzy, t, htr, hzt⟩ :=
              hξmin ξ₀ hgt (apply e ξ₀) (mem_ran.mpr ⟨ξ₀, hξ₀pair⟩) hξ₀pair
            exact ((hdisj_iff _).mp hξ₀d z hzy t htr hzt).elim
        rw [hα₀eq, ← hξeq]
        exact (apply_eq_of_mem heFunc hξy).symm
      · exfalso
        obtain ⟨z, hzy, t, htr, hzt⟩ :=
          hnone ξ₀ hξ₀γ (apply e ξ₀) (mem_ran.mpr ⟨ξ₀, hξ₀pair⟩) hξ₀pair
        exact ((hdisj_iff _).mp hξ₀d z hzy t htr hzt).elim
  · constructor
    · intro hy
      right
      refine ⟨fun ξ hξγ w _ hξw => ?_, hy⟩
      by_contra hno
      push Not at hno
      apply h
      refine ⟨ξ, hξγ, ?_⟩
      rw [apply_eq_of_mem heFunc hξw]
      exact (hdisj_iff w).mpr hno
    · rintro (⟨ξ, hξγ, hξy, hξd, _⟩ | ⟨_, hy⟩)
      · exfalso
        apply h
        refine ⟨ξ, hξγ, ?_⟩
        rw [apply_eq_of_mem heFunc hξy]
        exact (hdisj_iff y).mpr hξd
      · exact hy

private theorem definable3_disjStep {γ e : ZFSet.{u}}
    (hγM : γ ∈ M) (hγOrd : ZFSet.IsOrdinal γ)
    (heM : e ∈ M) (heFunc : IsFunction e) (heDom : dom e = γ) :
    Definable3 M (fun x r y => y = disjStep γ e x r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have heRanM : ran e ∈ M := ran_mem heM
  -- `∃ R ∈ M, R = ran r ∧ (...)` where `R = ran r` is definable!
  have hIsRan : Definable2 M (fun r R => R = ran r) := by
    have h1 : Delta0Pred M (fun ρ =>
        ∀ b ∈ ρ 1, ∃ p ∈ ρ 0, ∃ u ∈ p, ∃ a ∈ u, p = ZFSet.pair a b) :=
      Delta0Pred.ball hTrans 1
        (Delta0Pred.bex hTrans 1
          (Delta0Pred.bex hTrans 0
            (Delta0Pred.bex hTrans 0 (Delta0Pred.isPair hTrans hNe 0 3 2))))
    have h2 : Delta0Pred M (fun ρ =>
        ∀ p ∈ ρ 0, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ b ∈ v, p = ZFSet.pair a b → b ∈ ρ 1) :=
      Delta0Pred.ball hTrans 0
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.ball hTrans 0
            (Delta0Pred.ball hTrans 2
              (Delta0Pred.ball hTrans 0
                ((Delta0Pred.isPair hTrans hNe 2 0 4).imp (Delta0Pred.mem hNe 0 6))))))
    refine (h1.and h2).toDefinable.of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hfwd, hbwd⟩
      ext b
      rw [mem_ran]
      constructor
      · intro hb
        obtain ⟨p, hp, _, _, a, _, rfl⟩ := hfwd b hb
        exact ⟨a, hp⟩
      · rintro ⟨a, ha⟩
        exact hbwd (ZFSet.pair a b) ha {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
          (ZFSet.mem_singleton.mpr rfl) {a, b} (ZFSet.mem_pair.mpr (Or.inr rfl)) b
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl
    · intro heq
      refine ⟨fun b hb => ?_, fun p hp _ _ a _ _ _ b _ hpeq => ?_⟩
      · rw [heq, mem_ran] at hb
        obtain ⟨a, ha⟩ := hb
        exact ⟨ZFSet.pair a b, ha, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
          ZFSet.mem_singleton.mpr rfl, rfl⟩
      · rw [heq, mem_ran]; exact ⟨a, hpeq ▸ hp⟩
  -- Inside `∃ R ∈ M, R = ran (ρ 1) ∧ ...`: env has `0 = R, 1 = x, 2 = r, 3 = y`.
  have hBranch1 : Delta0Pred M (fun ρ =>
      ∃ ξ ∈ γ, ZFSet.pair ξ (ρ 3) ∈ e ∧
        (∀ z ∈ ρ 3, ∀ t ∈ ρ 0, z ∉ t) ∧
        ∀ η ∈ ξ, ∀ w ∈ ran e, ZFSet.pair η w ∈ e → ∃ z ∈ w, ∃ t ∈ ρ 0, z ∈ t) :=
    Delta0Pred.bex_const hTrans hγM
      ((Delta0Pred.pair_mem_const hTrans hNe heM 0 4).and
        ((Delta0Pred.ball hTrans 4
          (Delta0Pred.ball hTrans 2 (Delta0Pred.mem hNe 1 0).not)).and
          (Delta0Pred.ball hTrans 0
            (Delta0Pred.ball_const hTrans heRanM
              ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).imp
                (Delta0Pred.bex hTrans 0
                  (Delta0Pred.bex hTrans 4 (Delta0Pred.mem hNe 1 0))))))))
  have hBranch2 : Delta0Pred M (fun ρ =>
      (∀ ξ ∈ γ, ∀ w ∈ ran e, ZFSet.pair ξ w ∈ e → ∃ z ∈ w, ∃ t ∈ ρ 0, z ∈ t) ∧ ρ 3 = ∅) :=
    (Delta0Pred.ball_const hTrans hγM
      (Delta0Pred.ball_const hTrans heRanM
        ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).imp
          (Delta0Pred.bex hTrans 0
            (Delta0Pred.bex hTrans 3 (Delta0Pred.mem hNe 1 0)))))).and
      (Delta0Pred.isEmpty hTrans hNe 3)
  have hFull : DefinablePred M (fun ρ =>
      ∃ R ∈ M, R = ran (ρ 1) ∧
        ((∃ ξ ∈ γ, ZFSet.pair ξ (ρ 2) ∈ e ∧
          (∀ z ∈ ρ 2, ∀ t ∈ R, z ∉ t) ∧
          ∀ η ∈ ξ, ∀ w ∈ ran e, ZFSet.pair η w ∈ e → ∃ z ∈ w, ∃ t ∈ R, z ∈ t) ∨
        ((∀ ξ ∈ γ, ∀ w ∈ ran e, ZFSet.pair ξ w ∈ e → ∃ z ∈ w, ∃ t ∈ R, z ∈ t) ∧ ρ 2 = ∅))) :=
    DefinablePred.ex
      ((hIsRan.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and (hBranch1.or hBranch2).toDefinable)
  refine hFull.of_iff fun ρ hρ => ?_
  dsimp only
  rw [disjStep_eq_iff hγOrd heFunc heDom]
  constructor
  · rintro ⟨R, _, rfl, h⟩; exact h
  · intro h; exact ⟨ran (ρ 1), ran_mem (hρ 1), rfl, h⟩

private theorem sep_mem_elem_mem {x A : ZFSet.{u}} (hx : x ∈ M) (hA : A ∈ M) :
    ZFSet.sep (fun s => x ∈ s) A ∈ M := by
  have hP : Definable1 M (fun s => x ∈ s) :=
    ((Delta0Pred.mem (TransitiveModel.nonempty (M := M)) 0 1).spec hx).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hP hA

private theorem sep_inter_nonempty_mem {U A : ZFSet.{u}} (hUM : U ∈ M) (hAM : A ∈ M) :
    ZFSet.sep (fun s => s ∩ U ≠ ∅) A ∈ M := by
  have hP : Definable1 M (fun s => ∃ z ∈ s, z ∈ U) :=
    (Delta0Pred.bex (TransitiveModel.trans (M := M)) 0 (Delta0Pred.mem_const hUM 0)).toDefinable
  have hP' : Definable1 M (fun s => s ∩ U ≠ ∅) := hP.of_iff fun ρ _ => by
    constructor
    · rintro ⟨z, hzs, hzU⟩ h0
      exact ZFSet.notMem_empty _ (h0 ▸ ZFSet.mem_inter.mpr ⟨hzs, hzU⟩)
    · intro hne
      rcases ZFSet.eq_empty_or_nonempty (ρ 0 ∩ U) with h0 | ⟨z, hz⟩
      · exact (hne h0).elim
      · exact ⟨z, (ZFSet.mem_inter.mp hz).1, (ZFSet.mem_inter.mp hz).2⟩
  exact TransitiveModel.sep_mem_of_definable hP' hAM

private theorem bad_countable_of_low {A U : ZFSet.{u}}
    (hAM : A ∈ M) (hUM : U ∈ M) (hUcnt : IsCountableIn M U)
    (hLowU : ∀ x ∈ U, IsCountableIn M (ZFSet.sep (fun s => x ∈ s) A)) :
    IsCountableIn M (ZFSet.sep (fun s => s ∩ U ≠ ∅) A) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let Q : ZFSet.{u} → ZFSet.{u} → Prop := fun x B => B = ZFSet.sep (fun s => x ∈ s) A
  have hQDef : Definable2 M Q := by
    have h1 : Delta0Pred M (fun ρ =>
        (∀ s ∈ ρ 1, s ∈ A ∧ ρ 0 ∈ s) ∧ (∀ s ∈ A, ρ 0 ∈ s → s ∈ ρ 1)) :=
      (Delta0Pred.ball hTrans 1 ((Delta0Pred.mem_const hAM 0).and (Delta0Pred.mem hNe 1 0))).and
        (Delta0Pred.ball_const hTrans hAM
          ((Delta0Pred.mem hNe 1 0).imp (Delta0Pred.mem hNe 0 2)))
    refine h1.toDefinable.of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hf, hb⟩; ext s; rw [ZFSet.mem_sep]; exact ⟨hf s, fun ⟨h1, h2⟩ => hb s h1 h2⟩
    · intro heq; rw [heq]
      exact ⟨fun s hs => ZFSet.mem_sep.mp hs, fun s h1 h2 => ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩
  have hfun : ∀ x ∈ U, ∃! B, B ∈ M ∧ Q x B := fun x hx =>
    ⟨ZFSet.sep (fun s => x ∈ s) A, ⟨sep_mem_elem_mem (hTrans hUM hx) hAM, rfl⟩, fun _ ⟨_, h⟩ => h⟩
  obtain ⟨Fam, hFamM, hFam⟩ := TransitiveModel.replacement_of_definable hQDef hUM hfun
  have hFamCnt : IsCountableIn M Fam := by
    obtain ⟨g, hgM, hgFn, hgdom, hgapp⟩ :=
      mkFuncIn_mem hUM (fun x hx => sep_mem_elem_mem (hTrans hUM hx) hAM) hQDef
    have hsurj : HasSurjectionIn M U Fam := by
      refine ⟨g, hgM, ⟨fun p hp => ?_, fun x hx => ?_⟩, fun B hB => ?_⟩
      · obtain ⟨x, w, rfl⟩ := hgFn.1 p hp
        have hxU : x ∈ U := hgdom ▸ mem_dom.mpr ⟨w, hp⟩
        have hw : w = ZFSet.sep (fun s => x ∈ s) A :=
          (apply_eq_of_mem hgFn hp).symm.trans (hgapp x hxU)
        exact ZFSet.pair_mem_prod.mpr
          ⟨hxU, (hFam w).mpr ⟨hw ▸ sep_mem_elem_mem (hTrans hUM hxU) hAM, x, hxU, hw⟩⟩
      · obtain ⟨w, hw⟩ := mem_dom.mp (hgdom.symm ▸ hx)
        exact ⟨w, hw, fun w' hw' => hgFn.2 x w' w hw' hw⟩
      · obtain ⟨_, x, hxU, rfl⟩ := (hFam B).mp hB
        exact ⟨x, hxU, hgapp x hxU ▸ pair_apply_mem hgFn (hgdom ▸ hxU)⟩
    exact isCountableIn_of_hasSurjectionIn hFamM hUM hsurj hUcnt
  have hUnionCnt : IsCountableIn M (ZFSet.sUnion Fam) := by
    refine isCountableIn_sUnion_of_isCountableIn hFamM hFamCnt fun B hB => ?_
    obtain ⟨_, x, hxU, rfl⟩ := (hFam B).mp hB
    exact hLowU x hxU
  refine isCountableIn_of_subset (sep_inter_nonempty_mem hUM hAM) (TransitiveModel.sUnion_mem hFamM)
    (fun s hs => ?_) hUnionCnt
  obtain ⟨hsA, hne⟩ := ZFSet.mem_sep.mp hs
  rcases ZFSet.eq_empty_or_nonempty (s ∩ U) with h0 | ⟨x, hx⟩
  · exact (hne h0).elim
  · obtain ⟨hxs, hxU⟩ := ZFSet.mem_inter.mp hx
    exact ZFSet.mem_sUnion.mpr ⟨ZFSet.sep (fun t => x ∈ t) A,
      (hFam _).mpr ⟨sep_mem_elem_mem (hTrans hUM hxU) hAM, x, hxU, rfl⟩,
      ZFSet.mem_sep.mpr ⟨hsA, hxs⟩⟩

private theorem delta_system_disjoint_case {A : ZFSet.{u}}
    (hAM : A ∈ M) (hUnc : ¬ IsCountableIn M A)
    (hFin : ∀ s ∈ A, IsFiniteIn M s) (hNeA : ∀ s ∈ A, s ≠ ∅)
    (hLow : ∀ x ∈ ZFSet.sUnion A, IsCountableIn M (ZFSet.sep (fun s => x ∈ s) A)) :
    ∃ B ∈ M, B ⊆ A ∧ ¬ IsCountableIn M B ∧ ∀ x ∈ B, ∀ y ∈ B, x ≠ y → x ∩ y = ∅ := by
  have hTrans := TransitiveModel.trans (M := M)
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hAM
  have heFn := isFunction_of_isFunc heFunc
  have heDom := dom_eq_of_isFunc heFunc
  have hStepDef := definable3_disjStep hγM hγOrd heM heFn heDom
  have hStepMem : ∀ x ∈ M, ∀ r ∈ M, disjStep γ e x r ∈ M := by
    intro x _ r _
    unfold disjStep
    dsimp only
    split_ifs with h
    · exact apply_mem heM (hTrans hγM (by
        let S : Set Ordinal.{u} :=
          { α | ∃ ξ ∈ γ, α = ξ.rank ∧ (apply e ξ) ∩ ZFSet.sUnion (ran r) = ∅ }
        have hSne : S.Nonempty := let ⟨ξ, hξ, hd⟩ := h; ⟨ξ.rank, ξ, hξ, rfl, hd⟩
        obtain ⟨ξ₀, hξ₀γ, hξ₀r, _⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
        rwa [hξ₀r, (hγOrd.mem hξ₀γ).toZFSet_rank_eq]))
    · exact TransitiveModel.empty_mem M
  -- Define `F : ω₁^M → A` via `wfRec (disjStep γ e)` and build its graph in `M`.
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ :=
    mkFuncIn_mem (aleph1In_mem (M := M))
      (fun α hα => wfRec_mem hStepMem hStepDef (hTrans aleph1In_mem hα))
      (wfRec_definable hStepMem hStepDef)
  -- Show by induction on `α ∈ ω₁^M` that `apply F α ∈ A` is disjoint from earlier values.
  have hFgood : ∀ α ∈ aleph1In M, apply F α ∈ A ∧ ∀ β ∈ α, apply F α ∩ apply F β = ∅ := by
    intro α hα
    induction α using ZFSet.inductionOn with
    | h α ih =>
      have hαM : α ∈ M := hTrans aleph1In_mem hα
      let r := restrict F α
      have hrM : r ∈ M := restrict_mem hFM hαM
      have hrFn : IsFunction r := isFunction_restrict hFFn
      have hrdom : dom r = α := by
        rw [dom_restrict, hFdom]
        ext z
        rw [ZFSet.mem_inter]
        exact ⟨And.right, fun hz => ⟨isOrdinal_aleph1In.isTransitive.mem_trans hz hα, hz⟩⟩
      have hreq : r = wfRecGraph (disjStep γ e) α := by
        ext p
        rw [mem_restrict, mem_wfRecGraph]
        constructor
        · rintro ⟨hpF, β, hβα, w, rfl⟩
          have hβ1 : β ∈ aleph1In M := isOrdinal_aleph1In.isTransitive.mem_trans hβα hα
          have hw : w = apply F β := (apply_eq_of_mem hFFn hpF).symm
          rw [hw, hFapp β hβ1]
          exact ⟨β, hβα, rfl⟩
        · rintro ⟨β, hβα, rfl⟩
          have hβ1 : β ∈ aleph1In M := isOrdinal_aleph1In.isTransitive.mem_trans hβα hα
          rw [← hFapp β hβ1]
          exact ⟨pair_apply_mem hFFn (hFdom ▸ hβ1), β, hβα, apply F β, rfl⟩
      let U := ZFSet.sUnion (ran r)
      have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hrM)
      have hUcnt : IsCountableIn M U := by
        refine isCountableIn_sUnion_of_isCountableIn (ran_mem hrM) ?_ ?_
        · have hαcnt : IsCountableIn M α := isCountableIn_of_mem_aleph1In hα
          have hsurj : HasSurjectionIn M α (ran r) := by
            refine ⟨r, hrM, ⟨fun p hp => ?_, fun β hβ => ?_⟩, fun s hs => ?_⟩
            · obtain ⟨β, w, rfl⟩ := hrFn.1 p hp
              exact ZFSet.pair_mem_prod.mpr ⟨hrdom ▸ mem_dom.mpr ⟨w, hp⟩, mem_ran.mpr ⟨β, hp⟩⟩
            · obtain ⟨w, hw⟩ := mem_dom.mp (hrdom.symm ▸ hβ)
              exact ⟨w, hw, fun w' hw' => hrFn.2 β w' w hw' hw⟩
            · obtain ⟨β, hβs⟩ := mem_ran.mp hs
              exact ⟨β, hrdom ▸ mem_dom.mpr ⟨s, hβs⟩, hβs⟩
          exact isCountableIn_of_hasSurjectionIn (ran_mem hrM) hαM hsurj hαcnt
        · intro s hs
          obtain ⟨β, hβs⟩ := mem_ran.mp hs
          have hβα : β ∈ α := hrdom ▸ mem_dom.mpr ⟨s, hβs⟩
          have hβ1 : β ∈ aleph1In M := isOrdinal_aleph1In.isTransitive.mem_trans hβα hα
          have hseq : s = apply F β := (apply_eq_of_mem hFFn (mem_restrict.mp hβs).1).symm
          have hsA : s ∈ A := hseq ▸ (ih β hβα hβ1).1
          exact isCountableIn_of_isFiniteIn (hTrans hAM hsA) (hFin s hsA)
      have hBadCnt : IsCountableIn M (ZFSet.sep (fun s => s ∩ U ≠ ∅) A) := by
        refine bad_countable_of_low hAM hUM hUcnt fun x hxU => ?_
        obtain ⟨s, hsran, hxs⟩ := ZFSet.mem_sUnion.mp hxU
        obtain ⟨β, hβs⟩ := mem_ran.mp hsran
        have hβα : β ∈ α := hrdom ▸ mem_dom.mpr ⟨s, hβs⟩
        have hβ1 : β ∈ aleph1In M := isOrdinal_aleph1In.isTransitive.mem_trans hβα hα
        have hsA : s ∈ A :=
          ((apply_eq_of_mem hFFn (mem_restrict.mp hβs).1).symm) ▸ (ih β hβα hβ1).1
        exact hLow x (ZFSet.mem_sUnion.mpr ⟨s, hsA, hxs⟩)
      have hex : ∃ ξ ∈ γ, (apply e ξ) ∩ U = ∅ := by
        by_contra hno
        push Not at hno
        have hsub : A ⊆ ZFSet.sep (fun s => s ∩ U ≠ ∅) A := by
          intro s hsA
          obtain ⟨ξ, hξγ, hξs⟩ := heSurj s hsA
          exact ZFSet.mem_sep.mpr ⟨hsA, (apply_eq_of_mem heFn hξs) ▸ hno ξ hξγ⟩
        exact hUnc (isCountableIn_of_subset hAM (sep_inter_nonempty_mem hUM hAM) hsub hBadCnt)
      have hval : apply F α = disjStep γ e α r := by
        rw [hFapp α hα, wfRec_eq, ← hreq]
      have hdisj_all := (disjStep_eq_iff hγOrd heFn heDom).mp hval
      rcases hdisj_all with ⟨ξ, hξγ, hξy, hdisj, _⟩ | ⟨hnone, _⟩
      · refine ⟨(ZFSet.pair_mem_prod.mp (heFunc.1 hξy)).2, fun β hβα => ?_⟩
        ext z
        simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
        intro hzα hzβ
        have hβ1 : β ∈ aleph1In M := isOrdinal_aleph1In.isTransitive.mem_trans hβα hα
        have htran : apply F β ∈ ran r :=
          mem_ran.mpr ⟨β, pair_mem_restrict.mpr ⟨pair_apply_mem hFFn (hFdom ▸ hβ1), hβα⟩⟩
        exact hdisj z hzα (apply F β) htran hzβ
      · exfalso
        obtain ⟨ξ, hξγ, hd⟩ := hex
        have hξp := pair_apply_mem heFn (heDom ▸ hξγ)
        obtain ⟨z, hzw, t, htr, hzt⟩ := hnone ξ hξγ (apply e ξ) (mem_ran.mpr ⟨ξ, hξp⟩) hξp
        have : z ∈ apply e ξ ∩ U := ZFSet.mem_inter.mpr ⟨hzw, ZFSet.mem_sUnion.mpr ⟨t, htr, hzt⟩⟩
        exact ZFSet.notMem_empty _ (hd ▸ this)
  let B := ran F
  have hBM : B ∈ M := ran_mem hFM
  have hBsub : B ⊆ A := by
    intro s hs
    obtain ⟨α, hαs⟩ := mem_ran.mp hs
    have hα1 : α ∈ aleph1In M := hFdom ▸ mem_dom.mpr ⟨s, hαs⟩
    rw [← apply_eq_of_mem hFFn hαs]
    exact (hFgood α hα1).1
  have hFinj : IsInjection (aleph1In M) B F := by
    refine ⟨⟨fun p hp => ?_, fun α hα => ?_⟩, fun α₁ hα₁ α₂ hα₂ s _ h₁ h₂ => ?_⟩
    · obtain ⟨α, s, rfl⟩ := hFFn.1 p hp
      exact ZFSet.pair_mem_prod.mpr ⟨hFdom ▸ mem_dom.mpr ⟨s, hp⟩, mem_ran.mpr ⟨α, hp⟩⟩
    · obtain ⟨s, hs⟩ := mem_dom.mp (hFdom.symm ▸ hα)
      exact ⟨s, hs, fun s' hs' => hFFn.2 α s' s hs' hs⟩
    · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα₁)
        (isOrdinal_aleph1In.mem hα₂) with hlt | heq | hgt
      · exfalso
        have hdisj := (hFgood α₂ hα₂).2 α₁ hlt
        rw [apply_eq_of_mem hFFn h₁, apply_eq_of_mem hFFn h₂] at hdisj
        have : s ∩ s = s := by ext z; simp
        exact hNeA s (hBsub (mem_ran.mpr ⟨α₁, h₁⟩)) (this ▸ hdisj)
      · exact heq
      · exfalso
        have hdisj := (hFgood α₁ hα₁).2 α₂ hgt
        rw [apply_eq_of_mem hFFn h₁, apply_eq_of_mem hFFn h₂] at hdisj
        have : s ∩ s = s := by ext z; simp
        exact hNeA s (hBsub (mem_ran.mpr ⟨α₁, h₁⟩)) (this ▸ hdisj)
  have hBunc : ¬ IsCountableIn M B := fun hc =>
    not_isCountableIn_aleph1In (isCountableIn_of_hasInjectionIn aleph1In_mem hBM ⟨F, hFM, hFinj⟩ hc)
  refine ⟨B, hBM, hBsub, hBunc, fun s₁ hs₁ s₂ hs₂ hne => ?_⟩
  obtain ⟨α₁, hα₁⟩ := mem_ran.mp hs₁
  obtain ⟨α₂, hα₂⟩ := mem_ran.mp hs₂
  have h1 : α₁ ∈ aleph1In M := hFdom ▸ mem_dom.mpr ⟨s₁, hα₁⟩
  have h2 : α₂ ∈ aleph1In M := hFdom ▸ mem_dom.mpr ⟨s₂, hα₂⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem h1)
      (isOrdinal_aleph1In.mem h2) with hlt | rfl | hgt
  · have := (hFgood α₂ h2).2 α₁ hlt
    rw [apply_eq_of_mem hFFn hα₁, apply_eq_of_mem hFFn hα₂] at this
    have hcomm : s₁ ∩ s₂ = s₂ ∩ s₁ := by ext z; simp [and_comm]
    rwa [hcomm]
  · exact (hne (hFFn.2 α₁ s₁ s₂ hα₁ hα₂)).elim
  · have := (hFgood α₁ h1).2 α₂ hgt
    rwa [apply_eq_of_mem hFFn hα₁, apply_eq_of_mem hFFn hα₂] at this

private theorem delta_system_of_size (k : ℕ) :
    ∀ {A : ZFSet.{u}}, A ∈ M → ¬ IsCountableIn M A →
      (∀ s ∈ A, HasBijectionIn M (zfNat.{u} k) s) →
      ∃ B ∈ M, B ⊆ A ∧ ¬ IsCountableIn M B ∧
        ∃ r ∈ M, ∀ x ∈ B, ∀ y ∈ B, x ≠ y → x ∩ y = r := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  induction k with
  | zero =>
    intro A hAM hUnc hsz
    exfalso
    have hsub : A ⊆ ({∅} : ZFSet.{u}) := by
      intro s hs
      rw [ZFSet.mem_singleton]
      obtain ⟨f, _, _, hfS⟩ := hsz s hs
      ext z; simp only [ZFSet.notMem_empty, iff_false]
      intro hzs; obtain ⟨i, hi, _⟩ := hfS.2 z hzs; exact ZFSet.notMem_empty _ hi
    exact hUnc (isCountableIn_of_subset hAM
      (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)) hsub
      (isCountableIn_singleton (TransitiveModel.empty_mem M)))
  | succ k ih =>
    intro A hAM hUnc hsz
    by_cases hhigh : ∃ x ∈ ZFSet.sUnion A, ¬ IsCountableIn M (ZFSet.sep (fun s => x ∈ s) A)
    · obtain ⟨x, hxU, hAxUnc⟩ := hhigh
      have hxM : x ∈ M := hTrans (TransitiveModel.sUnion_mem hAM) hxU
      let Ax := ZFSet.sep (fun s => x ∈ s) A
      have hAxM : Ax ∈ M := sep_mem_elem_mem hxM hAM
      -- Form `A' = { s \ {x} | s ∈ Ax } ∈ M`.
      have hDiffDef : Definable2 M (fun s t => t = s \ {x}) := by
        have h1 : Delta0Pred M (fun ρ =>
            (∀ z ∈ ρ 1, z ∈ ρ 0 ∧ z ≠ x) ∧ (∀ z ∈ ρ 0, z ≠ x → z ∈ ρ 1)) :=
          (Delta0Pred.ball hTrans 1 ((Delta0Pred.mem hNe 0 1).and
            ((Delta0Pred.eq hNe 1 0).spec hxM).not)).and
            (Delta0Pred.ball hTrans 0 (((Delta0Pred.eq hNe 1 0).spec hxM).not.imp
              (Delta0Pred.mem hNe 0 2)))
        refine h1.toDefinable.of_iff fun ρ _ => ?_
        constructor
        · rintro ⟨hf, hb⟩; ext z; rw [ZFSet.mem_sdiff, ZFSet.mem_singleton]
          exact ⟨hf z, fun ⟨h1, h2⟩ => hb z h1 h2⟩
        · intro heq; rw [heq]
          exact ⟨fun z hz => by simpa [ZFSet.mem_sdiff, ZFSet.mem_singleton] using hz,
            fun z h1 h2 => ZFSet.mem_sdiff.mpr ⟨h1, by simpa [ZFSet.mem_singleton] using h2⟩⟩
      obtain ⟨A', hA'M, hA'⟩ := TransitiveModel.replacement_of_definable hDiffDef hAxM
        fun s hs => ⟨s \ {x}, ⟨TransitiveModel.sdiff_mem (hTrans hAxM hs)
          (TransitiveModel.singleton_mem hxM), rfl⟩, fun _ ⟨_, h⟩ => h⟩
      -- `s ↦ s \ {x}` is an injection `Ax ↪ A'` in `M`!
      obtain ⟨g, hgM, hgFn, hgdom, hgapp⟩ := mkFuncIn_mem hAxM
        (fun s hs => TransitiveModel.sdiff_mem (hTrans hAxM hs) (TransitiveModel.singleton_mem hxM))
        hDiffDef
      have hgInj : IsInjection Ax A' g := by
        refine ⟨⟨fun p hp => ?_, fun s hs => ?_⟩, fun s₁ hs₁ s₂ hs₂ t _ h₁ h₂ => ?_⟩
        · obtain ⟨s, t, rfl⟩ := hgFn.1 p hp
          have hsAx : s ∈ Ax := hgdom ▸ mem_dom.mpr ⟨t, hp⟩
          have ht : t = s \ {x} := (apply_eq_of_mem hgFn hp).symm.trans (hgapp s hsAx)
          exact ZFSet.pair_mem_prod.mpr ⟨hsAx, (hA' t).mpr
            ⟨ht ▸ TransitiveModel.sdiff_mem (hTrans hAxM hsAx) (TransitiveModel.singleton_mem hxM),
              s, hsAx, ht⟩⟩
        · obtain ⟨t, ht⟩ := mem_dom.mp (hgdom.symm ▸ hs)
          exact ⟨t, ht, fun t' ht' => hgFn.2 s t' t ht' ht⟩
        · have ht₁ : t = s₁ \ {x} := (apply_eq_of_mem hgFn h₁).symm.trans (hgapp s₁ hs₁)
          have ht₂ : t = s₂ \ {x} := (apply_eq_of_mem hgFn h₂).symm.trans (hgapp s₂ hs₂)
          have hx₁ : x ∈ s₁ := (ZFSet.mem_sep.mp hs₁).2
          have hx₂ : x ∈ s₂ := (ZFSet.mem_sep.mp hs₂).2
          ext z
          by_cases hzx : z = x
          · subst hzx; exact ⟨fun _ => hx₂, fun _ => hx₁⟩
          · have hmem₁ : z ∈ s₁ \ {x} ↔ z ∈ s₁ := by
              simp [ZFSet.mem_sdiff, ZFSet.mem_singleton, hzx]
            have hmem₂ : z ∈ s₂ \ {x} ↔ z ∈ s₂ := by
              simp [ZFSet.mem_sdiff, ZFSet.mem_singleton, hzx]
            rw [← hmem₁, ← hmem₂, ← ht₁, ← ht₂]
      have hA'Unc : ¬ IsCountableIn M A' := fun hc =>
        hAxUnc (isCountableIn_of_hasInjectionIn hAxM hA'M ⟨g, hgM, hgInj⟩ hc)
      have hA'sz : ∀ t ∈ A', HasBijectionIn M (zfNat.{u} k) t := by
        intro t ht
        obtain ⟨_, s, hsAx, rfl⟩ := (hA' t).mp ht
        obtain ⟨hsA, hxs⟩ := ZFSet.mem_sep.mp hsAx
        exact hasBijectionIn_sdiff_singleton (hTrans hAM hsA) hxs (hsz s hsA)
      obtain ⟨B', hB'M, hB'sub, hB'Unc, r', hr'M, hB'root⟩ := ih hA'M hA'Unc hA'sz
      -- Lift `B'` back to `B = { insert x t | t ∈ B' } ∈ M` with root `r = insert x r'`.
      have hInsDef : Definable2 M (fun t s => s = insert x t) := by
        have h1 : Delta0Pred M (fun ρ =>
            (∀ z ∈ ρ 1, z = x ∨ z ∈ ρ 0) ∧ x ∈ ρ 1 ∧ ρ 0 ⊆ ρ 1) :=
          (Delta0Pred.ball hTrans 1 (((Delta0Pred.eq hNe 1 0).spec hxM).or
            (Delta0Pred.mem hNe 0 1))).and
            (((Delta0Pred.mem hNe 0 2).spec hxM).and (Delta0Pred.subset hTrans hNe 0 1))
        refine h1.toDefinable.of_iff fun ρ _ => ?_
        constructor
        · rintro ⟨hf, hx1, hsub⟩; ext z; rw [ZFSet.mem_insert_iff]
          exact ⟨hf z, fun h => h.elim (· ▸ hx1) (fun hz => hsub hz)⟩
        · intro heq; rw [heq]
          exact ⟨fun z hz => ZFSet.mem_insert_iff.mp hz, ZFSet.mem_insert _ _,
            fun z hz => ZFSet.mem_insert_iff.mpr (Or.inr hz)⟩
      obtain ⟨B, hBM, hB⟩ := TransitiveModel.replacement_of_definable hInsDef hB'M
        fun t ht => ⟨insert x t, ⟨TransitiveModel.insert_mem hxM (hTrans hB'M ht), rfl⟩,
          fun _ ⟨_, h⟩ => h⟩
      have hBsub : B ⊆ A := by
        intro s hs
        obtain ⟨_, t, htB', rfl⟩ := (hB s).mp hs
        obtain ⟨_, s₀, hs₀Ax, rfl⟩ := (hA' t).mp (hB'sub htB')
        obtain ⟨hs₀A, hxs₀⟩ := ZFSet.mem_sep.mp hs₀Ax
        have : insert x (s₀ \ {x}) = s₀ := by
          ext z; rw [ZFSet.mem_insert_iff, ZFSet.mem_sdiff, ZFSet.mem_singleton]
          exact ⟨fun h => h.elim (· ▸ hxs₀) And.left, fun hz => by
              by_cases h : z = x
              · exact Or.inl h
              · exact Or.inr ⟨hz, h⟩⟩
        rwa [this]
      have hBUnc : ¬ IsCountableIn M B := by
        intro hc
        obtain ⟨h, hhM, hhFn, hhdom, hhapp⟩ := mkFuncIn_mem hB'M
          (fun t ht => TransitiveModel.insert_mem hxM (hTrans hB'M ht)) hInsDef
        have hhInj : IsInjection B' B h := by
          refine ⟨⟨fun p hp => ?_, fun t ht => ?_⟩, fun t₁ ht₁ t₂ ht₂ s _ h₁ h₂ => ?_⟩
          · obtain ⟨t, s, rfl⟩ := hhFn.1 p hp
            have htB' : t ∈ B' := hhdom ▸ mem_dom.mpr ⟨s, hp⟩
            have hs : s = insert x t := (apply_eq_of_mem hhFn hp).symm.trans (hhapp t htB')
            exact ZFSet.pair_mem_prod.mpr ⟨htB', (hB s).mpr
              ⟨hs ▸ TransitiveModel.insert_mem hxM (hTrans hB'M htB'), t, htB', hs⟩⟩
          · obtain ⟨s, hs⟩ := mem_dom.mp (hhdom.symm ▸ ht)
            exact ⟨s, hs, fun s' hs' => hhFn.2 t s' s hs' hs⟩
          · have hs₁ : s = insert x t₁ := (apply_eq_of_mem hhFn h₁).symm.trans (hhapp t₁ ht₁)
            have hs₂ : s = insert x t₂ := (apply_eq_of_mem hhFn h₂).symm.trans (hhapp t₂ ht₂)
            obtain ⟨_, w₁, _, rfl⟩ := (hA' t₁).mp (hB'sub ht₁)
            obtain ⟨_, w₂, _, rfl⟩ := (hA' t₂).mp (hB'sub ht₂)
            have hxnt₁ : x ∉ w₁ \ {x} :=
              fun h => (ZFSet.mem_sdiff.mp h).2 (ZFSet.mem_singleton.mpr rfl)
            have hxnt₂ : x ∉ w₂ \ {x} :=
              fun h => (ZFSet.mem_sdiff.mp h).2 (ZFSet.mem_singleton.mpr rfl)
            ext z
            by_cases hzx : z = x
            · subst hzx; exact ⟨fun h => (hxnt₁ h).elim, fun h => (hxnt₂ h).elim⟩
            · have hm₁ : z ∈ insert x (w₁ \ {x}) ↔ z ∈ w₁ \ {x} := by
                simp [ZFSet.mem_insert_iff, hzx]
              have hm₂ : z ∈ insert x (w₂ \ {x}) ↔ z ∈ w₂ \ {x} := by
                simp [ZFSet.mem_insert_iff, hzx]
              rw [← hm₁, ← hm₂, ← hs₁, ← hs₂]
        exact hB'Unc (isCountableIn_of_hasInjectionIn hB'M hBM ⟨h, hhM, hhInj⟩ hc)
      refine ⟨B, hBM, hBsub, hBUnc, insert x r', TransitiveModel.insert_mem hxM hr'M,
        fun s₁ hs₁ s₂ hs₂ hne => ?_⟩
      obtain ⟨_, t₁, ht₁B', rfl⟩ := (hB s₁).mp hs₁
      obtain ⟨_, t₂, ht₂B', rfl⟩ := (hB s₂).mp hs₂
      have htne : t₁ ≠ t₂ := fun h => hne (h ▸ rfl)
      have hroot := hB'root t₁ ht₁B' t₂ ht₂B' htne
      ext z
      rw [ZFSet.mem_inter, ZFSet.mem_insert_iff, ZFSet.mem_insert_iff, ZFSet.mem_insert_iff,
        ← hroot, ZFSet.mem_inter]
      tauto
    · push Not at hhigh
      have hNeA : ∀ s ∈ A, s ≠ ∅ := by
        intro s hs h0
        obtain ⟨_, _, hfI, _⟩ := hsz s hs
        obtain ⟨y, hy, _⟩ := hfI.1.2 (zfNat.{u} k) (ZFSet.mem_insert _ _)
        exact ZFSet.notMem_empty _ (h0 ▸ (ZFSet.pair_mem_prod.mp (hfI.1.1 hy)).2)
      obtain ⟨B, hBM, hBsub, hBUnc, hdisj⟩ :=
        delta_system_disjoint_case hAM hUnc (fun s hs => ⟨k + 1, hsz s hs⟩) hNeA hhigh
      exact ⟨B, hBM, hBsub, hBUnc, ∅, TransitiveModel.empty_mem M, hdisj⟩

/-- **The `Δ`-System Lemma inside `TransitiveModel M`**: every uncountable family `A ∈ M`
of finite sets contains an uncountable `Δ`-system `B ⊆ A` (`B ∈ M`) with root `r ∈ M`. -/
theorem delta_system_lemma {A : ZFSet.{u}}
    (hAM : A ∈ M) (hUnc : ¬ IsCountableIn M A) (hFin : ∀ s ∈ A, IsFiniteIn M s) :
    ∃ B ∈ M, B ⊆ A ∧ ¬ IsCountableIn M B ∧
      ∃ r ∈ M, ∀ x ∈ B, ∀ y ∈ B, x ≠ y → x ∩ y = r := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  -- Partition `A` by size: `A_n = { s ∈ A | HasBijectionIn M n s }` for `n ∈ ω`.
  have hAnMem : ∀ n ∈ ZFSet.omega, ZFSet.sep (fun s => HasBijectionIn M n s) A ∈ M := by
    intro n hn
    have hnM := hTrans hW hn
    have hP : Definable1 M (fun s => ∃ f ∈ M, IsBijection n s f) :=
      DefinablePred.ex ((Delta0Pred.isBijection hTrans hNe 0 2 1).spec hnM).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP hAM
  -- Some `n ∈ ω` has `A_n` uncountable (otherwise `A = ⋃_{n ∈ ω} A_n` would be countable!).
  have hex : ∃ n ∈ ZFSet.omega,
      ¬ IsCountableIn M (ZFSet.sep (fun s => HasBijectionIn M n s) A) := by
    by_contra hno
    push Not at hno
    have hBij2 : Definable2 M (fun n s => HasBijectionIn M n s) :=
      DefinablePred.ex (Delta0Pred.isBijection hTrans hNe 1 2 0).toDefinable
    have hQDef : Definable2 M (fun n B => B = ZFSet.sep (fun s => HasBijectionIn M n s) A) := by
      have h1 : DefinablePred M (fun ρ =>
          (∀ s ∈ ρ 1, s ∈ A ∧ HasBijectionIn M (ρ 0) s) ∧
          (∀ s ∈ A, HasBijectionIn M (ρ 0) s → s ∈ ρ 1)) :=
        (DefinablePred.ball hTrans 1
          ((Delta0Pred.mem_const hAM 0).toDefinable.and
            (hBij2.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).and
          (DefinablePred.ball_const hTrans hAM
            ((hBij2.reindex (fun | 0 => 1 | 1 => 0 | n => n)).imp
              (Delta0Pred.mem hNe 0 2).toDefinable))
      refine h1.of_iff fun ρ _ => ?_
      constructor
      · rintro ⟨hf, hb⟩; ext s; rw [ZFSet.mem_sep]; exact ⟨hf s, fun ⟨h1, h2⟩ => hb s h1 h2⟩
      · intro heq; rw [heq]
        exact ⟨fun s hs => ZFSet.mem_sep.mp hs, fun s h1 h2 => ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩
    obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem hW hAnMem hQDef
    have hAeq : A = ZFSet.sUnion (ran F) := by
      ext s
      rw [ZFSet.mem_sUnion]
      constructor
      · intro hsA
        obtain ⟨k, hbij⟩ := hFin s hsA
        have hk : zfNat.{u} k ∈ ZFSet.omega := zfNat_mem_omega k
        refine ⟨apply F (zfNat.{u} k),
          mem_ran.mpr ⟨zfNat.{u} k, pair_apply_mem hFFn (hFdom ▸ hk)⟩, ?_⟩
        rw [hFapp _ hk]
        exact ZFSet.mem_sep.mpr ⟨hsA, hbij⟩
      · rintro ⟨B, hBran, hsB⟩
        obtain ⟨n, hnB⟩ := mem_ran.mp hBran
        have hn : n ∈ ZFSet.omega := hFdom ▸ mem_dom.mpr ⟨B, hnB⟩
        have hBeq : B = ZFSet.sep (fun s => HasBijectionIn M n s) A :=
          (apply_eq_of_mem hFFn hnB).symm.trans (hFapp n hn)
        exact (ZFSet.mem_sep.mp (hBeq ▸ hsB)).1
    have hcnt : IsCountableIn M (ZFSet.sUnion (ran F)) :=
      hasInjectionIn_sUnion_of_indexed_countable hW hasInjectionIn_omega_prod_omega hFM hFFn hFdom
        fun n hn => hFapp n hn ▸ hno n hn
    exact hUnc (hAeq ▸ hcnt)
  obtain ⟨n, hn, hAnUnc⟩ := hex
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨B, hBM, hBsub, hBUnc, r, hrM, hBroot⟩ :=
    delta_system_of_size k (hAnMem (zfNat.{u} k) hn) hAnUnc fun s hs => (ZFSet.mem_sep.mp hs).2
  exact ⟨B, hBM, fun s hs => (ZFSet.mem_sep.mp (hBsub hs)).1, hBUnc, r, hrM, hBroot⟩

end TopologyByExample.Forcing

end

end _Consolidated_001

-- Source: TopologyByExample.Forcing.Internal.Axioms
section _Consolidated_002

/-!
# Internal Set-Theoretic Axioms inside a Transitive Model `M`

This file defines higher alephs (`alephNatIn`, `aleph3In`, `alephOmegaIn`) and internal
formulations of all 12 set-theoretic axioms used across `TopologyByExample` inside any
`[TransitiveModel M]`:

* Cardinal arithmetic: `CHIn` (from `Cardinals.lean`), `GCHIn`, `ContinuumEqAleph2In`,
  `ContinuumGtAleph2In`, `ContinuumGeAlephOmegaIn`, `PowerContinuumGeAlephOmegaIn`,
  `PowerAleph1EqContinuumIn`.
* Cardinal characteristics of the continuum: `BoundingNumberEqAleph1In` (`𝔟 = ℵ₁`),
  `TowerNumberEqAleph1In` (`𝔱 = ℵ₁`), `TowerNumberEqContinuumIn` (`𝔱 = 𝔠`).
* Combinatorial principles on `ω₁`: `IsClubIn`, `IsStationaryIn`, `DiamondIn` (`♢`),
  `DiamondStarIn` (`♢*`), `ClubGuessingStarIn` (`♣*`), `ExistsBinarySouslinTreeIn`.

It also proves the elementary ZFC implications between these predicates inside any
`[TransitiveModel M]` (e.g., `GCH` implies `CH` and the negations of the large-continuum
axioms; `CH` implies `𝔟 = ℵ₁` and `𝔱 = 𝔠`; `♢` implies `CH`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Characterization of Cardinal Successors and Higher Alephs -/

/-- Uniqueness characterization of `cardSuccIn M a`: the unique ordinal `κ` that does not inject
into `a` in `M`, while every `α ∈ κ` injects into `a` in `M`. -/
theorem eq_cardSuccIn_of_char {a κ : ZFSet.{u}} (ha : a ∈ M) (hκOrd : ZFSet.IsOrdinal κ)
    (hno : ¬ HasInjectionIn M κ a) (hmem : ∀ α ∈ κ, HasInjectionIn M α a) :
    κ = cardSuccIn M a := by
  rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd (isOrdinal_cardSuccIn ha) with hlt | heq | hgt
  · exact (hno (hasInjectionIn_of_mem_cardSuccIn ha hlt)).elim
  · exact heq
  · exact (not_hasInjectionIn_cardSuccIn ha (hmem _ hgt)).elim

/-- Definability of the cardinal successor operation `κ = cardSuccIn M a`. -/
theorem definable2_cardSuccIn :
    Definable2 M (fun a κ => κ = cardSuccIn M a) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hInj : Definable2 M (fun x y => HasInjectionIn M x y) :=
    DefinablePred.ex (Delta0Pred.isInjection hTrans hNe 1 2 0).toDefinable
  have hChar : Definable2 M (fun a κ =>
      ZFSet.IsOrdinal κ ∧ ¬ HasInjectionIn M κ a ∧ ∀ α ∈ κ, HasInjectionIn M α a) :=
    ((Delta0Pred.isOrdinal hTrans hNe 1).toDefinable.and
      ((hInj.reindex (fun | 0 => 1 | 1 => 0 | n => n)).not.and
        (DefinablePred.ball hTrans 1
          (hInj.reindex (fun | 0 => 0 | 1 => 1 | n => n))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hChar.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨hord, hno, hmem⟩
    exact eq_cardSuccIn_of_char (hρ 0) hord hno hmem
  · intro heq
    rw [heq]
    exact ⟨isOrdinal_cardSuccIn (hρ 0), not_hasInjectionIn_cardSuccIn (hρ 0),
      fun _ hα => hasInjectionIn_of_mem_cardSuccIn (hρ 0) hα⟩

/-- The `n`-th infinite aleph `ℵ_n^M` inside `M`, defined by meta-level recursion on `n : ℕ`. -/
def alephNatIn (M : Set ZFSet.{u}) [TransitiveModel M] : ℕ → ZFSet.{u}
  | 0 => ZFSet.omega
  | n + 1 => cardSuccIn M (alephNatIn M n)

theorem alephNatIn_zero : alephNatIn M 0 = ZFSet.omega := rfl
theorem alephNatIn_one : alephNatIn M 1 = aleph1In M := rfl
theorem alephNatIn_two : alephNatIn M 2 = aleph2In M := rfl

/-- `ω₃^M`: the cardinal successor of `ω₂^M` inside `M`. -/
def aleph3In (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  alephNatIn M 3

theorem alephNatIn_mem (n : ℕ) : alephNatIn M n ∈ M := by
  induction n with
  | zero => exact TransitiveModel.omega_mem
  | succ n ih => exact cardSuccIn_mem ih

theorem isOrdinal_alephNatIn (n : ℕ) : ZFSet.IsOrdinal (alephNatIn M n) := by
  induction n with
  | zero => exact isOrdinal_omega
  | succ n _ => exact isOrdinal_cardSuccIn (alephNatIn_mem n)

theorem isCardinalIn_alephNatIn (n : ℕ) : IsCardinalIn M (alephNatIn M n) := by
  induction n with
  | zero =>
    refine ⟨isOrdinal_omega, fun α hα ⟨f, _, hfinj⟩ => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hα
    -- `zfNat (k + 1) ⊆ ω` injects into `zfNat k`, impossible by `Fin` pigeonhole!
    have hsub : zfNat.{u} (k + 1) ⊆ ZFSet.omega := fun z hz =>
      isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega (k + 1))
    have hmap : ∀ i : Fin (k + 1), ∃ j : Fin k,
        apply f (zfNat.{u} i.val) = zfNat.{u} j.val := by
      intro i
      have hi : zfNat.{u} i.val ∈ ZFSet.omega := zfNat_mem_omega i.val
      have hmem : apply f (zfNat.{u} i.val) ∈ zfNat.{u} k := apply_mem_codomain hfinj.1 hi
      obtain ⟨m, hm⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hmem (zfNat_mem_omega k))
      exact ⟨⟨m, zfNat_mem_iff.mp (hm ▸ hmem)⟩, hm⟩
    let φ : Fin (k + 1) → Fin k := fun i => Classical.choose (hmap i)
    have hφ : Function.Injective φ := fun i₁ i₂ heq => by
      have h1 := Classical.choose_spec (hmap i₁)
      have h2 := Classical.choose_spec (hmap i₂)
      have happ : apply f (zfNat.{u} i₁.val) = apply f (zfNat.{u} i₂.val) := by
        rw [h1, h2]; change zfNat.{u} (φ i₁).val = zfNat.{u} (φ i₂).val; rw [heq]
      exact Fin.ext (zfNat_injective (hfinj.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _) happ))
    have hcard := Fintype.card_le_of_injective φ hφ
    simp only [Fintype.card_fin] at hcard
    omega
  | succ n _ => exact isCardinalIn_cardSuccIn (alephNatIn_mem n)

theorem alephNatIn_mem_succ (n : ℕ) : alephNatIn M n ∈ alephNatIn M (n + 1) :=
  mem_cardSuccIn_of_isOrdinal (alephNatIn_mem n) (isOrdinal_alephNatIn n)

theorem alephNatIn_mem_of_lt {m n : ℕ} (h : m < n) : alephNatIn M m ∈ alephNatIn M n := by
  induction n with
  | zero => omega
  | succ k ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.mp h with hlt | rfl
    · exact (isOrdinal_alephNatIn (k + 1)).isTransitive.mem_trans (ih hlt) (alephNatIn_mem_succ k)
    · exact alephNatIn_mem_succ m

theorem omega_subset_alephNatIn (n : ℕ) : ZFSet.omega.{u} ⊆ alephNatIn M n := by
  cases n with
  | zero => exact fun _ h => h
  | succ n =>
    exact (isOrdinal_alephNatIn (n + 1)).isTransitive _
      (alephNatIn_mem_of_lt (m := 0) (n := n + 1) (by omega))

theorem aleph3In_mem : aleph3In M ∈ M := alephNatIn_mem 3
theorem isOrdinal_aleph3In : ZFSet.IsOrdinal (aleph3In M) := isOrdinal_alephNatIn 3
theorem isCardinalIn_aleph3In : IsCardinalIn M (aleph3In M) := isCardinalIn_alephNatIn 3

/-- Recursive step defining the sequence `n ↦ ℵ_n^M` on `ω` via `wfRec`. -/
def alephSeqStep (M : Set ZFSet.{u}) [TransitiveModel M] (n r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if n = ∅ then ZFSet.omega
  else if h : ∃ k ∈ n, n = insert k k then
    cardSuccIn M (apply r (Classical.choose h))
  else ∅

private theorem alephSeqStep_zero (r : ZFSet.{u}) : alephSeqStep M ∅ r = ZFSet.omega := by
  unfold alephSeqStep; simp

private theorem alephSeqStep_succ {k r : ZFSet.{u}} :
    alephSeqStep M (insert k k) r = cardSuccIn M (apply r k) := by
  have hne : insert k k ≠ (∅ : ZFSet.{u}) := fun h =>
    ZFSet.notMem_empty k (h ▸ ZFSet.mem_insert k k)
  have hex : ∃ k' ∈ insert k k, insert k k = insert k' k' := ⟨k, ZFSet.mem_insert k k, rfl⟩
  unfold alephSeqStep
  split_ifs with h1
  · exact (hne h1).elim
  · have hkeq : Classical.choose hex = k := by
      have hspec := (Classical.choose_spec hex).2
      have h1' : Classical.choose hex ∈ insert k k := (Classical.choose_spec hex).1
      have h2' : k ∈ insert (Classical.choose hex) (Classical.choose hex) :=
        hspec ▸ ZFSet.mem_insert k k
      rcases ZFSet.mem_insert_iff.mp h1' with heq | hlt1
      · exact heq
      · rcases ZFSet.mem_insert_iff.mp h2' with heq | hlt2
        · exact heq.symm
        · exact (ZFSet.mem_asymm hlt1 hlt2).elim
    rw [hkeq]

private theorem definable3_alephSeqStep :
    Definable3 M (fun n r y => y = alephSeqStep M n r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hSucc : Definable2 M (fun a κ => κ = cardSuccIn M a) := definable2_cardSuccIn
  have hC1 : DefinablePred M (fun ρ => ρ 0 = ∅ ∧ ρ 2 = ZFSet.omega) :=
    ((Delta0Pred.isEmpty hTrans hNe 0).and
      ((Delta0Pred.eq hNe 3 0).spec hW)).toDefinable.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  have hC3 : DefinablePred M (fun ρ =>
      ρ 0 ≠ ∅ ∧ ¬ (∃ k ∈ ρ 0, ρ 0 = insert k k) ∧ ρ 2 = ∅) :=
    ((Delta0Pred.isEmpty hTrans hNe 0).not.and
      ((Delta0Pred.bex hTrans 0 (Delta0Pred.isSucc hTrans hNe 0 1)).not.and
        (Delta0Pred.isEmpty hTrans hNe 2))).toDefinable
  have hApp : Definable3 M (fun r k w => w = apply r k) := by
    have h1 : Delta0Pred M (fun ρ =>
        (∀ z ∈ ρ 2, ∃ y ∈ ran (ρ 0), ZFSet.pair (ρ 1) y ∈ ρ 0 ∧ z ∈ y) ∧
        (∀ y ∈ ran (ρ 0), ZFSet.pair (ρ 1) y ∈ ρ 0 → ∀ z ∈ y, z ∈ ρ 2)) := by
      have hA : Delta0Pred M (fun ρ =>
          ∀ z ∈ ρ 2, ∃ p ∈ ρ 0, ∃ u ∈ p, ∃ y ∈ u, p = ZFSet.pair (ρ 1) y ∧ z ∈ y) :=
        Delta0Pred.ball hTrans 2 (Delta0Pred.bex hTrans 1 (Delta0Pred.bex hTrans 0
          (Delta0Pred.bex hTrans 0 ((Delta0Pred.isPair hTrans hNe 5 0 2).and
            (Delta0Pred.mem hNe 3 0)))))
      have hB : Delta0Pred M (fun ρ =>
          ∀ p ∈ ρ 0, ∀ u ∈ p, ∀ y ∈ u, p = ZFSet.pair (ρ 1) y → ∀ z ∈ y, z ∈ ρ 2) :=
        Delta0Pred.ball hTrans 0 (Delta0Pred.ball hTrans 0 (Delta0Pred.ball hTrans 0
          ((Delta0Pred.isPair hTrans hNe 4 0 2).imp
            (Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 6)))))
      exact (hA.and hB).of_iff fun ρ _ => by
        refine and_congr (forall_congr' fun z => imp_congr_right fun _ => ?_) ?_
        · constructor
          · rintro ⟨p, hpr, _, _, y, _, rfl, hzy⟩
            exact ⟨y, mem_ran.mpr ⟨ρ 1, hpr⟩, hpr, hzy⟩
          · rintro ⟨y, _, hky, hzy⟩
            exact ⟨ZFSet.pair (ρ 1) y, hky, {ρ 1, y}, ZFSet.mem_pair.mpr (Or.inr rfl), y,
              ZFSet.mem_pair.mpr (Or.inr rfl), rfl, hzy⟩
        · constructor
          · intro h y _ hky z hzy
            exact h (ZFSet.pair (ρ 1) y) hky {ρ 1, y} (ZFSet.mem_pair.mpr (Or.inr rfl)) y
              (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl z hzy
          · intro h p hpr _ _ y _ hpeq z hzy
            exact h y (mem_ran.mpr ⟨ρ 1, hpeq ▸ hpr⟩) (hpeq ▸ hpr) z hzy
    refine h1.toDefinable.of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hf, hb⟩
      ext z
      rw [apply, ZFSet.mem_sUnion]
      constructor
      · intro hz
        obtain ⟨y, hyran, hky, hzy⟩ := hf z hz
        exact ⟨y, ZFSet.mem_sep.mpr ⟨hyran, hky⟩, hzy⟩
      · rintro ⟨y, hysep, hzy⟩
        obtain ⟨hyran, hky⟩ := ZFSet.mem_sep.mp hysep
        exact hb y hyran hky z hzy
    · intro heq
      rw [heq]
      refine ⟨fun z hz => ?_, fun y hyran hky z hzy => ?_⟩
      · obtain ⟨y, hysep, hzy⟩ := ZFSet.mem_sUnion.mp hz
        obtain ⟨hyran, hky⟩ := ZFSet.mem_sep.mp hysep
        exact ⟨y, hyran, hky, hzy⟩
      · exact ZFSet.mem_sUnion.mpr ⟨y, ZFSet.mem_sep.mpr ⟨hyran, hky⟩, hzy⟩
  have hC2' : DefinablePred M (fun ρ =>
      ρ 0 ≠ ∅ ∧ ∃ k ∈ ρ 0, ρ 0 = insert k k ∧
        ∃ w ∈ M, w = apply (ρ 1) k ∧ ρ 2 = cardSuccIn M w) :=
    ((Delta0Pred.isEmpty hTrans hNe 0).not.toDefinable.and
      (DefinablePred.bex hTrans 0
        ((Delta0Pred.isSucc hTrans hNe 0 1).toDefinable.and
          (DefinablePred.ex
            ((hApp.reindex (fun | 0 => 3 | 1 => 1 | 2 => 0 | n => n)).and
              (hSucc.reindex (fun | 0 => 0 | 1 => 4 | n => n))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine (hC1.or (hC2'.or hC3)).of_iff fun ρ hρ => ?_
  unfold alephSeqStep
  dsimp only
  split_ifs with h0 hex
  · simp [h0]
  · have huniq : ∀ k₁ k₂, k₁ ∈ ρ 0 → ρ 0 = insert k₁ k₁ →
        k₂ ∈ ρ 0 → ρ 0 = insert k₂ k₂ → k₁ = k₂ := by
      intro k₁ k₂ _ heq1 _ heq2
      have h12 : k₁ ∈ insert k₂ k₂ := heq2 ▸ (heq1 ▸ ZFSet.mem_insert k₁ k₁)
      have h21 : k₂ ∈ insert k₁ k₁ := heq1 ▸ (heq2 ▸ ZFSet.mem_insert k₂ k₂)
      rcases ZFSet.mem_insert_iff.mp h12 with h | h
      · exact h
      · rcases ZFSet.mem_insert_iff.mp h21 with h' | h'
        · exact h'.symm
        · exact (ZFSet.mem_asymm h h').elim
    constructor
    · rintro (⟨h0', _⟩ | ⟨_, k, hkn, hkeq, w, _, rfl, hy⟩ | ⟨_, hno, _⟩)
      · exact (h0 h0').elim
      · have hkc := huniq k (Classical.choose hex) hkn hkeq
          (Classical.choose_spec hex).1 (Classical.choose_spec hex).2
        rw [← hkc]; exact hy
      · exact (hno hex).elim
    · intro hy
      right; left
      refine ⟨h0, Classical.choose hex, (Classical.choose_spec hex).1,
        (Classical.choose_spec hex).2, apply (ρ 1) (Classical.choose hex),
        apply_mem (hρ 1) (hTrans (hρ 0) (Classical.choose_spec hex).1), rfl, hy⟩
  · constructor
    · rintro (⟨h0', _⟩ | ⟨_, k, hkn, hkeq, _⟩ | ⟨_, _, hy⟩)
      · exact (h0 h0').elim
      · exact (hex ⟨k, hkn, hkeq⟩).elim
      · exact hy
    · intro hy; exact Or.inr (Or.inr ⟨h0, hex, hy⟩)

/-- The internal sequence `n ↦ ℵ_n^M` on `ω`, constructed via `wfRecGraph` inside `M`. -/
def alephSeqIn (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  wfRecGraph (alephSeqStep M) ZFSet.omega

theorem alephSeqIn_mem : alephSeqIn M ∈ M := by
  have hGM : ∀ x ∈ M, ∀ r ∈ M, alephSeqStep M x r ∈ M := by
    intro n hn r hr
    unfold alephSeqStep
    split_ifs with h0 hex
    · exact TransitiveModel.omega_mem
    · exact cardSuccIn_mem (apply_mem hr (TransitiveModel.trans hn (Classical.choose_spec hex).1))
    · exact TransitiveModel.empty_mem M
  obtain ⟨f, hfM, haf, hdom⟩ :=
    exists_wfRecApprox_mem hGM definable3_alephSeqStep TransitiveModel.omega_mem
  have heq : alephSeqIn M = restrict f ZFSet.omega := by
    ext p
    rw [alephSeqIn, mem_wfRecGraph, mem_restrict]
    constructor
    · rintro ⟨n, hn, rfl⟩
      have hndom : n ∈ dom f := haf.2.1.mem_trans hn hdom
      exact ⟨haf.apply_eq hndom ▸ pair_apply_mem haf.1 hndom, n, hn, wfRec (alephSeqStep M) n, rfl⟩
    · rintro ⟨hpf, n, hn, w, rfl⟩
      have hndom : n ∈ dom f := haf.2.1.mem_trans hn hdom
      have hweq : w = wfRec (alephSeqStep M) n :=
        (apply_eq_of_mem haf.1 hpf).symm.trans (haf.apply_eq hndom)
      exact ⟨n, hn, hweq ▸ rfl⟩
  rw [heq]
  exact restrict_mem hfM TransitiveModel.omega_mem

theorem isFunction_alephSeqIn : IsFunction (alephSeqIn M) := by
  refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
  · obtain ⟨n, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨n, _, rfl⟩
  · obtain ⟨n₁, _, h1⟩ := mem_wfRecGraph.mp h1
    obtain ⟨n₂, _, h2⟩ := mem_wfRecGraph.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    rfl

theorem dom_alephSeqIn : dom (alephSeqIn M) = ZFSet.omega := by
  ext n; rw [mem_dom]
  constructor
  · rintro ⟨y, hy⟩
    obtain ⟨n', hn', hpair⟩ := mem_wfRecGraph.mp hy
    exact (ZFSet.pair_inj.mp hpair).1 ▸ hn'
  · intro hn
    exact ⟨wfRec (alephSeqStep M) n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩⟩

theorem apply_alephSeqIn_zfNat (n : ℕ) :
    apply (alephSeqIn M) (zfNat.{u} n) = alephNatIn M n := by
  have happ : ∀ k : ℕ, apply (alephSeqIn M) (zfNat.{u} k) = wfRec (alephSeqStep M) (zfNat.{u} k) :=
    fun k => apply_eq_of_mem isFunction_alephSeqIn
      (mem_wfRecGraph.mpr ⟨zfNat.{u} k, zfNat_mem_omega k, rfl⟩)
  rw [happ n]
  induction n with
  | zero =>
    change wfRec (alephSeqStep M) ∅ = ZFSet.omega
    rw [wfRec_eq, alephSeqStep_zero]
  | succ n ih =>
    have hsn : zfNat.{u} (n + 1) = insert (zfNat.{u} n) (zfNat.{u} n) := rfl
    rw [hsn, wfRec_eq, alephSeqStep_succ]
    have hFn : IsFunction (wfRecGraph (alephSeqStep M) (insert (zfNat.{u} n) (zfNat.{u} n))) := by
      refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
      · obtain ⟨x, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨x, _, rfl⟩
      · obtain ⟨x₁, _, h1⟩ := mem_wfRecGraph.mp h1
        obtain ⟨x₂, _, h2⟩ := mem_wfRecGraph.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
        rfl
    have hval : apply (wfRecGraph (alephSeqStep M) (insert (zfNat.{u} n) (zfNat.{u} n)))
        (zfNat.{u} n) = wfRec (alephSeqStep M) (zfNat.{u} n) :=
      apply_eq_of_mem hFn (mem_wfRecGraph.mpr ⟨zfNat.{u} n, ZFSet.mem_insert _ _, rfl⟩)
    rw [hval, ih]
    rfl

/-- `ℵ_ω^M = ⋃_{n ∈ ω} ℵ_n^M`: the supremum of the finite alephs inside `M`. -/
def alephOmegaIn (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sUnion (ran (alephSeqIn M))

theorem alephOmegaIn_mem : alephOmegaIn M ∈ M :=
  TransitiveModel.sUnion_mem (ran_mem alephSeqIn_mem)

theorem mem_alephOmegaIn_iff {x : ZFSet.{u}} :
    x ∈ alephOmegaIn M ↔ ∃ n : ℕ, x ∈ alephNatIn M n := by
  unfold alephOmegaIn
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨κ, hκran, hxκ⟩
    obtain ⟨w, hwκ⟩ := mem_ran.mp hκran
    have hww : w ∈ ZFSet.omega := dom_alephSeqIn (M := M) ▸ mem_dom.mpr ⟨κ, hwκ⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hww
    have hκeq : κ = alephNatIn M n :=
      (apply_eq_of_mem isFunction_alephSeqIn hwκ).symm.trans (apply_alephSeqIn_zfNat n)
    exact ⟨n, hκeq ▸ hxκ⟩
  · rintro ⟨n, hxn⟩
    refine ⟨alephNatIn M n, ?_, hxn⟩
    rw [← apply_alephSeqIn_zfNat n]
    exact mem_ran.mpr ⟨zfNat.{u} n,
      pair_apply_mem isFunction_alephSeqIn (dom_alephSeqIn (M := M) ▸ zfNat_mem_omega n)⟩

theorem alephNatIn_subset_alephOmegaIn (n : ℕ) : alephNatIn M n ⊆ alephOmegaIn M :=
  fun _ hx => mem_alephOmegaIn_iff.mpr ⟨n, hx⟩

theorem alephNatIn_mem_alephOmegaIn (n : ℕ) : alephNatIn M n ∈ alephOmegaIn M :=
  mem_alephOmegaIn_iff.mpr ⟨n + 1, alephNatIn_mem_succ n⟩

theorem isOrdinal_alephOmegaIn : ZFSet.IsOrdinal (alephOmegaIn M) := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
  refine ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
  · obtain ⟨n, hxn⟩ := mem_alephOmegaIn_iff.mp hx
    exact mem_alephOmegaIn_iff.mpr ⟨n, (isOrdinal_alephNatIn n).isTransitive.mem_trans hy hxn⟩
  · obtain ⟨n, hxn⟩ := mem_alephOmegaIn_iff.mp hx
    exact (isOrdinal_alephNatIn n).mem hxn

theorem isCardinalIn_alephOmegaIn : IsCardinalIn M (alephOmegaIn M) := by
  refine ⟨isOrdinal_alephOmegaIn, fun α hα hinj => ?_⟩
  obtain ⟨n, hαn⟩ := mem_alephOmegaIn_iff.mp hα
  have hsub : alephNatIn M (n + 1) ⊆ alephOmegaIn M := alephNatIn_subset_alephOmegaIn (n + 1)
  have hinj1 : HasInjectionIn M (alephNatIn M (n + 1)) (alephNatIn M n) :=
    hasInjectionIn_trans (alephNatIn_mem (n + 1)) (TransitiveModel.trans alephOmegaIn_mem hα)
      (alephNatIn_mem n)
      (hasInjectionIn_trans (alephNatIn_mem (n + 1)) alephOmegaIn_mem
        (TransitiveModel.trans alephOmegaIn_mem hα)
        (hasInjectionIn_of_subset (alephNatIn_mem (n + 1)) hsub) hinj)
      (hasInjectionIn_of_subset (TransitiveModel.trans alephOmegaIn_mem hα)
        ((isOrdinal_alephNatIn n).isTransitive _ hαn))
  exact not_hasInjectionIn_cardSuccIn (alephNatIn_mem n) hinj1

/-! ### Cardinal Arithmetic Axioms inside `M` -/

/-- The Generalized Continuum Hypothesis inside `M`: for every infinite cardinal `κ ∈ M`,
`𝒫^M(κ)` injects into `(κ^+)^M`. -/
def GCHIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ κ ∈ M, IsCardinalIn M κ → ZFSet.omega ⊆ κ →
    HasInjectionIn M (TransitiveModel.powersetIn M κ) (cardSuccIn M κ)

/-- `𝔠 = ℵ₂` inside `M`: `ω₂^M` and `𝒫^M(ω)` inject into each other inside `M`. -/
def ContinuumEqAleph2In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (aleph2In M) (TransitiveModel.powersetIn M ZFSet.omega) ∧
  HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) (aleph2In M)

/-- `ℵ₂ < 𝔠` inside `M`: `𝒫^M(ω)` does not inject into `ω₂^M` inside `M` (equivalently,
`ω₃^M` injects into `𝒫^M(ω)`). -/
def ContinuumGtAleph2In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) (aleph2In M)

/-- `ℵ_ω ≤ 𝔠` inside `M`: `ℵ_ω^M` injects into `𝒫^M(ω)` inside `M`. -/
def ContinuumGeAlephOmegaIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (alephOmegaIn M) (TransitiveModel.powersetIn M ZFSet.omega)

/-- `ℵ_ω ≤ 2^𝔠` inside `M`: `ℵ_ω^M` injects into `𝒫^M(𝒫^M(ω))` inside `M`. -/
def PowerContinuumGeAlephOmegaIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (alephOmegaIn M)
    (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega))

/-- `2^{ℵ₁} = 𝔠` inside `M`: `𝒫^M(ω₁^M)` injects into `𝒫^M(ω)` inside `M` (the reverse injection
always holds in ZFC since `ω ⊆ ω₁^M`). -/
def PowerAleph1EqContinuumIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M))
    (TransitiveModel.powersetIn M ZFSet.omega)

/-! ### Cardinal Characteristics `𝔟` and `𝔱` inside `M` -/

/-- The space `ω^ω` of functions `ω → ω` inside `M`. -/
def omegaFunsIn (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun f => ZFSet.IsFunc ZFSet.omega ZFSet.omega f)
    (TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega ZFSet.omega))

theorem mem_omegaFunsIn {f : ZFSet.{u}} :
    f ∈ omegaFunsIn M ↔ f ∈ M ∧ ZFSet.IsFunc ZFSet.omega ZFSet.omega f := by
  unfold omegaFunsIn
  rw [ZFSet.mem_sep,
    TransitiveModel.mem_powersetIn
      (TransitiveModel.prod_mem TransitiveModel.omega_mem TransitiveModel.omega_mem)]
  exact ⟨fun ⟨⟨hfM, _⟩, hf⟩ => ⟨hfM, hf⟩, fun ⟨hfM, hf⟩ => ⟨⟨hfM, hf.1⟩, hf⟩⟩

theorem omegaFunsIn_mem : omegaFunsIn M ∈ M := by
  unfold omegaFunsIn
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hP : Definable1 M (fun f => ZFSet.IsFunc ZFSet.omega ZFSet.omega f) :=
    (((Delta0Pred.isFunc hTrans hNe 1 0 2).spec hW).spec hW).toDefinable.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hP
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hW hW))

/-- Eventual domination `f ≤* g` on `ω^ω`: there exists `N ∈ ω` such that `f(n) ≤ g(n)` (i.e.,
`f(n) ⊆ g(n)`) for all `n ∈ ω` with `N ⊆ n`. -/
def EventuallyLe (f g : ZFSet.{u}) : Prop :=
  ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n → apply f n ⊆ apply g n

/-- `F` is an unbounded family in `(ω^ω, ≤*)` inside `M`. -/
def IsUnboundedIn (M : Set ZFSet.{u}) [TransitiveModel M] (F : ZFSet.{u}) : Prop :=
  F ⊆ omegaFunsIn M ∧ ∀ g ∈ omegaFunsIn M, ∃ f ∈ F, ¬ EventuallyLe f g

/-- `𝔟 = ℵ₁` inside `M`: there is an unbounded family in `ω^ω` of size `≤ ℵ₁` (since `ℵ₁ ≤ 𝔟`
always holds in ZFC). -/
def BoundingNumberEqAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ F ∈ M, HasInjectionIn M F (aleph1In M) ∧ IsUnboundedIn M F

/-- `a ⊆ ω` is infinite (cofinal in `ω`). -/
def IsInfiniteSubOmega (a : ZFSet.{u}) : Prop :=
  a ⊆ ZFSet.omega ∧ ∀ N ∈ ZFSet.omega, ∃ n ∈ a, N ∈ n

/-- Almost containment `a ⊆* b` for subsets of `ω`: `a \ b` is bounded in `ω`. -/
def AlmostSubset (a b : ZFSet.{u}) : Prop :=
  ∃ N ∈ ZFSet.omega, ∀ n ∈ a, N ∈ n → n ∈ b

/-- `T` is a tower of ordinal length `κ` inside `M`: a strictly almost-decreasing `κ`-indexed
family of infinite subsets of `ω` with no infinite pseudo-intersection in `M`. -/
def IsTowerIn (M : Set ZFSet.{u}) [TransitiveModel M] (κ T : ZFSet.{u}) : Prop :=
  ZFSet.IsOrdinal κ ∧
  ZFSet.IsFunc κ (TransitiveModel.powersetIn M ZFSet.omega) T ∧
  (∀ α ∈ κ, IsInfiniteSubOmega (apply T α)) ∧
  (∀ α ∈ κ, ∀ β ∈ κ, α ∈ β →
    AlmostSubset (apply T β) (apply T α) ∧ ¬ AlmostSubset (apply T α) (apply T β)) ∧
  (∀ S ∈ TransitiveModel.powersetIn M ZFSet.omega, IsInfiniteSubOmega S →
    ∃ α ∈ κ, ¬ AlmostSubset S (apply T α))

/-- `𝔱 = ℵ₁` inside `M`: there exists a tower of length `ω₁^M` in `M` (since every tower has
uncountable length in ZFC). -/
def TowerNumberEqAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ T ∈ M, IsTowerIn M (aleph1In M) T

/-- `𝔱 = 𝔠` inside `M`: every tower in `M` has length at least `|𝒫^M(ω)|` (since `𝔱 ≤ 𝔠` always
holds in ZFC). -/
def TowerNumberEqContinuumIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ κ ∈ M, ZFSet.IsOrdinal κ → (∃ T ∈ M, IsTowerIn M κ T) →
    HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) κ

/-! ### Combinatorial Principles on `ω₁` inside `M` -/

/-- `C` is a closed unbounded (club) subset of `ω₁^M`. -/
def IsClubIn (M : Set ZFSet.{u}) [TransitiveModel M] (C : ZFSet.{u}) : Prop :=
  C ⊆ aleph1In M ∧
  (∀ α ∈ aleph1In M, ∃ β ∈ C, α ∈ β) ∧
  (∀ α ∈ aleph1In M, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ C, β ∈ γ ∧ γ ∈ α) → α ∈ C)

/-- `S` is a stationary subset of `ω₁^M` inside `M`. -/
def IsStationaryIn (M : Set ZFSet.{u}) [TransitiveModel M] (S : ZFSet.{u}) : Prop :=
  S ⊆ aleph1In M ∧ ∀ C ∈ M, IsClubIn M C → ∃ α ∈ S, α ∈ C

/-- Jensen's diamond principle `♢` on `ω₁^M` inside `M`. -/
def DiamondIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ D ∈ M, ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M (aleph1In M)) D ∧
    (∀ α ∈ aleph1In M, apply D α ⊆ α) ∧
    ∀ A ∈ TransitiveModel.powersetIn M (aleph1In M),
      IsStationaryIn M (ZFSet.sep (fun α => apply D α = A ∩ α) (aleph1In M))

/-- Jensen's `♢*` principle on `ω₁^M` inside `M`: countable guessing families catching every
subset of `ω₁^M` on a club. -/
def DiamondStarIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ A ∈ M,
    ZFSet.IsFunc (aleph1In M)
      (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M))) A ∧
    (∀ α ∈ aleph1In M, IsCountableIn M (apply A α) ∧ ∀ s ∈ apply A α, s ⊆ α) ∧
    ∀ X ∈ TransitiveModel.powersetIn M (aleph1In M),
      ∃ C ∈ M, IsClubIn M C ∧ ∀ α ∈ C, X ∩ α ∈ apply A α

/-- `L` is a strictly increasing cofinal `ω`-ladder into the nonzero limit ordinal `α`. -/
def IsLadder (α L : ZFSet.{u}) : Prop :=
  IsLimitOrdinal α ∧
  ZFSet.IsFunc ZFSet.omega α L ∧
  (∀ n ∈ ZFSet.omega, apply L n ∈ apply L (insert n n)) ∧
  (∀ β ∈ α, ∃ n ∈ ZFSet.omega, β ∈ apply L n)

/-- Good's club-guessing-star principle `♣*` on `ω₁^M` inside `M`: a ladder system hitting every
uncountable subset of `ω₁^M` cofinally on a club of limit stages. -/
def ClubGuessingStarIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ L ∈ M,
    (∀ α ∈ aleph1In M, IsLimitOrdinal α → IsLadder α (apply L α)) ∧
    ∀ A ∈ TransitiveModel.powersetIn M (aleph1In M), ¬ IsCountableIn M A →
      ∃ C ∈ M, IsClubIn M C ∧ ∀ α ∈ C,
        IsLimitOrdinal α ∧
        ∀ β ∈ α, ∃ n ∈ ZFSet.omega, β ∈ apply (apply L α) n ∧ apply (apply L α) n ∈ A

/-- `T` is a normal binary Souslin tree of height `ω₁^M` inside `M`: a nonempty set of binary
sequences `t : α → 2` (`α < ω₁^M`) closed under initial segments, with binary splitting,
normality (extending to every higher countable level), and no uncountable antichains in `M`. -/
def IsBinarySouslinTreeIn (M : Set ZFSet.{u}) [TransitiveModel M] (T : ZFSet.{u}) : Prop :=
  (∀ t ∈ T, ∃ α ∈ aleph1In M, ZFSet.IsFunc α (zfNat.{u} 2) t) ∧
  T ≠ ∅ ∧
  (∀ t ∈ T, ∀ β ∈ dom t,
    ZFSet.sep (fun p => ∃ γ ∈ β, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) t ∈ T) ∧
  (∀ t ∈ T, ∀ b ∈ zfNat.{u} 2, insert (ZFSet.pair (dom t) b) t ∈ T) ∧
  (∀ t ∈ T, ∀ β ∈ aleph1In M, dom t ⊆ β → ∃ s ∈ T, dom s = β ∧ t ⊆ s) ∧
  (∀ A ∈ M, A ⊆ T → (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ (s ⊆ t)) → IsCountableIn M A)

/-- Existence of a normal binary Souslin tree inside `M`. -/
def ExistsBinarySouslinTreeIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ T ∈ M, IsBinarySouslinTreeIn M T

/-! ### Elementary ZFC Implications inside `[TransitiveModel M]` -/

/-- `GCH` implies `CH`. -/
theorem gchIn_implies_chIn (h : GCHIn M) : CHIn M :=
  h ZFSet.omega TransitiveModel.omega_mem (isCardinalIn_alephNatIn 0) (fun _ hx => hx)

/-- `CH` implies `¬ (𝔠 = ℵ₂)`. -/
theorem chIn_implies_not_continuumEqAleph2In (hCH : CHIn M) : ¬ ContinuumEqAleph2In M := by
  rintro ⟨hinj, _⟩
  exact not_hasInjectionIn_aleph2In_aleph1In
    (hasInjectionIn_trans aleph2In_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      aleph1In_mem hinj hCH)

/-- `CH` implies `¬ (ℵ₂ < 𝔠)`. -/
theorem chIn_implies_not_continuumGtAleph2In (hCH : CHIn M) : ¬ ContinuumGtAleph2In M := by
  intro hgt
  exact hgt (hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    aleph1In_mem aleph2In_mem hCH
    (hasInjectionIn_of_subset aleph1In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)))

/-- `CH` implies `¬ (ℵ_ω ≤ 𝔠)`. -/
theorem chIn_implies_not_continuumGeAlephOmegaIn (hCH : CHIn M) : ¬ ContinuumGeAlephOmegaIn M := by
  intro hge
  have h1 : HasInjectionIn M (aleph2In M) (aleph1In M) :=
    hasInjectionIn_trans aleph2In_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      aleph1In_mem
      (hasInjectionIn_trans aleph2In_mem alephOmegaIn_mem
        (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
        (hasInjectionIn_of_subset aleph2In_mem
          (isOrdinal_alephOmegaIn.isTransitive _ (alephNatIn_mem_alephOmegaIn 2))) hge)
      hCH
  exact not_hasInjectionIn_aleph2In_aleph1In h1

/-- `CH` implies `¬ (2^{ℵ₁} = 𝔠)` by Cantor's theorem (`|𝒫(ω₁)| > ℵ₁ = 𝔠`). -/
theorem chIn_implies_not_powerAleph1EqContinuumIn (hCH : CHIn M) :
    ¬ PowerAleph1EqContinuumIn M := by
  intro heq
  have hinj : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph1In M) :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem)
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem heq hCH
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  exact not_hasSurjectionIn_powersetIn aleph1In_mem
    (hasSurjectionIn_of_hasInjectionIn (TransitiveModel.powersetIn_mem aleph1In_mem)
      aleph1In_mem
      ((TransitiveModel.mem_powersetIn aleph1In_mem).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩)
      hinj)

/-- `GCH` implies `¬ (ℵ_ω ≤ 2^𝔠)` (since `𝔠 = ℵ₁` and `2^𝔠 = 2^{ℵ₁} = ℵ₂ < ℵ_ω`). -/
theorem gchIn_implies_not_powerContinuumGeAlephOmegaIn (hGCH : GCHIn M) :
    ¬ PowerContinuumGeAlephOmegaIn M := by
  intro hge
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  have hPow1 : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem aleph1In_mem
  have hPowPowW : TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega) ∈ M :=
    TransitiveModel.powersetIn_mem hPowW
  -- `CH` gives an injection `f : 𝒫(ω) ↪ ω₁`, which induces an injection `𝒫(𝒫(ω)) ↪ 𝒫(ω₁)`.
  obtain ⟨f, hfM, hfInj⟩ := gchIn_implies_chIn hGCH
  let imgOf : ZFSet.{u} → ZFSet.{u} := fun X =>
    ZFSet.sep (fun α => ∃ x ∈ X, ZFSet.pair x α ∈ f) (aleph1In M)
  have hImgMem : ∀ X ∈ TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega),
      imgOf X ∈ M := by
    intro X hX
    have hXM := hTrans hPowPowW hX
    have hP : Definable1 M (fun α => ∃ x ∈ X, ZFSet.pair x α ∈ f) :=
      (Delta0Pred.bex_const hTrans hXM (Delta0Pred.pair_mem_const hTrans hNe hfM 0 1)).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP aleph1In_mem
  have hImgDef : Definable2 M (fun X Y => Y = imgOf X) := by
    have h1 : Delta0Pred M (fun ρ =>
        (∀ α ∈ ρ 1, α ∈ aleph1In M ∧ ∃ x ∈ ρ 0, ZFSet.pair x α ∈ f) ∧
        (∀ α ∈ aleph1In M, (∃ x ∈ ρ 0, ZFSet.pair x α ∈ f) → α ∈ ρ 1)) :=
      (Delta0Pred.ball hTrans 1
        ((Delta0Pred.mem_const aleph1In_mem 0).and
          (Delta0Pred.bex hTrans 1 (Delta0Pred.pair_mem_const hTrans hNe hfM 0 1)))).and
      (Delta0Pred.ball_const hTrans aleph1In_mem
        ((Delta0Pred.bex hTrans 1 (Delta0Pred.pair_mem_const hTrans hNe hfM 0 1)).imp
          (Delta0Pred.mem hNe 0 2)))
    refine h1.toDefinable.of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hf, hb⟩; ext α; rw [ZFSet.mem_sep]
      exact ⟨hf α, fun ⟨h1, h2⟩ => hb α h1 h2⟩
    · intro heq; rw [heq]
      exact ⟨fun α hα => ZFSet.mem_sep.mp hα, fun α h1 h2 => ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩
  obtain ⟨g, hgM, hgFn, hgdom, hgapp⟩ := mkFuncIn_mem hPowPowW hImgMem hImgDef
  have hgInj : HasInjectionIn M
      (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega))
      (TransitiveModel.powersetIn M (aleph1In M)) := by
    refine ⟨g, hgM, ⟨fun p hp => ?_, fun X hX => ?_⟩, fun X₁ hX₁ X₂ hX₂ Y _ h1 h2 => ?_⟩
    · obtain ⟨X, Y, rfl⟩ := hgFn.1 p hp
      have hX : X ∈ TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega) :=
        hgdom ▸ mem_dom.mpr ⟨Y, hp⟩
      have hY : Y = imgOf X := (apply_eq_of_mem hgFn hp).symm.trans (hgapp X hX)
      exact ZFSet.pair_mem_prod.mpr ⟨hX,
        (TransitiveModel.mem_powersetIn aleph1In_mem).mpr
          ⟨hY ▸ hImgMem X hX, hY ▸ ZFSet.sep_subset⟩⟩
    · obtain ⟨Y, hY⟩ := mem_dom.mp (hgdom.symm ▸ hX)
      exact ⟨Y, hY, fun Y' hY' => hgFn.2 X Y' Y hY' hY⟩
    · have hY1 : Y = imgOf X₁ := (apply_eq_of_mem hgFn h1).symm.trans (hgapp X₁ hX₁)
      have hY2 : Y = imgOf X₂ := (apply_eq_of_mem hgFn h2).symm.trans (hgapp X₂ hX₂)
      have hEq : imgOf X₁ = imgOf X₂ := hY1.symm.trans hY2
      have hX₁sub : X₁ ⊆ TransitiveModel.powersetIn M ZFSet.omega :=
        ((TransitiveModel.mem_powersetIn hPowW).mp hX₁).2
      have hX₂sub : X₂ ⊆ TransitiveModel.powersetIn M ZFSet.omega :=
        ((TransitiveModel.mem_powersetIn hPowW).mp hX₂).2
      ext x
      constructor
      · intro hx1
        have hxP : x ∈ TransitiveModel.powersetIn M ZFSet.omega := hX₁sub hx1
        obtain ⟨α, hxα, _⟩ := hfInj.1.2 x hxP
        have hα1 : α ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxα)).2
        have hmem : α ∈ imgOf X₁ := ZFSet.mem_sep.mpr ⟨hα1, x, hx1, hxα⟩
        rw [hEq, ZFSet.mem_sep] at hmem
        obtain ⟨_, x', hx'2, hx'α⟩ := hmem
        exact (hfInj.2 x hxP x' (hX₂sub hx'2) α hα1 hxα hx'α) ▸ hx'2
      · intro hx2
        have hxP : x ∈ TransitiveModel.powersetIn M ZFSet.omega := hX₂sub hx2
        obtain ⟨α, hxα, _⟩ := hfInj.1.2 x hxP
        have hα1 : α ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxα)).2
        have hmem : α ∈ imgOf X₂ := ZFSet.mem_sep.mpr ⟨hα1, x, hx2, hxα⟩
        rw [← hEq, ZFSet.mem_sep] at hmem
        obtain ⟨_, x', hx'1, hx'α⟩ := hmem
        exact (hfInj.2 x hxP x' (hX₁sub hx'1) α hα1 hxα hx'α) ▸ hx'1
  -- By GCH at `ω₁`, `𝒫(ω₁) ↪ ω₂`, so `ω₃ ⊆ ℵ_ω ↪ 𝒫(𝒫(ω)) ↪ 𝒫(ω₁) ↪ ω₂`, contradiction!
  have hG1 : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M) :=
    hGCH (aleph1In M) aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
  have h32 : HasInjectionIn M (aleph3In M) (aleph2In M) :=
    hasInjectionIn_trans aleph3In_mem hPow1 aleph2In_mem
      (hasInjectionIn_trans aleph3In_mem hPowPowW hPow1
        (hasInjectionIn_trans aleph3In_mem alephOmegaIn_mem hPowPowW
          (hasInjectionIn_of_subset aleph3In_mem
            (isOrdinal_alephOmegaIn.isTransitive _ (alephNatIn_mem_alephOmegaIn 3))) hge)
        hgInj)
      hG1
  exact not_hasInjectionIn_cardSuccIn aleph2In_mem h32

/-- `ℵ_ω ≤ 𝔠` implies `ℵ₂ < 𝔠`. -/
theorem continuumGeAlephOmegaIn_implies_continuumGtAleph2In (h : ContinuumGeAlephOmegaIn M) :
    ContinuumGtAleph2In M := by
  intro hle
  have h32 : HasInjectionIn M (aleph3In M) (aleph2In M) :=
    hasInjectionIn_trans aleph3In_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      aleph2In_mem
      (hasInjectionIn_trans aleph3In_mem alephOmegaIn_mem
        (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
        (hasInjectionIn_of_subset aleph3In_mem
          (isOrdinal_alephOmegaIn.isTransitive _ (alephNatIn_mem_alephOmegaIn 3))) h)
      hle
  exact not_hasInjectionIn_cardSuccIn aleph2In_mem h32

/-- `ℵ_ω ≤ 𝔠` implies `ℵ_ω ≤ 2^𝔠` (via singleton embedding `x ↦ {x}`). -/
theorem continuumGeAlephOmegaIn_implies_powerContinuumGeAlephOmegaIn
    (h : ContinuumGeAlephOmegaIn M) : PowerContinuumGeAlephOmegaIn M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M :=
    TransitiveModel.powersetIn_mem TransitiveModel.omega_mem
  have hPowPowW : TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega) ∈ M :=
    TransitiveModel.powersetIn_mem hPowW
  have hSingDef : Definable2 M (fun x y => y = ({x} : ZFSet.{u})) :=
    (Delta0Pred.isUPair hTrans hNe 0 0 1).toDefinable.of_iff fun _ _ => by
      simp [ZFSet.pair_eq_singleton]
  obtain ⟨s, hsM, hsFn, hsdom, hsapp⟩ :=
    mkFuncIn_mem hPowW (fun x hx => TransitiveModel.singleton_mem (hTrans hPowW hx)) hSingDef
  have hsInj : HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega)
      (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega)) := by
    refine ⟨s, hsM, ⟨fun p hp => ?_, fun x hx => ?_⟩, fun x₁ hx₁ x₂ hx₂ y _ h1 h2 => ?_⟩
    · obtain ⟨x, y, rfl⟩ := hsFn.1 p hp
      have hx : x ∈ TransitiveModel.powersetIn M ZFSet.omega := hsdom ▸ mem_dom.mpr ⟨y, hp⟩
      have hy : y = {x} := (apply_eq_of_mem hsFn hp).symm.trans (hsapp x hx)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, (TransitiveModel.mem_powersetIn hPowW).mpr
        ⟨hy ▸ TransitiveModel.singleton_mem (hTrans hPowW hx),
         fun z hz => by rw [hy, ZFSet.mem_singleton] at hz; exact hz ▸ hx⟩⟩
    · obtain ⟨y, hy⟩ := mem_dom.mp (hsdom.symm ▸ hx)
      exact ⟨y, hy, fun y' hy' => hsFn.2 x y' y hy' hy⟩
    · have hy1 : y = {x₁} := (apply_eq_of_mem hsFn h1).symm.trans (hsapp x₁ hx₁)
      have hy2 : y = {x₂} := (apply_eq_of_mem hsFn h2).symm.trans (hsapp x₂ hx₂)
      have hmem : x₁ ∈ ({x₂} : ZFSet.{u}) := (hy1.symm.trans hy2) ▸ ZFSet.mem_singleton.mpr rfl
      exact ZFSet.mem_singleton.mp hmem
  exact hasInjectionIn_trans alephOmegaIn_mem hPowW hPowPowW h hsInj

/-- `CH` implies `𝔟 = ℵ₁` (because `ω^ω` itself has size `ℵ₁` and is unbounded). -/
theorem chIn_implies_boundingNumberEqAleph1In (hCH : CHIn M) : BoundingNumberEqAleph1In M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  -- Embed `ω^ω` into `𝒫^M(ω)` using `pairNat : ω × ω ↪ ω`.
  obtain ⟨p, hpM, hpInj⟩ := hasInjectionIn_omega_prod_omega (M := M)
  let codeOf : ZFSet.{u} → ZFSet.{u} := fun f =>
    ZFSet.sep (fun k => ∃ z ∈ f, ZFSet.pair z k ∈ p) ZFSet.omega
  have hCodeMem : ∀ f ∈ omegaFunsIn M, codeOf f ∈ M := fun f hf => by
    have hfM := hTrans omegaFunsIn_mem hf
    have hP : Definable1 M (fun k => ∃ z ∈ f, ZFSet.pair z k ∈ p) :=
      (Delta0Pred.bex_const hTrans hfM (Delta0Pred.pair_mem_const hTrans hNe hpM 0 1)).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP hW
  have hCodeDef : Definable2 M (fun f c => c = codeOf f) := by
    have h1 : Delta0Pred M (fun ρ =>
        (∀ k ∈ ρ 1, k ∈ ZFSet.omega ∧ ∃ z ∈ ρ 0, ZFSet.pair z k ∈ p) ∧
        (∀ k ∈ ZFSet.omega, (∃ z ∈ ρ 0, ZFSet.pair z k ∈ p) → k ∈ ρ 1)) :=
      (Delta0Pred.ball hTrans 1
        ((Delta0Pred.mem_const hW 0).and
          (Delta0Pred.bex hTrans 1 (Delta0Pred.pair_mem_const hTrans hNe hpM 0 1)))).and
      (Delta0Pred.ball_const hTrans hW
        ((Delta0Pred.bex hTrans 1 (Delta0Pred.pair_mem_const hTrans hNe hpM 0 1)).imp
          (Delta0Pred.mem hNe 0 2)))
    refine h1.toDefinable.of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hf, hb⟩; ext k; rw [ZFSet.mem_sep]
      exact ⟨hf k, fun ⟨h1, h2⟩ => hb k h1 h2⟩
    · intro heq; rw [heq]
      exact ⟨fun k hk => ZFSet.mem_sep.mp hk, fun k h1 h2 => ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩
  obtain ⟨e, heM, heFn, hedom, heapp⟩ := mkFuncIn_mem omegaFunsIn_mem hCodeMem hCodeDef
  have hFunsInj : HasInjectionIn M (omegaFunsIn M) (TransitiveModel.powersetIn M ZFSet.omega) := by
    refine ⟨e, heM, ⟨fun z hz => ?_, fun f hf => ?_⟩, fun f₁ hf₁ f₂ hf₂ c _ h1 h2 => ?_⟩
    · obtain ⟨f, c, rfl⟩ := heFn.1 z hz
      have hf : f ∈ omegaFunsIn M := hedom ▸ mem_dom.mpr ⟨c, hz⟩
      have hc : c = codeOf f := (apply_eq_of_mem heFn hz).symm.trans (heapp f hf)
      exact ZFSet.pair_mem_prod.mpr ⟨hf, (TransitiveModel.mem_powersetIn hW).mpr
        ⟨hc ▸ hCodeMem f hf, hc ▸ ZFSet.sep_subset⟩⟩
    · obtain ⟨c, hc⟩ := mem_dom.mp (hedom.symm ▸ hf)
      exact ⟨c, hc, fun c' hc' => heFn.2 f c' c hc' hc⟩
    · have hc1 : c = codeOf f₁ := (apply_eq_of_mem heFn h1).symm.trans (heapp f₁ hf₁)
      have hc2 : c = codeOf f₂ := (apply_eq_of_mem heFn h2).symm.trans (heapp f₂ hf₂)
      have hEq : codeOf f₁ = codeOf f₂ := hc1.symm.trans hc2
      have hf1sub := (mem_omegaFunsIn.mp hf₁).2.1
      have hf2sub := (mem_omegaFunsIn.mp hf₂).2.1
      ext z
      constructor
      · intro hz1
        have hzP : z ∈ ZFSet.prod ZFSet.omega ZFSet.omega := hf1sub hz1
        obtain ⟨k, hzk, _⟩ := hpInj.1.2 z hzP
        have hkw : k ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hpInj.1.1 hzk)).2
        have hmem : k ∈ codeOf f₁ := ZFSet.mem_sep.mpr ⟨hkw, z, hz1, hzk⟩
        rw [hEq, ZFSet.mem_sep] at hmem
        obtain ⟨_, z', hz'2, hz'k⟩ := hmem
        exact (hpInj.2 z hzP z' (hf2sub hz'2) k hkw hzk hz'k) ▸ hz'2
      · intro hz2
        have hzP : z ∈ ZFSet.prod ZFSet.omega ZFSet.omega := hf2sub hz2
        obtain ⟨k, hzk, _⟩ := hpInj.1.2 z hzP
        have hkw : k ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hpInj.1.1 hzk)).2
        have hmem : k ∈ codeOf f₂ := ZFSet.mem_sep.mpr ⟨hkw, z, hz2, hzk⟩
        rw [← hEq, ZFSet.mem_sep] at hmem
        obtain ⟨_, z', hz'1, hz'k⟩ := hmem
        exact (hpInj.2 z hzP z' (hf1sub hz'1) k hkw hzk hz'k) ▸ hz'1
  refine ⟨omegaFunsIn M, omegaFunsIn_mem,
    hasInjectionIn_trans omegaFunsIn_mem hPowW aleph1In_mem hFunsInj hCH, fun _ h => h,
    fun g hg => ?_⟩
  -- For any `g ∈ ω^ω`, `f(n) = g(n) + 1` is not eventually `≤ g`.
  obtain ⟨hgM, hgFunc⟩ := mem_omegaFunsIn.mp hg
  let f := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
      ZFSet.pair n m ∈ g ∧ pr = ZFSet.pair n (insert m m)) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hfM : f ∈ M := by
    have hP : Definable1 M (fun pr => ∃ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
        ZFSet.pair n m ∈ g ∧ ∃ s ∈ ZFSet.omega, s = insert m m ∧ pr = ZFSet.pair n s) :=
      (Delta0Pred.bex_const hTrans hW (Delta0Pred.bex_const hTrans hW
        ((Delta0Pred.pair_mem_const hTrans hNe hgM 1 0).and
          (Delta0Pred.bex_const hTrans hW
            ((Delta0Pred.isSucc hTrans hNe 1 0).and
              (Delta0Pred.isPair hTrans hNe 2 0 3)))))).toDefinable
    have hP' : Definable1 M (fun pr => ∃ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
        ZFSet.pair n m ∈ g ∧ pr = ZFSet.pair n (insert m m)) := by
      refine hP.of_iff fun ρ _ => exists_congr fun n => and_congr_right fun _ =>
        exists_congr fun m => and_congr_right fun hm => and_congr_right fun _ => ?_
      exact ⟨fun ⟨s, _, hs, hp⟩ => hs ▸ hp, fun hp => ⟨insert m m, ZFSet.omega_succ hm, rfl, hp⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' (TransitiveModel.prod_mem hW hW)
  have hfmem : ∀ n s, ZFSet.pair n s ∈ f ↔
      n ∈ ZFSet.omega ∧ s ∈ ZFSet.omega ∧
      ∃ m ∈ ZFSet.omega, ZFSet.pair n m ∈ g ∧ s = insert m m := by
    intro n s; simp only [f, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hn, hs⟩, n', _, m, hm, hnm, hp⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨hn, hs, m, hm, hnm, rfl⟩
    · rintro ⟨hn, hs, m, hm, hnm, rfl⟩
      exact ⟨⟨hn, hs⟩, n, hn, m, hm, hnm, rfl⟩
  have hfFunc : ZFSet.IsFunc ZFSet.omega ZFSet.omega f := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨m, hnm, huniq⟩ := hgFunc.2 n hn
    have hm : m ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hgFunc.1 hnm)).2
    refine ⟨insert m m, (hfmem _ _).mpr ⟨hn, ZFSet.omega_succ hm, m, hm, hnm, rfl⟩, fun s hs => ?_⟩
    obtain ⟨_, _, m', _, hnm', rfl⟩ := (hfmem _ _).mp hs
    rw [huniq m' hnm']
  refine ⟨f, mem_omegaFunsIn.mpr ⟨hfM, hfFunc⟩, fun ⟨N, hN, hle⟩ => ?_⟩
  have hsub := hle N hN (fun _ h => h)
  obtain ⟨m, hNm, _⟩ := hgFunc.2 N hN
  have hm : m ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hgFunc.1 hNm)).2
  have hgN : apply g N = m := apply_eq_of_mem (isFunction_of_isFunc hgFunc) hNm
  have hfN : apply f N = insert m m :=
    apply_eq_of_mem (isFunction_of_isFunc hfFunc)
      ((hfmem _ _).mpr ⟨hN, ZFSet.omega_succ hm, m, hm, hNm, rfl⟩)
  rw [hfN, hgN] at hsub
  exact ZFSet.mem_irrefl m (hsub (ZFSet.mem_insert m m))

/-- Helper for `not_isCountableIn_of_isTowerIn`: given an injection `e : κ ↪ ω` and a tower `T`
of length `κ`, for any `n, B ∈ ω` there exists `x ∈ ω` above `B` belonging to `T(α)` for all
`α ∈ κ` with `e(α) ⊆ n`. -/
private theorem tower_step_bound {κ T e : ZFSet.{u}}
    (hT : IsTowerIn M κ T) (heInj : IsInjection κ ZFSet.omega e)
    {n B : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hB : B ∈ ZFSet.omega) :
    ∃ x ∈ ZFSet.omega, B ∈ x ∧ ∀ α ∈ κ, apply e α ⊆ n → x ∈ apply T α := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  have hmax : ∀ m : ℕ, (∀ α ∈ κ, ¬ (apply e α ⊆ zfNat.{u} m)) ∨
      ∃ α₀ ∈ κ, apply e α₀ ⊆ zfNat.{u} m ∧
        ∀ α ∈ κ, apply e α ⊆ zfNat.{u} m → α = α₀ ∨ α ∈ α₀ := by
    intro m
    induction m with
    | zero =>
      by_cases hex : ∃ α ∈ κ, apply e α = ∅
      · right
        obtain ⟨α₀, hα₀, he₀⟩ := hex
        refine ⟨α₀, hα₀, he₀ ▸ fun _ h => h, fun α hα hsub => Or.inl ?_⟩
        have heα : apply e α = ∅ := by
          ext z; simp only [ZFSet.notMem_empty, iff_false]
          exact fun h => ZFSet.notMem_empty _ (hsub h)
        exact heInj.apply_inj hα hα₀ (heα.trans he₀.symm)
      · left
        intro α hα hsub
        apply hex
        refine ⟨α, hα, ?_⟩
        ext z; simp only [ZFSet.notMem_empty, iff_false]
        exact fun h => ZFSet.notMem_empty _ (hsub h)
    | succ m ih =>
      have hiff : ∀ α ∈ κ, apply e α ⊆ zfNat.{u} (m + 1) ↔
          apply e α ⊆ zfNat.{u} m ∨ apply e α = zfNat.{u} (m + 1) := by
        intro α hα
        have hmem : apply e α ∈ ZFSet.omega := apply_mem_codomain heInj.1 hα
        obtain ⟨j, hj⟩ := mem_omega_iff.mp hmem
        rw [hj]
        constructor
        · intro hsub
          have hle : j ≤ m + 1 := by
            by_contra hgt
            exact ZFSet.mem_irrefl _ (hsub (zfNat_mem_iff.mpr (by omega : m + 1 < j)))
          rcases Nat.lt_or_eq_of_le hle with hlt | rfl
          · left; intro z hz
            obtain ⟨r, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega j))
            exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
          · right; rfl
        · rintro (hsub | heq)
          · exact fun z hz => ZFSet.mem_insert_of_mem _ (hsub hz)
          · rw [heq]
      by_cases hex : ∃ α ∈ κ, apply e α = zfNat.{u} (m + 1)
      · right
        obtain ⟨α₁, hα₁, he₁⟩ := hex
        rcases ih with hnone | ⟨α₀, hα₀, he₀, hmax₀⟩
        · refine ⟨α₁, hα₁, he₁ ▸ fun _ h => h, fun α hα hsub => Or.inl ?_⟩
          rcases (hiff α hα).mp hsub with hprev | heq
          · exact (hnone α hα hprev).elim
          · exact heInj.apply_inj hα hα₁ (heq.trans he₁.symm)
        · rcases ZFSet.IsOrdinal.mem_trichotomous (hT.1.mem hα₀) (hT.1.mem hα₁) with
            hlt | rfl | hgt
          · refine ⟨α₁, hα₁, he₁ ▸ fun _ h => h, fun α hα hsub => ?_⟩
            rcases (hiff α hα).mp hsub with hprev | heq
            · rcases hmax₀ α hα hprev with rfl | hαlt
              · exact Or.inr hlt
              · exact Or.inr ((hT.1.mem hα₁).isTransitive.mem_trans hαlt hlt)
            · exact Or.inl (heInj.apply_inj hα hα₁ (heq.trans he₁.symm))
          · refine ⟨α₀, hα₀, fun z hz => ZFSet.mem_insert_of_mem _ (he₀ hz), fun α hα hsub => ?_⟩
            rcases (hiff α hα).mp hsub with hprev | heq
            · exact hmax₀ α hα hprev
            · exact Or.inl (heInj.apply_inj hα hα₀ (heq.trans he₁.symm))
          · refine ⟨α₀, hα₀, fun z hz => ZFSet.mem_insert_of_mem _ (he₀ hz), fun α hα hsub => ?_⟩
            rcases (hiff α hα).mp hsub with hprev | heq
            · exact hmax₀ α hα hprev
            · rw [heInj.apply_inj hα hα₁ (heq.trans he₁.symm)]; exact Or.inr hgt
      · rcases ih with hnone | ⟨α₀, hα₀, he₀, hmax₀⟩
        · left; intro α hα hsub
          rcases (hiff α hα).mp hsub with hprev | heq
          · exact hnone α hα hprev
          · exact hex ⟨α, hα, heq⟩
        · right
          refine ⟨α₀, hα₀, fun z hz => ZFSet.mem_insert_of_mem _ (he₀ hz), fun α hα hsub => ?_⟩
          rcases (hiff α hα).mp hsub with hprev | heq
          · exact hmax₀ α hα hprev
          · exact (hex ⟨α, hα, heq⟩).elim
  rcases hmax k with hnone | ⟨α₀, hα₀, _, hmax₀⟩
  · exact ⟨insert B B, ZFSet.omega_succ hB, ZFSet.mem_insert B B,
      fun α hα hsub => (hnone α hα hsub).elim⟩
  · have hthresh : ∀ m : ℕ, ∃ N ∈ ZFSet.omega,
        ∀ α ∈ κ, apply e α ⊆ zfNat.{u} m → (α = α₀ ∨ α ∈ α₀) →
          ∀ x ∈ apply T α₀, N ∈ x → x ∈ apply T α := by
      intro m
      induction m with
      | zero =>
        by_cases hex : ∃ α ∈ κ, apply e α = ∅ ∧ (α = α₀ ∨ α ∈ α₀)
        · obtain ⟨α, hα, heα, hle⟩ := hex
          rcases hle with rfl | hlt
          · refine ⟨∅, ZFSet.omega_zero, fun α' hα' hsub _ x hx _ => ?_⟩
            have he' : apply e α' = ∅ := by
              ext z; simp only [ZFSet.notMem_empty, iff_false]
              exact fun h => ZFSet.notMem_empty _ (hsub h)
            rwa [heInj.apply_inj hα' hα (he'.trans heα.symm)]
          · obtain ⟨N, hN, hsub⟩ := (hT.2.2.2.1 α hα α₀ hα₀ hlt).1
            refine ⟨N, hN, fun α' hα' hsub' _ x hx hNx => ?_⟩
            have he' : apply e α' = ∅ := by
              ext z; simp only [ZFSet.notMem_empty, iff_false]
              exact fun h => ZFSet.notMem_empty _ (hsub' h)
            rw [heInj.apply_inj hα' hα (he'.trans heα.symm)]
            exact hsub x hx hNx
        · refine ⟨∅, ZFSet.omega_zero, fun α hα hsub hle _ _ _ => ?_⟩
          have heα : apply e α = ∅ := by
            ext z; simp only [ZFSet.notMem_empty, iff_false]
            exact fun h => ZFSet.notMem_empty _ (hsub h)
          exact (hex ⟨α, hα, heα, hle⟩).elim
      | succ m ih =>
        obtain ⟨N₁, hN₁, h1⟩ := ih
        by_cases hex : ∃ α ∈ κ, apply e α = zfNat.{u} (m + 1) ∧ (α = α₀ ∨ α ∈ α₀)
        · obtain ⟨α, hα, heα, hle⟩ := hex
          have hN2 : ∃ N₂ ∈ ZFSet.omega, ∀ x ∈ apply T α₀, N₂ ∈ x → x ∈ apply T α := by
            rcases hle with rfl | hlt
            · exact ⟨∅, ZFSet.omega_zero, fun _ hx _ => hx⟩
            · exact (hT.2.2.2.1 α hα α₀ hα₀ hlt).1
          obtain ⟨N₂, hN₂, h2⟩ := hN2
          obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hN₁
          obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hN₂
          refine ⟨zfNat.{u} (max n₁ n₂), zfNat_mem_omega _, fun α' hα' hsub hle' x hx hNx => ?_⟩
          obtain ⟨j, hj⟩ := mem_omega_iff.mp (apply_mem_codomain heInj.1 hα')
          have hjle : j ≤ m + 1 := by
            by_contra hgt
            exact ZFSet.mem_irrefl _ (hsub (hj ▸ zfNat_mem_iff.mpr (by omega : m + 1 < j)))
          obtain ⟨k', rfl⟩ := mem_omega_iff.mp ((hT.2.2.1 α₀ hα₀).1 hx)
          have hk'gt : max n₁ n₂ < k' := zfNat_mem_iff.mp hNx
          rcases Nat.lt_or_eq_of_le hjle with hlt | rfl
          · have hsub' : apply e α' ⊆ zfNat.{u} m := by
              rw [hj]; intro z hz
              obtain ⟨r, rfl⟩ := mem_omega_iff.mp
                (isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega j))
              exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
            exact h1 α' hα' hsub' hle' _ hx (zfNat_mem_iff.mpr (by omega))
          · rw [heInj.apply_inj hα' hα (hj.trans heα.symm)]
            exact h2 _ hx (zfNat_mem_iff.mpr (by omega))
        · refine ⟨N₁, hN₁, fun α' hα' hsub hle' x hx hNx => ?_⟩
          obtain ⟨j, hj⟩ := mem_omega_iff.mp (apply_mem_codomain heInj.1 hα')
          have hjle : j ≤ m + 1 := by
            by_contra hgt
            exact ZFSet.mem_irrefl _ (hsub (hj ▸ zfNat_mem_iff.mpr (by omega : m + 1 < j)))
          rcases Nat.lt_or_eq_of_le hjle with hlt | rfl
          · have hsub' : apply e α' ⊆ zfNat.{u} m := by
              rw [hj]; intro z hz
              obtain ⟨r, rfl⟩ := mem_omega_iff.mp
                (isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega j))
              exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
            exact h1 α' hα' hsub' hle' x hx hNx
          · exact (hex ⟨α', hα', hj, hle'⟩).elim
    obtain ⟨N, hN, hNspec⟩ := hthresh k
    obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨b₁, rfl⟩ := mem_omega_iff.mp hB
    obtain ⟨x, hxT, hxx⟩ := (hT.2.2.1 α₀ hα₀).2 (zfNat.{u} (max n₁ b₁)) (zfNat_mem_omega _)
    have hxw : x ∈ ZFSet.omega := (hT.2.2.1 α₀ hα₀).1 hxT
    obtain ⟨xv, rfl⟩ := mem_omega_iff.mp hxw
    have hxv : max n₁ b₁ < xv := zfNat_mem_iff.mp hxx
    exact ⟨zfNat.{u} xv, hxw, zfNat_mem_iff.mpr (by omega), fun α hα hsub =>
      hNspec α hα hsub (hmax₀ α hα hsub) _ hxT (zfNat_mem_iff.mpr (by omega))⟩

private def towerPickStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ T e n r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  let P : ZFSet.{u} → Prop := fun x =>
    x ∈ ZFSet.omega ∧ (∀ y ∈ ran r, y ∈ x) ∧
    (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ n →
      ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a)
  if h : ∃ x, P x then
    let S : Set Ordinal.{u} := { γ | ∃ x, P x ∧ γ = x.rank }
    have hSne : S.Nonempty := let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩
    (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet
  else ∅

private theorem definable3_towerPickStep {κ T e : ZFSet.{u}}
    (hκM : κ ∈ M) (hTM : T ∈ M) (heM : e ∈ M) :
    Definable3 M (fun n r x => x = towerPickStep M κ T e n r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  have hPpred : Delta0Pred M (fun ρ =>
      ρ 0 ∈ ZFSet.omega ∧
      (∀ p ∈ ρ 2, ∀ u ∈ p, ∀ y ∈ u, (∃ v ∈ p, ∃ k ∈ v, p = ZFSet.pair k y) → y ∈ ρ 0) ∧
      (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ ρ 1 →
        ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → ρ 0 ∈ a)) :=
    (Delta0Pred.mem_const hW 0).and
      ((Delta0Pred.ball hTrans 2 (Delta0Pred.ball hTrans 0 (Delta0Pred.ball hTrans 0
        ((Delta0Pred.bex hTrans 2 (Delta0Pred.bex hTrans 0
          (Delta0Pred.isPair hTrans hNe 0 2 4))).imp (Delta0Pred.mem hNe 0 3))))).and
       (Delta0Pred.ball_const hTrans hκM (Delta0Pred.ball_const hTrans hW
         ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).imp
           ((Delta0Pred.subset hTrans hNe 0 3).imp
             (Delta0Pred.ball_const hTrans hPowW
               ((Delta0Pred.pair_mem_const hTrans hNe hTM 2 0).imp
                 (Delta0Pred.mem hNe 3 0))))))))
  have hPpred_iff : ∀ n r x,
      (x ∈ ZFSet.omega ∧
       (∀ p ∈ r, ∀ u ∈ p, ∀ y ∈ u, (∃ v ∈ p, ∃ k ∈ v, p = ZFSet.pair k y) → y ∈ x) ∧
       (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ n →
         ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a)) ↔
      (x ∈ ZFSet.omega ∧ (∀ y ∈ ran r, y ∈ x) ∧
       (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ n →
         ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a)) := by
    intro n r x
    refine and_congr_right fun _ => and_congr_left fun _ => ?_
    constructor
    · intro h y hy
      obtain ⟨k, hky⟩ := mem_ran.mp hy
      exact h (ZFSet.pair k y) hky {k, y} (ZFSet.mem_pair.mpr (Or.inr rfl)) y
        (ZFSet.mem_pair.mpr (Or.inr rfl))
        ⟨{k}, ZFSet.mem_pair.mpr (Or.inl rfl), k, ZFSet.mem_singleton.mpr rfl, rfl⟩
    · intro h p hpr _ _ y _ ⟨_, _, k, _, hpeq⟩
      exact h y (mem_ran.mpr ⟨k, hpeq ▸ hpr⟩)
  have hMin : Delta0Pred M (fun ρ =>
      ((ρ 2 ∈ ZFSet.omega ∧
        (∀ p ∈ ρ 1, ∀ u ∈ p, ∀ y ∈ u, (∃ v ∈ p, ∃ k ∈ v, p = ZFSet.pair k y) → y ∈ ρ 2) ∧
        (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ ρ 0 →
          ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → ρ 2 ∈ a)) ∧
       ∀ z ∈ ρ 2, ¬ (z ∈ ZFSet.omega ∧
        (∀ p ∈ ρ 1, ∀ u ∈ p, ∀ y ∈ u, (∃ v ∈ p, ∃ k ∈ v, p = ZFSet.pair k y) → y ∈ z) ∧
        (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ ρ 0 →
          ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → z ∈ a))) ∨
      ((∀ z ∈ ZFSet.omega, ¬ (z ∈ ZFSet.omega ∧
        (∀ p ∈ ρ 1, ∀ u ∈ p, ∀ y ∈ u, (∃ v ∈ p, ∃ k ∈ v, p = ZFSet.pair k y) → y ∈ z) ∧
        (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ ρ 0 →
          ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → z ∈ a))) ∧
       ρ 2 = ∅)) :=
    (((hPpred.reindex (fun | 0 => 2 | 1 => 0 | 2 => 1 | n => n)).and
      (Delta0Pred.ball hTrans 2
        (hPpred.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).not)).or
     ((Delta0Pred.ball_const hTrans hW
        (hPpred.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).not).and
      (Delta0Pred.isEmpty hTrans hNe 2))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hMin.toDefinable.of_iff fun ρ _ => ?_
  simp only [hPpred_iff]
  unfold towerPickStep
  dsimp only
  split_ifs with h
  · let S : Set Ordinal.{u} :=
      { γ | ∃ x, (x ∈ ZFSet.omega ∧ (∀ y ∈ ran (ρ 1), y ∈ x) ∧
        (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ ρ 0 →
          ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a)) ∧
        γ = x.rank }
    have hSne : S.Nonempty := let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩
    obtain ⟨x₀, hx₀P, hx₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hmin_eq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x₀ := by
      rw [hx₀r, (isOrdinal_omega.mem hx₀P.1).toZFSet_rank_eq]
    rw [hmin_eq]
    constructor
    · rintro (⟨hP2, hlt2⟩ | ⟨hno, _⟩)
      · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hP2.1)
          (isOrdinal_omega.mem hx₀P.1) with hlt | heq | hgt
        · exfalso
          exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨ρ 2, hP2, rfl⟩ (hx₀r ▸ ZFSet.rank_lt_of_mem hlt)
        · exact heq
        · exact (hlt2 x₀ hgt hx₀P).elim
      · exact (hno x₀ hx₀P.1 hx₀P).elim
    · intro heq
      rw [heq]
      left
      refine ⟨hx₀P, fun z hz hPz => ?_⟩
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨z, hPz, rfl⟩ (hx₀r ▸ ZFSet.rank_lt_of_mem hz)
  · constructor
    · rintro (⟨hP2, _⟩ | ⟨_, heq⟩)
      · exact (h ⟨ρ 2, hP2⟩).elim
      · exact heq
    · intro heq
      right
      exact ⟨fun z _ hPz => h ⟨z, hPz⟩, heq⟩

/-- Every tower in `M` has uncountable length: if `IsTowerIn M κ T`, then `¬ IsCountableIn M κ`. -/
theorem not_isCountableIn_of_isTowerIn {κ T : ZFSet.{u}} (hκM : κ ∈ M) (hTM : T ∈ M)
    (hT : IsTowerIn M κ T) : ¬ IsCountableIn M κ := by
  intro ⟨e, heM, heInj⟩
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let pickStep := towerPickStep M κ T e
  let seq := wfRecGraph pickStep ZFSet.omega
  have hGM : ∀ n ∈ M, ∀ r ∈ M, pickStep n r ∈ M := by
    intro n _ r _
    dsimp only [pickStep, towerPickStep]
    split_ifs with h
    · let S : Set Ordinal.{u} :=
        { γ | ∃ x, (x ∈ ZFSet.omega ∧ (∀ y ∈ ran r, y ∈ x) ∧
          (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ n →
            ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a)) ∧
          γ = x.rank }
      have hSne : S.Nonempty := let ⟨x, hx⟩ := h; ⟨x.rank, x, hx, rfl⟩
      obtain ⟨x₀, hx₀P, hx₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x₀ := by
        rw [hx₀r, (isOrdinal_omega.mem hx₀P.1).toZFSet_rank_eq]
      change (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet ∈ M
      rw [hminEq]
      exact hTrans hW hx₀P.1
    · exact TransitiveModel.empty_mem M
  have hseqM : seq ∈ M := by
    obtain ⟨f, hfM, haf, hdom⟩ :=
      exists_wfRecApprox_mem hGM (definable3_towerPickStep hκM hTM heM) hW
    have heq : seq = restrict f ZFSet.omega := by
      ext p; dsimp only [seq]; rw [mem_wfRecGraph, mem_restrict]
      constructor
      · rintro ⟨n, hn, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨haf.apply_eq hnd ▸ pair_apply_mem haf.1 hnd, n, hn, wfRec pickStep n, rfl⟩
      · rintro ⟨hpf, n, hn, w, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        have hweq : w = wfRec pickStep n :=
          (apply_eq_of_mem haf.1 hpf).symm.trans (haf.apply_eq hnd)
        exact ⟨n, hn, hweq ▸ rfl⟩
    rw [heq]; exact restrict_mem hfM hW
  have hseqFn : IsFunction seq := by
    refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨n, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨n, _, rfl⟩
    · obtain ⟨n₁, _, h1⟩ := mem_wfRecGraph.mp h1
      obtain ⟨n₂, _, h2⟩ := mem_wfRecGraph.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      rfl
  have hseqDom : dom seq = ZFSet.omega := by
    ext n; rw [mem_dom]
    constructor
    · rintro ⟨y, hy⟩
      obtain ⟨n', hn', hpair⟩ := mem_wfRecGraph.mp hy
      exact (ZFSet.pair_inj.mp hpair).1 ▸ hn'
    · intro hn; exact ⟨wfRec pickStep n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩⟩
  have hseqApp : ∀ n : ℕ, apply seq (zfNat.{u} n) = wfRec pickStep (zfNat.{u} n) := fun n =>
    apply_eq_of_mem hseqFn (mem_wfRecGraph.mpr ⟨zfNat.{u} n, zfNat_mem_omega n, rfl⟩)
  have hseqProps : ∀ n : ℕ,
      apply seq (zfNat.{u} n) ∈ ZFSet.omega ∧
      (∀ k < n, apply seq (zfNat.{u} k) ∈ apply seq (zfNat.{u} n)) ∧
      (∀ α ∈ κ, apply e α ⊆ zfNat.{u} n → apply seq (zfNat.{u} n) ∈ apply T α) := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      have hB : ∃ B ∈ ZFSet.omega, ∀ y ∈ ran (wfRecGraph pickStep (zfNat.{u} n)), y ∈ B := by
        cases n with
        | zero =>
          refine ⟨∅, ZFSet.omega_zero, fun y hy => ?_⟩
          obtain ⟨k, hky⟩ := mem_ran.mp hy
          obtain ⟨k', hk', _⟩ := mem_wfRecGraph.mp hky
          exact (ZFSet.notMem_empty _ hk').elim
        | succ m =>
          have hm := ih m (Nat.lt_succ_self m)
          refine ⟨insert (apply seq (zfNat.{u} m)) (apply seq (zfNat.{u} m)),
            ZFSet.omega_succ hm.1, fun y hy => ?_⟩
          obtain ⟨k, hky⟩ := mem_ran.mp hy
          obtain ⟨k', hk', hpair⟩ := mem_wfRecGraph.mp hky
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive.mem_trans hk' (zfNat_mem_omega (m + 1)))
          rw [← hseqApp j]
          rcases Nat.lt_succ_iff_lt_or_eq.mp (zfNat_mem_iff.mp hk') with hlt | rfl
          · exact ZFSet.mem_insert_of_mem _ (hm.2.1 j hlt)
          · exact ZFSet.mem_insert _ _
      obtain ⟨B, hBw, hBgt⟩ := hB
      obtain ⟨x₀, hx₀w, hx₀B, hx₀T⟩ := tower_step_bound hT heInj (zfNat_mem_omega n) hBw
      have hex : ∃ x, x ∈ ZFSet.omega ∧ (∀ y ∈ ran (wfRecGraph pickStep (zfNat.{u} n)), y ∈ x) ∧
          (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ zfNat.{u} n →
            ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a) := by
        refine ⟨x₀, hx₀w, fun y hy =>
            (isOrdinal_omega.mem hx₀w).isTransitive.mem_trans (hBgt y hy) hx₀B,
          fun α hα m _ hαm hmn a _ hαa => ?_⟩
        have hmeq : apply e α = m := apply_eq_of_mem (isFunction_of_isFunc heInj.1) hαm
        have haeq : apply T α = a := apply_eq_of_mem (isFunction_of_isFunc hT.2.1) hαa
        rw [← haeq]; exact hx₀T α hα (hmeq ▸ hmn)
      rw [hseqApp n, wfRec_eq]
      dsimp only [pickStep, towerPickStep]
      split_ifs with hcond
      swap
      · exact (hcond hex).elim
      let S : Set Ordinal.{u} :=
        { γ | ∃ x, (x ∈ ZFSet.omega ∧ (∀ y ∈ ran (wfRecGraph pickStep (zfNat.{u} n)), y ∈ x) ∧
          (∀ α ∈ κ, ∀ m ∈ ZFSet.omega, ZFSet.pair α m ∈ e → m ⊆ zfNat.{u} n →
            ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ T → x ∈ a)) ∧
          γ = x.rank }
      have hSne : S.Nonempty := let ⟨x, hx⟩ := hcond; ⟨x.rank, x, hx, rfl⟩
      obtain ⟨x, hxP, hxr⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet = x := by
        rw [hxr, (isOrdinal_omega.mem hxP.1).toZFSet_rank_eq]
      rw [hminEq]
      refine ⟨hxP.1, fun k hkn => ?_, fun α hα hsub => ?_⟩
      · rw [hseqApp k]
        exact hxP.2.1 _ (mem_ran.mpr ⟨zfNat.{u} k,
          mem_wfRecGraph.mpr ⟨zfNat.{u} k, zfNat_mem_iff.mpr hkn, rfl⟩⟩)
      · exact hxP.2.2 α hα (apply e α) (apply_mem_codomain heInj.1 hα)
          (pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hα))
          hsub (apply T α) (apply_mem_codomain hT.2.1 hα)
          (pair_apply_mem (isFunction_of_isFunc hT.2.1) ((dom_eq_of_isFunc hT.2.1).symm ▸ hα))
  have hranSub : ran seq ⊆ ZFSet.omega := by
    intro x hx
    obtain ⟨w, hwx⟩ := mem_ran.mp hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hseqDom ▸ mem_dom.mpr ⟨x, hwx⟩)
    rw [← apply_eq_of_mem hseqFn hwx]
    exact (hseqProps n).1
  have hranInf : IsInfiniteSubOmega (ran seq) := by
    refine ⟨hranSub, fun N hN => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
    have hge : ∀ n : ℕ, zfNat.{u} n ⊆ apply seq (zfNat.{u} n) := by
      intro n
      induction n with
      | zero => exact ZFSet.empty_subset _
      | succ n ih =>
        intro z hz
        have hlt := (hseqProps (n + 1)).2.1 n (Nat.lt_succ_self n)
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hzn
        · have hord := isOrdinal_omega.mem (hseqProps (n + 1)).1
          have hordn := isOrdinal_omega.mem (hseqProps n).1
          rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem (zfNat_mem_omega n)) hordn
            with h1 | heq | h2
          · exact hord.isTransitive.mem_trans h1 hlt
          · rwa [heq]
          · exact (ZFSet.mem_irrefl _ (ih h2)).elim
        · exact (isOrdinal_omega.mem (hseqProps (n + 1)).1).isTransitive.mem_trans (ih hzn) hlt
    refine ⟨apply seq (zfNat.{u} (k + 1)),
      mem_ran.mpr ⟨zfNat.{u} (k + 1), pair_apply_mem hseqFn (hseqDom ▸ zfNat_mem_omega (k + 1))⟩,
      hge (k + 1) (ZFSet.mem_insert _ _)⟩
  obtain ⟨α, hακ, hnotSub⟩ := hT.2.2.2.2 (ran seq)
    ((TransitiveModel.mem_powersetIn hW).mpr ⟨ran_mem hseqM, hranSub⟩) hranInf
  apply hnotSub
  obtain ⟨m, hm⟩ := mem_omega_iff.mp (apply_mem_codomain heInj.1 hακ)
  refine ⟨apply seq (zfNat.{u} m), (hseqProps m).1, fun x hx hgt => ?_⟩
  obtain ⟨w, hwx⟩ := mem_ran.mp hx
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hseqDom ▸ mem_dom.mpr ⟨x, hwx⟩)
  have hxeq : x = apply seq (zfNat.{u} n) := (apply_eq_of_mem hseqFn hwx).symm
  rw [hxeq] at hgt ⊢
  have hmn : m < n := by
    by_contra hle
    rcases Nat.lt_or_eq_of_le (Nat.not_lt.mp hle) with hlt | rfl
    · exact ZFSet.mem_asymm hgt ((hseqProps m).2.1 n hlt)
    · exact ZFSet.mem_irrefl _ hgt
  refine (hseqProps n).2.2 α hακ ?_
  rw [hm]
  intro z hz
  obtain ⟨r, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega m))
  exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)

/-- `CH` implies `𝔱 = 𝔠` (every tower has length `≥ ω₁ = 𝔠`). -/
theorem chIn_implies_towerNumberEqContinuumIn (hCH : CHIn M) : TowerNumberEqContinuumIn M := by
  intro κ hκM hκOrd ⟨T, hTM, hT⟩
  have hunc : ¬ IsCountableIn M κ := not_isCountableIn_of_isTowerIn hκM hTM hT
  have h1sub : aleph1In M ⊆ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In (M := M)) hκOrd with hlt | rfl | hgt
    · exact hκOrd.isTransitive _ hlt
    · exact fun _ h => h
    · exact (hunc (isCountableIn_of_mem_aleph1In hgt)).elim
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    aleph1In_mem hκM hCH (hasInjectionIn_of_subset aleph1In_mem h1sub)

/-- `♢` implies `CH` (every subset of `ω` appears as `D_α` for some `α ∈ ω₁^M`). -/
theorem diamondIn_implies_chIn (hD : DiamondIn M) : CHIn M := by
  obtain ⟨D, hDM, hDFunc, _, hDstat⟩ := hD
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  have hPow1 : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem aleph1In_mem
  -- Every `A ∈ 𝒫^M(ω)` is a subset of `ω ⊆ ω₁^M`, so `{ α ∈ ω₁ | D(α) = A ∩ α }` meets the club
  -- `{ α ∈ ω₁ | ω ∈ α }`, giving `α ∈ ω₁` with `D(α) = A ∩ α = A`!
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let Cw := ZFSet.sep (fun α => ZFSet.omega ∈ α) (aleph1In M)
  have hCwM : Cw ∈ M := by
    have hP : Definable1 M (fun α => ZFSet.omega ∈ α) :=
      ((Delta0Pred.mem hNe 0 1).spec hW).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP aleph1In_mem
  have hCwClub : IsClubIn M Cw := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_, fun α hα _ hlim => ?_⟩
    · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα) isOrdinal_omega with
        hlt | rfl | hgt
      · exact ⟨insert ZFSet.omega ZFSet.omega,
          ZFSet.mem_sep.mpr ⟨isLimitOrdinal_aleph1In.2.2 _ omega_mem_aleph1In,
            ZFSet.mem_insert _ _⟩,
          ZFSet.mem_insert_of_mem _ hlt⟩
      · exact ⟨insert ZFSet.omega ZFSet.omega,
          ZFSet.mem_sep.mpr ⟨isLimitOrdinal_aleph1In.2.2 _ omega_mem_aleph1In,
            ZFSet.mem_insert _ _⟩,
          ZFSet.mem_insert _ _⟩
      · exact ⟨insert α α,
          ZFSet.mem_sep.mpr ⟨isLimitOrdinal_aleph1In.2.2 _ hα, ZFSet.mem_insert_of_mem _ hgt⟩,
          ZFSet.mem_insert _ _⟩
    · obtain ⟨γ, hγC, _, hγα⟩ := hlim ∅ (by
        rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty (isOrdinal_aleph1In.mem hα)
          with h | heq | h
        · exact h
        · exact (‹α ≠ ∅› heq.symm).elim
        · exact (ZFSet.notMem_empty _ h).elim)
      exact ZFSet.mem_sep.mpr ⟨hα,
        (isOrdinal_aleph1In.mem hα).isTransitive.mem_trans (ZFSet.mem_sep.mp hγC).2 hγα⟩
  -- So `D` restricted/adjusted to `𝒫^M(ω)` is a surjection `ω₁^M ↠ 𝒫^M(ω)`!
  have hsurj : HasSurjectionIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) := by
    let D' := ZFSet.sep (fun pr =>
        ∃ α ∈ aleph1In M, ∃ y ∈ TransitiveModel.powersetIn M ZFSet.omega,
          pr = ZFSet.pair α y ∧
          ((ZFSet.pair α y ∈ D) ∨
            (y = ∅ ∧ ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∉ D)))
      (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega))
    have hD'M : D' ∈ M := by
      have hP : Definable1 M (fun pr =>
          ∃ α ∈ aleph1In M, ∃ y ∈ TransitiveModel.powersetIn M ZFSet.omega,
            pr = ZFSet.pair α y ∧
            ((ZFSet.pair α y ∈ D) ∨ (y = ∅ ∧ ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega,
              ZFSet.pair α a ∉ D))) :=
        (Delta0Pred.bex_const hTrans aleph1In_mem (Delta0Pred.bex_const hTrans hPowW
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            ((Delta0Pred.pair_mem_const hTrans hNe hDM 1 0).or
              ((Delta0Pred.isEmpty hTrans hNe 0).and
                (Delta0Pred.ball_const hTrans hPowW
                  (Delta0Pred.pair_mem_const hTrans hNe hDM 2 0).not)))))).toDefinable
      exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem aleph1In_mem hPowW)
    have hD'mem : ∀ α y, ZFSet.pair α y ∈ D' ↔
        α ∈ aleph1In M ∧ y ∈ TransitiveModel.powersetIn M ZFSet.omega ∧
        (ZFSet.pair α y ∈ D ∨ (y = ∅ ∧ ∀ a ∈ TransitiveModel.powersetIn M ZFSet.omega,
          ZFSet.pair α a ∉ D)) := by
      intro α y; simp only [D', ZFSet.mem_sep, ZFSet.pair_mem_prod]
      exact ⟨fun ⟨⟨hα, hy⟩, α', _, y', _, hp, h⟩ => by
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hα, hy, h⟩,
        fun ⟨hα, hy, h⟩ => ⟨⟨hα, hy⟩, α, hα, y, hy, rfl, h⟩⟩
    have h0Pow : (∅ : ZFSet.{u}) ∈ TransitiveModel.powersetIn M ZFSet.omega :=
      (TransitiveModel.mem_powersetIn hW).mpr ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩
    refine ⟨D', hD'M, ⟨ZFSet.sep_subset, fun α hα => ?_⟩, fun A hA => ?_⟩
    · by_cases hex : ∃ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α a ∈ D
      · obtain ⟨a, haP, hαa⟩ := hex
        refine ⟨a, (hD'mem _ _).mpr ⟨hα, haP, Or.inl hαa⟩, fun y hy => ?_⟩
        obtain ⟨_, _, h1 | ⟨_, hnone⟩⟩ := (hD'mem _ _).mp hy
        · exact (isFunction_of_isFunc hDFunc).2 α y a h1 hαa
        · exact (hnone a haP hαa).elim
      · push Not at hex
        refine ⟨∅, (hD'mem _ _).mpr ⟨hα, h0Pow, Or.inr ⟨rfl, hex⟩⟩, fun y hy => ?_⟩
        obtain ⟨_, hyP, h1 | ⟨rfl, _⟩⟩ := (hD'mem _ _).mp hy
        · exact (hex y hyP h1).elim
        · rfl
    · obtain ⟨hAM, hAsub⟩ := (TransitiveModel.mem_powersetIn hW).mp hA
      have hA1 : A ∈ TransitiveModel.powersetIn M (aleph1In M) :=
        (TransitiveModel.mem_powersetIn aleph1In_mem).mpr
          ⟨hAM, fun z hz => omega_subset_aleph1In (hAsub hz)⟩
      obtain ⟨α, hαS, hαC⟩ := (hDstat A hA1).2 Cw hCwM hCwClub
      obtain ⟨hα1, hDα⟩ := ZFSet.mem_sep.mp hαS
      have hWα : ZFSet.omega ∈ α := (ZFSet.mem_sep.mp hαC).2
      have hAinter : A ∩ α = A := by
        ext z; rw [ZFSet.mem_inter]
        exact ⟨And.left, fun hz =>
          ⟨hz, (isOrdinal_aleph1In.mem hα1).isTransitive.mem_trans (hAsub hz) hWα⟩⟩
      rw [hAinter] at hDα
      have hαA : ZFSet.pair α A ∈ D :=
        hDα ▸ pair_apply_mem (isFunction_of_isFunc hDFunc) ((dom_eq_of_isFunc hDFunc).symm ▸ hα1)
      exact ⟨α, hα1, (hD'mem _ _).mpr ⟨hα1, hA, Or.inl hαA⟩⟩
  exact chIn_iff_hasSurjectionIn.mpr hsurj

end TopologyByExample.Forcing

end

end _Consolidated_002

-- Source: TopologyByExample.Forcing.Bridge.Universe
section _Consolidated_003

/-!
# The ambient universe as a transitive model

The forcing library states its set-theoretic notions relative to a transitive model
`M : Set ZFSet.{u}`: power sets computed in `M`, injections belonging to `M`, the cardinal
successor computed in `M`, and so on. The whole universe `Set.univ : Set ZFSet.{u}` is such a
model (`instTransitiveModelUniv`). This file computes the relativised notions at `Set.univ` in
terms of Mathlib's `ZFSet`, `Ordinal` and `Cardinal`, and supplies the translations between
von Neumann ordinals and Mathlib's ordinal types that are needed to compare the library's
internal axioms with the Lean-level statements used elsewhere.

## Main results

* `powersetIn_univ`: the power set computed in the universe is `ZFSet.powerset`.
* `hasInjectionIn_univ_iff`: an injection in the universe exists iff `card a ≤ card b`.
* `isCountableIn_univ_iff`: countable in the universe iff `card a ≤ ℵ₀`.
* `cardSuccIn_univ`: the cardinal successor in the universe is the initial ordinal of
  `succ (card a)`.
* `alephNatIn_univ`, `aleph1In_univ`, `aleph2In_univ`, `alephOmegaIn_univ`: the alephs computed
  in the universe are the von Neumann `ω_n`, `ω₁`, `ω₂` and `ω_ω`.
* `card_powerset_omega`: `card 𝒫(ω) = 𝔠`.
* `toZFSetOrderIso`: the order isomorphism between `o.ToType` and the elements of
  `o.toZFSet`; `aleph1InUnivOrderIso` its instance for `ω₁` and `aleph1In Set.univ`.
* `subsetEquivSet`, `setEquivSubset`: `ZFSet` subsets of a set against `Set`s of its elements.
* `funGraph`: the graph of a Lean function on the elements of a set, as a `ZFSet` function.
* `isLimitOrdinal_toZFSet_iff`: the library's limit ordinals are Mathlib's successor limits.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

universe u

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

/-! ### Power sets, injections and countability -/

/-- The power set computed in the universe is the power set. -/
theorem powersetIn_univ (x : ZFSet.{u}) :
    TransitiveModel.powersetIn (Set.univ : Set ZFSet.{u}) x = ZFSet.powerset x := by
  ext y
  rw [TransitiveModel.mem_powersetIn (Set.mem_univ x), ZFSet.mem_powerset]
  exact ⟨fun h => h.2, fun h => ⟨Set.mem_univ y, h⟩⟩

theorem mem_powersetIn_univ {x y : ZFSet.{u}} :
    y ∈ TransitiveModel.powersetIn (Set.univ : Set ZFSet.{u}) x ↔ y ⊆ x := by
  rw [powersetIn_univ, ZFSet.mem_powerset]

/-- An injection coded by a `ZFSet` gives an inequality of cardinals. -/
theorem card_le_of_isInjection {a b f : ZFSet.{u}} (hf : IsInjection a b f) :
    ZFSet.card a ≤ ZFSet.card b := by
  classical
  have hfun := hf.1.2
  let g : a → b := fun x =>
    ⟨Classical.choose (hfun x.val x.property).exists,
      (ZFSet.pair_mem_prod.mp (hf.1.1 (Classical.choose_spec (hfun x.val x.property).exists))).2⟩
  have hg : Function.Injective g := by
    intro x₁ x₂ h
    have h₁ := Classical.choose_spec (hfun x₁.val x₁.property).exists
    have h₂ := Classical.choose_spec (hfun x₂.val x₂.property).exists
    have hv : Classical.choose (hfun x₁.val x₁.property).exists =
        Classical.choose (hfun x₂.val x₂.property).exists := congrArg Subtype.val h
    rw [hv] at h₁
    exact Subtype.ext
      (hf.2 _ x₁.property _ x₂.property _ (ZFSet.pair_mem_prod.mp (hf.1.1 h₂)).2 h₁ h₂)
  have := Cardinal.mk_le_of_injective hg
  rwa [ZFSet.cardinalMk_coe_sort, ZFSet.cardinalMk_coe_sort, Cardinal.lift_le] at this

/-- An inequality of cardinals gives an injection coded by a `ZFSet`. -/
theorem isInjection_of_card_le {a b : ZFSet.{u}} (h : ZFSet.card a ≤ ZFSet.card b) :
    ∃ f, IsInjection a b f := by
  classical
  have h' : #a ≤ #b := by
    rw [ZFSet.cardinalMk_coe_sort, ZFSet.cardinalMk_coe_sort, Cardinal.lift_le]; exact h
  obtain ⟨e⟩ := h'
  refine ⟨ZFSet.range (fun x : a => ZFSet.pair x.val (e x).val), ⟨⟨?_, ?_⟩, ?_⟩⟩
  · intro p hp
    obtain ⟨x, rfl⟩ := ZFSet.mem_range.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨x.property, (e x).property⟩
  · intro z hz
    refine ⟨(e ⟨z, hz⟩).val, ZFSet.mem_range.mpr ⟨⟨z, hz⟩, rfl⟩, ?_⟩
    intro w hw
    obtain ⟨x, hx⟩ := ZFSet.mem_range.mp hw
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hx
    subst h1; rw [← h2]
  · intro x₁ _ x₂ _ y _ h₁ h₂
    obtain ⟨z₁, hz₁⟩ := ZFSet.mem_range.mp h₁
    obtain ⟨z₂, hz₂⟩ := ZFSet.mem_range.mp h₂
    obtain ⟨e₁, f₁⟩ := ZFSet.pair_inj.mp hz₁
    obtain ⟨e₂, f₂⟩ := ZFSet.pair_inj.mp hz₂
    have : z₁ = z₂ := e.injective (Subtype.ext (f₁.trans f₂.symm))
    rw [← e₁, ← e₂, this]

/-- In the universe, `a` injects into `b` iff `card a ≤ card b`. -/
theorem hasInjectionIn_univ_iff {a b : ZFSet.{u}} :
    HasInjectionIn (Set.univ : Set ZFSet.{u}) a b ↔ ZFSet.card a ≤ ZFSet.card b :=
  ⟨fun ⟨_, _, hf⟩ => card_le_of_isInjection hf,
    fun h => let ⟨f, hf⟩ := isInjection_of_card_le h; ⟨f, Set.mem_univ f, hf⟩⟩

/-- The von Neumann `ω` is the `ZFSet` of the ordinal `ω`. Proved here from `zfNat_eq_toZFSet`
to keep this file's imports small (the library also has `omega0_toZFSet_eq_omega`). -/
private theorem omega0_toZFSet' : (ω : Ordinal.{u}).toZFSet = ZFSet.omega.{u} := by
  ext x
  rw [Ordinal.mem_toZFSet_iff, mem_omega_iff]
  constructor
  · rintro ⟨a, ha, rfl⟩
    obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.mp ha
    exact ⟨n, (zfNat_eq_toZFSet n).symm⟩
  · rintro ⟨n, rfl⟩
    exact ⟨n, Ordinal.natCast_lt_omega0 n, (zfNat_eq_toZFSet n).symm⟩

theorem card_omega : ZFSet.card ZFSet.omega.{u} = ℵ₀ := by
  rw [← omega0_toZFSet', Ordinal.card_toZFSet, Ordinal.card_omega0]

/-- In the universe, `a` is countable iff `card a ≤ ℵ₀`. -/
theorem isCountableIn_univ_iff {a : ZFSet.{u}} :
    IsCountableIn (Set.univ : Set ZFSet.{u}) a ↔ ZFSet.card a ≤ ℵ₀ := by
  rw [IsCountableIn, hasInjectionIn_univ_iff, card_omega]

/-- `card 𝒫(ω) = 𝔠`. -/
theorem card_powerset_omega :
    ZFSet.card (ZFSet.powerset ZFSet.omega.{u}) = Cardinal.continuum.{u} := by
  rw [ZFSet.card_powerset, card_omega, Cardinal.two_power_aleph0]

/-! ### Alephs -/

/-- The cardinal successor computed in the universe is the initial ordinal of `succ (card a)`. -/
theorem cardSuccIn_univ (a : ZFSet.{u}) :
    cardSuccIn (Set.univ : Set ZFSet.{u}) a = (Order.succ (ZFSet.card a)).ord.toZFSet := by
  symm
  refine eq_cardSuccIn_of_char (Set.mem_univ a) (ZFSet.isOrdinal_toZFSet _) ?_ ?_
  · rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet, Cardinal.card_ord, not_le]
    exact Order.lt_succ _
  · intro α hα
    obtain ⟨o, ho, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hα
    rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet]
    exact Order.lt_succ_iff.mp (Cardinal.lt_ord.mp ho)

/-- `ℵ_n` computed in the universe is the von Neumann `ω_n`. -/
theorem alephNatIn_univ (n : ℕ) :
    alephNatIn (Set.univ : Set ZFSet.{u}) n = (ω_ (n : Ordinal.{u})).toZFSet := by
  induction n with
  | zero => rw [alephNatIn_zero, Nat.cast_zero, Ordinal.omega_zero, omega0_toZFSet']
  | succ n ih =>
    rw [alephNatIn, ih, cardSuccIn_univ, Ordinal.card_toZFSet, Ordinal.card_omega,
      Cardinal.succ_aleph, Cardinal.ord_aleph, Nat.cast_succ]

theorem card_alephNatIn_univ (n : ℕ) :
    ZFSet.card (alephNatIn (Set.univ : Set ZFSet.{u}) n) = ℵ_ (n : Ordinal.{u}) := by
  rw [alephNatIn_univ, Ordinal.card_toZFSet, Ordinal.card_omega]

/-- `ω₁` computed in the universe is the von Neumann `ω₁`. -/
theorem aleph1In_univ :
    aleph1In (Set.univ : Set ZFSet.{u}) = (Ordinal.omega.{u} 1).toZFSet := by
  rw [← alephNatIn_one, alephNatIn_univ, Nat.cast_one]

/-- `ω₂` computed in the universe is the von Neumann `ω₂`. -/
theorem aleph2In_univ :
    aleph2In (Set.univ : Set ZFSet.{u}) = (Ordinal.omega.{u} 2).toZFSet := by
  rw [← alephNatIn_two, alephNatIn_univ, Nat.cast_ofNat]

theorem card_aleph1In_univ :
    ZFSet.card (aleph1In (Set.univ : Set ZFSet.{u})) = Cardinal.aleph 1 := by
  rw [aleph1In_univ, Ordinal.card_toZFSet, Ordinal.card_omega]

theorem card_aleph2In_univ :
    ZFSet.card (aleph2In (Set.univ : Set ZFSet.{u})) = Cardinal.aleph 2 := by
  rw [aleph2In_univ, Ordinal.card_toZFSet, Ordinal.card_omega]

/-- `ℵ_ω` computed in the universe is the von Neumann `ω_ω`. -/
theorem alephOmegaIn_univ :
    alephOmegaIn (Set.univ : Set ZFSet.{u}) = (ω_ (ω : Ordinal.{u})).toZFSet := by
  ext x
  rw [mem_alephOmegaIn_iff, Ordinal.mem_toZFSet_iff,
    ← Ordinal.apply_omega0_of_isNormal Ordinal.isNormal_omega]
  simp_rw [alephNatIn_univ, Ordinal.mem_toZFSet_iff]
  constructor
  · rintro ⟨n, a, ha, rfl⟩
    exact ⟨a, ha.trans_le (Ordinal.le_iSup (fun n : ℕ => ω_ (n : Ordinal.{u})) n), rfl⟩
  · rintro ⟨a, ha, rfl⟩
    obtain ⟨n, hn⟩ := Ordinal.lt_iSup_iff.mp ha
    exact ⟨n, a, hn, rfl⟩

theorem card_alephOmegaIn_univ :
    ZFSet.card (alephOmegaIn (Set.univ : Set ZFSet.{u})) = ℵ_ (ω : Ordinal.{u}) := by
  rw [alephOmegaIn_univ, Ordinal.card_toZFSet, Ordinal.card_omega]

/-! ### Ordinal types and von Neumann ordinals -/

/-- The elements of the von Neumann ordinal `o.toZFSet`, ordered by `⊆`, are order isomorphic to
`o.ToType`: the element `a` corresponds to the von Neumann ordinal of its position. -/
def toZFSetOrderIso (o : Ordinal.{u}) : o.ToType ≃o {x : ZFSet.{u} // x ∈ o.toZFSet} :=
  Ordinal.ToType.mk.symm.trans
    { toFun b := ⟨(b : Ordinal.{u}).toZFSet, Ordinal.toZFSet_mem_toZFSet_iff.2 b.property⟩
      invFun x := ⟨x.val.rank, by
        obtain ⟨a, ha, h⟩ := Ordinal.mem_toZFSet_iff.mp x.property
        rw [← h, Ordinal.rank_toZFSet]
        exact ha⟩
      left_inv b := Subtype.ext (Ordinal.rank_toZFSet _)
      right_inv x := by
        obtain ⟨a, _, h⟩ := Ordinal.mem_toZFSet_iff.mp x.property
        exact Subtype.ext (by simp only [← h, Ordinal.rank_toZFSet])
      map_rel_iff' {b c} := by
        change (b : Ordinal.{u}).toZFSet ⊆ (c : Ordinal.{u}).toZFSet ↔ b ≤ c
        rw [Ordinal.toZFSet_subset_toZFSet_iff]
        rfl }

theorem coe_toZFSetOrderIso (o : Ordinal.{u}) (a : o.ToType) :
    (toZFSetOrderIso o a : ZFSet.{u}) = (Ordinal.ToType.mk.symm a : Ordinal.{u}).toZFSet :=
  rfl

theorem coe_toZFSetOrderIso_mk (o : Ordinal.{u}) (b : Set.Iio o) :
    (toZFSetOrderIso o (Ordinal.ToType.mk b) : ZFSet.{u}) = (b : Ordinal.{u}).toZFSet := by
  rw [coe_toZFSetOrderIso, OrderIso.symm_apply_apply]

/-- The order of `o.ToType` is membership of the corresponding von Neumann ordinals. -/
theorem toZFSetOrderIso_mem_iff {o : Ordinal.{u}} {a b : o.ToType} :
    (toZFSetOrderIso o a : ZFSet.{u}) ∈ (toZFSetOrderIso o b : ZFSet.{u}) ↔ a < b := by
  rw [coe_toZFSetOrderIso, coe_toZFSetOrderIso, Ordinal.toZFSet_mem_toZFSet_iff,
    Subtype.coe_lt_coe, OrderIso.lt_iff_lt]

theorem toZFSetOrderIso_subset_iff {o : Ordinal.{u}} {a b : o.ToType} :
    (toZFSetOrderIso o a : ZFSet.{u}) ⊆ (toZFSetOrderIso o b : ZFSet.{u}) ↔ a ≤ b := by
  rw [coe_toZFSetOrderIso, coe_toZFSetOrderIso, Ordinal.toZFSet_subset_toZFSet_iff,
    Subtype.coe_le_coe, OrderIso.le_iff_le]

theorem toZFSetOrderIso_injective {o : Ordinal.{u}} {a b : o.ToType}
    (h : (toZFSetOrderIso o a : ZFSet.{u}) = (toZFSetOrderIso o b : ZFSet.{u})) : a = b :=
  (toZFSetOrderIso o).injective (Subtype.ext h)

theorem exists_toZFSetOrderIso_eq {o : Ordinal.{u}} {x : ZFSet.{u}} (hx : x ∈ o.toZFSet) :
    ∃ a : o.ToType, (toZFSetOrderIso o a : ZFSet.{u}) = x :=
  ⟨(toZFSetOrderIso o).symm ⟨x, hx⟩, by simp only [OrderIso.apply_symm_apply]⟩

/-- `toZFSetOrderIso` with its target rewritten along an equation `X = o.toZFSet`. -/
def toZFSetOrderIsoOfEq {o : Ordinal.{u}} {X : ZFSet.{u}} (h : X = o.toZFSet) :
    o.ToType ≃o {x : ZFSet.{u} // x ∈ X} :=
  h ▸ toZFSetOrderIso o

@[simp]
theorem coe_toZFSetOrderIsoOfEq {o : Ordinal.{u}} {X : ZFSet.{u}} (h : X = o.toZFSet)
    (a : o.ToType) : (toZFSetOrderIsoOfEq h a : ZFSet.{u}) = toZFSetOrderIso o a := by
  subst h; rfl

/-- The elements of `ω₁` computed in the universe, ordered by `⊆` (equivalently by `∈`), are
order isomorphic to `(ω₁).ToType`. -/
def aleph1InUnivOrderIso :
    (Ordinal.omega.{u} 1).ToType ≃o {x : ZFSet.{u} // x ∈ aleph1In (Set.univ : Set ZFSet.{u})} :=
  toZFSetOrderIsoOfEq aleph1In_univ

theorem coe_aleph1InUnivOrderIso (a : (Ordinal.omega.{u} 1).ToType) :
    (aleph1InUnivOrderIso a : ZFSet.{u}) = toZFSetOrderIso _ a :=
  coe_toZFSetOrderIsoOfEq _ a

theorem aleph1InUnivOrderIso_mem_iff {a b : (Ordinal.omega.{u} 1).ToType} :
    (aleph1InUnivOrderIso a : ZFSet.{u}) ∈ (aleph1InUnivOrderIso b : ZFSet.{u}) ↔ a < b := by
  rw [coe_aleph1InUnivOrderIso, coe_aleph1InUnivOrderIso, toZFSetOrderIso_mem_iff]

/-! ### Subsets -/

/-- The `ZFSet` subsets of `x` correspond to the `Set`s of elements of `x`. -/
def subsetEquivSet (x : ZFSet.{u}) :
    {A : ZFSet.{u} // A ⊆ x} ≃ Set {y : ZFSet.{u} // y ∈ x} where
  toFun A := {y | y.val ∈ A.val}
  invFun S := ⟨ZFSet.sep (fun y => ∃ h : y ∈ x, (⟨y, h⟩ : {y : ZFSet.{u} // y ∈ x}) ∈ S) x,
    ZFSet.sep_subset⟩
  left_inv A := by
    refine Subtype.ext (ZFSet.ext fun y => ?_)
    simp only [ZFSet.mem_sep, Set.mem_ofPred_eq]
    exact ⟨fun ⟨_, _, h⟩ => h, fun h => ⟨A.property h, A.property h, h⟩⟩
  right_inv S := by
    ext y
    simp only [ZFSet.mem_sep, Set.mem_ofPred_eq]
    exact ⟨fun ⟨_, _, h⟩ => h, fun h => ⟨y.property, y.property, h⟩⟩

@[simp]
theorem mem_subsetEquivSet {x : ZFSet.{u}} {A : {A : ZFSet.{u} // A ⊆ x}}
    {y : {y : ZFSet.{u} // y ∈ x}} : y ∈ subsetEquivSet x A ↔ y.val ∈ A.val :=
  Iff.rfl

@[simp]
theorem mem_subsetEquivSet_symm {x : ZFSet.{u}} {S : Set {y : ZFSet.{u} // y ∈ x}}
    {y : ZFSet.{u}} : y ∈ ((subsetEquivSet x).symm S : ZFSet.{u}) ↔ ∃ h : y ∈ x, ⟨y, h⟩ ∈ S := by
  simp only [subsetEquivSet, Equiv.coe_fn_symm_mk, ZFSet.mem_sep]
  exact ⟨fun ⟨_, h⟩ => h, fun ⟨hx, h⟩ => ⟨hx, hx, h⟩⟩

/-- Subsets of `o.ToType` correspond to `ZFSet` subsets of the von Neumann ordinal `o.toZFSet`,
along `toZFSetOrderIso`. -/
def setEquivSubset (o : Ordinal.{u}) : Set o.ToType ≃ {A : ZFSet.{u} // A ⊆ o.toZFSet} :=
  (Equiv.setCongr (toZFSetOrderIso o).toEquiv).trans (subsetEquivSet o.toZFSet).symm

theorem mem_setEquivSubset {o : Ordinal.{u}} {A : Set o.ToType} {y : ZFSet.{u}} :
    y ∈ (setEquivSubset o A : ZFSet.{u}) ↔ ∃ a ∈ A, (toZFSetOrderIso o a : ZFSet.{u}) = y := by
  simp only [setEquivSubset, Equiv.trans_apply, mem_subsetEquivSet_symm, Equiv.setCongr_apply,
    Set.mem_image]
  constructor
  · rintro ⟨_, a, ha, he⟩
    exact ⟨a, ha, congrArg Subtype.val he⟩
  · rintro ⟨a, ha, rfl⟩
    exact ⟨(toZFSetOrderIso o a).property, a, ha, rfl⟩

@[simp]
theorem toZFSetOrderIso_mem_setEquivSubset_iff {o : Ordinal.{u}} {A : Set o.ToType}
    {a : o.ToType} :
    (toZFSetOrderIso o a : ZFSet.{u}) ∈ (setEquivSubset o A : ZFSet.{u}) ↔ a ∈ A := by
  rw [mem_setEquivSubset]
  exact ⟨fun ⟨b, hb, he⟩ => toZFSetOrderIso_injective he ▸ hb, fun h => ⟨a, h, rfl⟩⟩

@[simp]
theorem mem_setEquivSubset_symm {o : Ordinal.{u}} {B : {A : ZFSet.{u} // A ⊆ o.toZFSet}}
    {a : o.ToType} :
    a ∈ (setEquivSubset o).symm B ↔ (toZFSetOrderIso o a : ZFSet.{u}) ∈ (B : ZFSet.{u}) := by
  conv_rhs => rw [← (setEquivSubset o).apply_symm_apply B]
  rw [toZFSetOrderIso_mem_setEquivSubset_iff]

theorem coe_setEquivSubset (o : Ordinal.{u}) (A : Set o.ToType) :
    ((setEquivSubset o A : ZFSet.{u}) : Set ZFSet.{u}) =
      (fun a => (toZFSetOrderIso o a : ZFSet.{u})) '' A := by
  ext y
  rw [SetLike.mem_coe, mem_setEquivSubset, Set.mem_image]

/-- Intersecting with an initial segment corresponds to intersecting with the von Neumann
ordinal. -/
theorem setEquivSubset_inter_Iio (o : Ordinal.{u}) (A : Set o.ToType) (a : o.ToType) :
    (setEquivSubset o (A ∩ Set.Iio a) : ZFSet.{u}) =
      (setEquivSubset o A : ZFSet.{u}) ∩ (toZFSetOrderIso o a : ZFSet.{u}) := by
  ext y
  rw [ZFSet.mem_inter]
  constructor
  · intro hy
    obtain ⟨b, ⟨hbA, hba⟩, rfl⟩ := mem_setEquivSubset.mp hy
    exact ⟨toZFSetOrderIso_mem_setEquivSubset_iff.2 hbA, toZFSetOrderIso_mem_iff.2 hba⟩
  · rintro ⟨hy, hya⟩
    obtain ⟨b, hbA, rfl⟩ := mem_setEquivSubset.mp hy
    exact toZFSetOrderIso_mem_setEquivSubset_iff.2 ⟨hbA, toZFSetOrderIso_mem_iff.1 hya⟩

/-- The `ZFSet` corresponding to `A` has the cardinality of `A`. -/
theorem card_setEquivSubset (o : Ordinal.{u}) (A : Set o.ToType) :
    ZFSet.card (setEquivSubset o A : ZFSet.{u}) = #A := by
  have hinj : Function.Injective fun a : o.ToType => (toZFSetOrderIso o a : ZFSet.{u}) :=
    fun _ _ h => toZFSetOrderIso_injective h
  have h1 := Cardinal.mk_image_eq_lift _ A hinj
  rw [← coe_setEquivSubset] at h1
  have h2 : #((setEquivSubset o A : ZFSet.{u}) : Set ZFSet.{u}) =
      Cardinal.lift.{u + 1, u} (ZFSet.card (setEquivSubset o A : ZFSet.{u})) :=
    ZFSet.cardinalMk_coe_sort
  rw [h2, Cardinal.lift_lift] at h1
  exact Cardinal.lift_inj.mp h1

/-! ### Graphs of functions -/

/-- The graph `{(x, f x) | x ∈ a}` of a Lean function on the elements of `a`, as a `ZFSet`. -/
def funGraph (a : ZFSet.{u}) (f : a → ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range fun x : a => ZFSet.pair x.val (f x)

theorem pair_mem_funGraph {a : ZFSet.{u}} {f : a → ZFSet.{u}} {x y : ZFSet.{u}} :
    ZFSet.pair x y ∈ funGraph a f ↔ ∃ h : x ∈ a, f ⟨x, h⟩ = y := by
  rw [funGraph, ZFSet.mem_range]
  constructor
  · rintro ⟨z, hz⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hz
    exact ⟨z.property, rfl⟩
  · rintro ⟨h, rfl⟩
    exact ⟨⟨x, h⟩, rfl⟩

theorem isFunc_funGraph {a b : ZFSet.{u}} {f : a → ZFSet.{u}} (hf : ∀ x, f x ∈ b) :
    ZFSet.IsFunc a b (funGraph a f) := by
  refine ⟨fun p hp => ?_, fun x hx => ⟨f ⟨x, hx⟩, pair_mem_funGraph.2 ⟨hx, rfl⟩, ?_⟩⟩
  · obtain ⟨z, rfl⟩ := ZFSet.mem_range.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨z.property, hf z⟩
  · intro y hy
    obtain ⟨_, rfl⟩ := pair_mem_funGraph.1 hy
    rfl

theorem isFunction_funGraph {a : ZFSet.{u}} (f : a → ZFSet.{u}) : IsFunction (funGraph a f) := by
  refine ⟨fun p hp => ?_, fun x y₁ y₂ h₁ h₂ => ?_⟩
  · obtain ⟨z, rfl⟩ := ZFSet.mem_range.mp hp
    exact ⟨_, _, rfl⟩
  · obtain ⟨_, rfl⟩ := pair_mem_funGraph.1 h₁
    obtain ⟨_, rfl⟩ := pair_mem_funGraph.1 h₂
    rfl

theorem apply_funGraph {a : ZFSet.{u}} (f : a → ZFSet.{u}) {x : ZFSet.{u}} (hx : x ∈ a) :
    apply (funGraph a f) x = f ⟨x, hx⟩ :=
  apply_eq_of_mem (isFunction_funGraph f) (pair_mem_funGraph.2 ⟨hx, rfl⟩)

/-- Every `ZFSet` function on `a` is the graph of its values. -/
theorem funGraph_apply_eq {a b F : ZFSet.{u}} (hF : ZFSet.IsFunc a b F) :
    funGraph a (fun x => apply F x.val) = F := by
  have hFun := isFunction_of_isFunc hF
  ext p
  constructor
  · intro hp
    obtain ⟨⟨x, hx⟩, rfl⟩ := ZFSet.mem_range.mp hp
    obtain ⟨y, hy, _⟩ := hF.2 x hx
    change ZFSet.pair x (apply F x) ∈ F
    rw [apply_eq_of_mem hFun hy]
    exact hy
  · intro hp
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hp)
    exact pair_mem_funGraph.2 ⟨hx, apply_eq_of_mem hFun hp⟩

/-! ### Limit ordinals -/

/-- The library's limit ordinals (nonzero and closed under successor) are Mathlib's successor
limits. -/
theorem isLimitOrdinal_toZFSet_iff {o : Ordinal.{u}} :
    IsLimitOrdinal o.toZFSet ↔ Order.IsSuccLimit o := by
  rw [Ordinal.isSuccLimit_iff, Order.isSuccPrelimit_iff_succ_lt, IsLimitOrdinal]
  refine ⟨fun ⟨_, h0, hs⟩ => ⟨fun ho => h0 (by rw [ho, Ordinal.toZFSet_zero]), fun b hb => ?_⟩,
    fun ⟨h0, hs⟩ => ⟨ZFSet.isOrdinal_toZFSet o, fun he => h0 ?_, fun β hβ => ?_⟩⟩
  · have := hs _ (Ordinal.toZFSet_mem_toZFSet_iff.2 hb)
    rwa [← Ordinal.toZFSet_add_one, Ordinal.toZFSet_mem_toZFSet_iff,
      ← Order.succ_eq_add_one] at this
  · exact Ordinal.toZFSet_injective (he.trans Ordinal.toZFSet_zero.symm)
  · obtain ⟨b, hb, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hβ
    rw [← Ordinal.toZFSet_add_one, Ordinal.toZFSet_mem_toZFSet_iff, ← Order.succ_eq_add_one]
    exact hs b hb

end TopologyByExample.Forcing

end

end _Consolidated_003

-- Source: TopologyByExample.Forcing.Bridge.Order
section _Consolidated_004

/-!
# Order-theoretic transfer between ordinal types and von Neumann ordinals

Further pieces of the transfer kit of `TopologyByExample.Forcing.Bridge.Universe`, for comparing
the forcing library's combinatorial notions on a von Neumann ordinal `o.toZFSet` with Lean-level
notions on `o.ToType`.

## Main results

* `mem_toZFSetOrderIso_iff`: the elements of the von Neumann ordinal of `a` are those of the
  earlier elements.
* `isLimitOrdinal_toZFSetOrderIso_iff`: the library's limit ordinals correspond to successor
  limits of `o.ToType`.
* `sep_toZFSet_eq_setEquivSubset`: a separation subset of `o.toZFSet` is the image of a `Set`.
* `card_setEquivSubset_le_aleph0_iff`: the corresponding `ZFSet` is countable iff the set is.
* `dirSupClosed_iff_forall_isCofinal_Iio`: in a linear order, closure under directed suprema is
  closure under limits of cofinal subsets of initial segments.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

universe u

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

/-! ### Closure under directed suprema in a linear order -/

/-- In a linear order, a set is closed under suprema of nonempty directed subsets iff it contains
every `a` that has something below it and below which the set is cofinal. -/
theorem dirSupClosed_iff_forall_isCofinal_Iio {α : Type*} [LinearOrder α] {s : Set α} :
    DirSupClosed s ↔ ∀ a, (∃ b, b < a) → (∀ b < a, ∃ c ∈ s, b < c ∧ c < a) → a ∈ s := by
  constructor
  · intro hs a ⟨b₀, hb₀⟩ hcof
    obtain ⟨c₀, hc₀, -, hc₀a⟩ := hcof b₀ hb₀
    refine hs (d := s ∩ Set.Iio a) Set.inter_subset_left ⟨c₀, hc₀, hc₀a⟩
      (.of_linearOrder _) ⟨fun c hc => hc.2.le, fun u hu => ?_⟩
    by_contra! hua
    obtain ⟨c, hc, huc, hca⟩ := hcof u hua
    exact (hu ⟨hc, hca⟩).not_gt huc
  · intro hs d hds ⟨c₀, hc₀⟩ _ a ha
    by_cases had : a ∈ d
    · exact hds had
    · have hlt : ∀ c ∈ d, c < a := fun c hc =>
        (ha.1 hc).lt_of_ne fun h => had (h ▸ hc)
      refine hs a ⟨c₀, hlt c₀ hc₀⟩ fun b hb => ?_
      by_contra! hno
      exact hb.not_ge (ha.2 fun c hc => not_lt.mp fun hbc => (hno c (hds hc) hbc).not_gt
        (hlt c hc))

/-! ### Elements of von Neumann ordinals -/

variable {o : Ordinal.{u}}

/-- The von Neumann ordinal corresponding to an element of `o.ToType` is a subset of
`o.toZFSet`. -/
theorem toZFSetOrderIso_subset (a : o.ToType) :
    (toZFSetOrderIso o a : ZFSet.{u}) ⊆ o.toZFSet :=
  (ZFSet.isOrdinal_toZFSet o).isTransitive.subset_of_mem (toZFSetOrderIso o a).property

/-- The elements of the von Neumann ordinal corresponding to `a` are those corresponding to the
elements below `a`. -/
theorem mem_toZFSetOrderIso_iff {a : o.ToType} {x : ZFSet.{u}} :
    x ∈ (toZFSetOrderIso o a : ZFSet.{u}) ↔ ∃ b < a, (toZFSetOrderIso o b : ZFSet.{u}) = x := by
  constructor
  · intro hx
    obtain ⟨b, rfl⟩ := exists_toZFSetOrderIso_eq (toZFSetOrderIso_subset a hx)
    exact ⟨b, toZFSetOrderIso_mem_iff.1 hx, rfl⟩
  · rintro ⟨b, hb, rfl⟩
    exact toZFSetOrderIso_mem_iff.2 hb

/-- The von Neumann ordinal corresponding to `a` is empty iff `a` is minimal. -/
theorem toZFSetOrderIso_eq_empty_iff {a : o.ToType} :
    (toZFSetOrderIso o a : ZFSet.{u}) = ∅ ↔ IsMin a := by
  rw [ZFSet.eq_empty, isMin_iff_forall_not_lt]
  simp only [mem_toZFSetOrderIso_iff, not_exists, not_and]
  exact ⟨fun h b hb => h _ b hb rfl, fun h _ b hb _ => h b hb⟩

/-- Going to `o.ToType` and back gives the original von Neumann ordinal. -/
theorem coe_toZFSetOrderIso_symm (x : {x : ZFSet.{u} // x ∈ o.toZFSet}) :
    (toZFSetOrderIso o ((toZFSetOrderIso o).symm x) : ZFSet.{u}) = x.val := by
  rw [OrderIso.apply_symm_apply]

/-- The library's limit ordinals among the elements of `o.toZFSet` correspond to the successor
limits of `o.ToType`. -/
theorem isLimitOrdinal_toZFSetOrderIso_iff {a : o.ToType} :
    IsLimitOrdinal (toZFSetOrderIso o a : ZFSet.{u}) ↔ Order.IsSuccLimit a := by
  rw [coe_toZFSetOrderIso, isLimitOrdinal_toZFSet_iff,
    ← Set.principalSegIio_apply (j := o) (Ordinal.ToType.mk.symm a),
    PrincipalSeg.isSuccLimit_apply_iff]
  exact Ordinal.ToType.mk.symm.toInitialSeg.isSuccLimit_apply_iff

/-! ### Subsets -/

/-- Going from a `ZFSet` subset of `o.toZFSet` to a `Set` and back gives the original subset. -/
theorem coe_setEquivSubset_symm (B : {A : ZFSet.{u} // A ⊆ o.toZFSet}) :
    (setEquivSubset o ((setEquivSubset o).symm B) : ZFSet.{u}) = B.val := by
  rw [Equiv.apply_symm_apply]

/-- Distinct sets correspond to distinct `ZFSet`s. -/
theorem coe_setEquivSubset_inj {A B : Set o.ToType} :
    (setEquivSubset o A : ZFSet.{u}) = setEquivSubset o B ↔ A = B :=
  ⟨fun h => (setEquivSubset o).injective (Subtype.ext h), fun h => h ▸ rfl⟩

/-- A separation subset of `o.toZFSet` corresponds to the set of elements of `o.ToType` whose
von Neumann ordinals satisfy the predicate. -/
theorem sep_toZFSet_eq_setEquivSubset (P : ZFSet.{u} → Prop) :
    ZFSet.sep P o.toZFSet = setEquivSubset o {a | P (toZFSetOrderIso o a)} := by
  ext x
  rw [ZFSet.mem_sep, mem_setEquivSubset]
  constructor
  · rintro ⟨hx, hP⟩
    obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hx
    exact ⟨a, hP, rfl⟩
  · rintro ⟨a, ha, rfl⟩
    exact ⟨(toZFSetOrderIso o a).property, ha⟩

/-- The `ZFSet` corresponding to `A` is countable iff `A` is. -/
theorem card_setEquivSubset_le_aleph0_iff {A : Set o.ToType} :
    ZFSet.card (setEquivSubset o A : ZFSet.{u}) ≤ ℵ₀ ↔ A.Countable := by
  rw [card_setEquivSubset, Cardinal.le_aleph0_iff_set_countable]

end TopologyByExample.Forcing

end

end _Consolidated_004

-- Source: TopologyByExample.Forcing.Bridge.Tree
section _Consolidated_005

/-!
# Binary sequences of ordinal length: `ZFSet` functions against integer codes

The forcing library represents a binary sequence of ordinal length `α` as a `ZFSet` function
`t : α → 2` (a set of pairs), with initial segments given by `⊆`. Elsewhere such a sequence is
coded by a function `o.ToType → ℤ` taking the values `-1` and `1` below its length and `0` from
its length on. This file translates between the two codings, for lengths below a fixed ordinal
`o`, along `toZFSetOrderIso`.

## Main definitions

* `binaryCode o t`: the integer code of a `ZFSet` binary sequence `t`.
* `binaryDecode o h f`: the `ZFSet` binary sequence of length `h` whose code is `f`.

## Main results

* `binaryCode_eq_zero_iff`, `binaryCode_of_lt`: the code of a sequence of length `h` vanishes
  exactly from `h` on, and is `±1` below `h`.
* `binaryCode_binaryDecode`: decoding then coding is the identity on codes.
* `subset_iff_binaryCode`: inclusion of sequences is extension of codes.
* `eq_of_binaryCode_eq_of_lt`: two sequences of the same length with the same code are equal.
* `isFunc_sep_restrict`, `isFunc_insert_pair`, `binaryCode_insert_pair_self`: restriction to an
  initial segment and one-letter extension.
* `toZFSetOrderIso_eq_insert_of_covBy`: an immediate successor corresponds to `insert x x`.
* `card_le_aleph0_iff_countable`: a `ZFSet` has cardinality at most `ℵ₀` iff its set of elements
  is countable.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

universe u

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

variable {o : Ordinal.{u}}

/-! ### Preliminaries -/

/-- The elements of the von Neumann `2` are `0` and `1`. -/
theorem mem_zfNat_two {x : ZFSet.{u}} : x ∈ zfNat.{u} 2 ↔ x = zfNat 0 ∨ x = zfNat 1 := by
  change x ∈ insert (zfNat.{u} 1) (zfNat.{u} 1) ↔ _
  rw [ZFSet.mem_insert_iff]
  change _ ∨ x ∈ insert (zfNat.{u} 0) (zfNat.{u} 0) ↔ _
  rw [ZFSet.mem_insert_iff]
  change x = zfNat 1 ∨ x = zfNat 0 ∨ x ∈ (∅ : ZFSet.{u}) ↔ _
  simp only [ZFSet.notMem_empty, or_false]
  exact or_comm

theorem zfNat_zero_ne_zfNat_one : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h => by
  have := zfNat_injective h
  omega

/-- A `ZFSet` has cardinality at most `ℵ₀` iff its set of elements is countable. -/
theorem card_le_aleph0_iff_countable {A : ZFSet.{u}} :
    ZFSet.card A ≤ ℵ₀ ↔ (A : Set ZFSet.{u}).Countable := by
  rw [← Cardinal.le_aleph0_iff_set_countable]
  change _ ↔ #A ≤ ℵ₀
  rw [ZFSet.cardinalMk_coe_sort, Cardinal.lift_le_aleph0]

/-- The von Neumann ordinal of an immediate successor `b` of `a` is `insert x x`, where `x` is
the von Neumann ordinal of `a`. -/
theorem toZFSetOrderIso_eq_insert_of_covBy {a b : o.ToType} (h : a ⋖ b) :
    (toZFSetOrderIso o b : ZFSet.{u}) =
      insert (toZFSetOrderIso o a : ZFSet.{u}) (toZFSetOrderIso o a : ZFSet.{u}) := by
  ext x
  rw [ZFSet.mem_insert_iff, mem_toZFSetOrderIso_iff, mem_toZFSetOrderIso_iff]
  constructor
  · rintro ⟨c, hc, rfl⟩
    rcases (h.le_of_lt hc).lt_or_eq with hca | rfl
    · exact Or.inr ⟨c, hca, rfl⟩
    · exact Or.inl rfl
  · rintro (rfl | ⟨c, hc, rfl⟩)
    · exact ⟨a, h.lt, rfl⟩
    · exact ⟨c, hc.trans h.lt, rfl⟩

/-! ### Codes -/

open Classical in
/-- The integer code of a `ZFSet` binary sequence `t`: at a position of its domain, `1` if `t`
takes the value `1` there and `-1` otherwise; outside its domain, `0`. -/
def binaryCode (o : Ordinal.{u}) (t : ZFSet.{u}) (a : o.ToType) : ℤ :=
  if (toZFSetOrderIso o a : ZFSet.{u}) ∈ dom t then
    if apply t (toZFSetOrderIso o a) = zfNat 1 then 1 else -1
  else 0

variable {h k a : o.ToType} {t s : ZFSet.{u}}

open scoped Classical in
theorem binaryCode_of_lt (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t) (ha : a < h) :
    binaryCode o t a = if apply t (toZFSetOrderIso o a) = zfNat 1 then 1 else -1 := by
  classical
  rw [binaryCode, dom_eq_of_isFunc ht]
  exact ite_eq_left_of_eq_true _ _ (eq_true (toZFSetOrderIso_mem_iff.2 ha))

theorem binaryCode_of_le (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t) (ha : h ≤ a) :
    binaryCode o t a = 0 := by
  classical
  rw [binaryCode, dom_eq_of_isFunc ht]
  exact ite_eq_right_of_eq_false _ _ (eq_false fun hm => (toZFSetOrderIso_mem_iff.1 hm).not_ge ha)

/-- Below its length, the code of a sequence takes the values `-1` and `1`. -/
theorem binaryCode_eq_neg_one_or_one (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t)
    (ha : a < h) : binaryCode o t a = -1 ∨ binaryCode o t a = 1 := by
  rw [binaryCode_of_lt ht ha]
  split_ifs
  · exact Or.inr rfl
  · exact Or.inl rfl

/-- The code of a sequence of length `h` vanishes exactly from `h` on. -/
theorem binaryCode_eq_zero_iff (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t) :
    binaryCode o t a = 0 ↔ h ≤ a := by
  refine ⟨fun h0 => not_lt.1 fun ha => ?_, binaryCode_of_le ht⟩
  rcases binaryCode_eq_neg_one_or_one ht ha with h1 | h1 <;> omega

/-- Two positions of sequences with the same code carry the same value. -/
theorem apply_eq_of_binaryCode_eq (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t)
    (hs : ZFSet.IsFunc (toZFSetOrderIso o k) (zfNat 2) s) (hah : a < h) (hak : a < k)
    (he : binaryCode o t a = binaryCode o s a) :
    apply t (toZFSetOrderIso o a) = apply s (toZFSetOrderIso o a) := by
  rw [binaryCode_of_lt ht hah, binaryCode_of_lt hs hak] at he
  have hvt := mem_zfNat_two.1 (apply_mem_codomain ht (toZFSetOrderIso_mem_iff.2 hah))
  have hvs := mem_zfNat_two.1 (apply_mem_codomain hs (toZFSetOrderIso_mem_iff.2 hak))
  have h01 := zfNat_zero_ne_zfNat_one.{u}
  rcases hvt with h1 | h1 <;> rcases hvs with h2 | h2 <;> rw [h1, h2] at he ⊢ <;>
    simp_all

/-- Inclusion of binary sequences is extension of their codes. -/
theorem subset_iff_binaryCode (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t)
    (hs : ZFSet.IsFunc (toZFSetOrderIso o k) (zfNat 2) s) :
    t ⊆ s ↔ h ≤ k ∧ ∀ a < h, binaryCode o t a = binaryCode o s a := by
  have htf := isFunction_of_isFunc ht
  have hsf := isFunction_of_isFunc hs
  constructor
  · intro hts
    have hle : h ≤ k := by
      rw [← toZFSetOrderIso_subset_iff, ← dom_eq_of_isFunc ht, ← dom_eq_of_isFunc hs]
      intro x hx
      obtain ⟨y, hy⟩ := mem_dom.1 hx
      exact mem_dom.2 ⟨y, hts hy⟩
    refine ⟨hle, fun a ha => ?_⟩
    have hmem : (toZFSetOrderIso o a : ZFSet.{u}) ∈ dom t := by
      rw [dom_eq_of_isFunc ht]; exact toZFSetOrderIso_mem_iff.2 ha
    rw [binaryCode_of_lt ht ha, binaryCode_of_lt hs (ha.trans_le hle),
      apply_eq_of_mem hsf (hts (pair_apply_mem htf hmem))]
  · rintro ⟨hle, he⟩ p hp
    obtain ⟨x, -, y, -, rfl⟩ := ZFSet.mem_prod.1 (ht.1 hp)
    have hx : x ∈ (toZFSetOrderIso o h : ZFSet.{u}) := (ZFSet.pair_mem_prod.1 (ht.1 hp)).1
    obtain ⟨a, ha, rfl⟩ := mem_toZFSetOrderIso_iff.1 hx
    have hy := apply_eq_of_mem htf hp
    rw [← hy, apply_eq_of_binaryCode_eq ht hs ha (ha.trans_le hle) (he a ha)]
    refine pair_apply_mem hsf ?_
    rw [dom_eq_of_isFunc hs]
    exact toZFSetOrderIso_mem_iff.2 (ha.trans_le hle)

/-- Two binary sequences of the same length whose codes agree below that length are equal. -/
theorem eq_of_binaryCode_eq_of_lt (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t)
    (hs : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) s)
    (he : ∀ a < h, binaryCode o t a = binaryCode o s a) : t = s := by
  have h1 := (subset_iff_binaryCode ht hs).2 ⟨le_rfl, he⟩
  have h2 := (subset_iff_binaryCode hs ht).2 ⟨le_rfl, fun a ha => (he a ha).symm⟩
  exact ZFSet.ext fun x => ⟨fun hx => h1 hx, fun hx => h2 hx⟩

/-- Binary sequences with the same code are equal. -/
theorem eq_of_binaryCode_eq (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t)
    (hs : ZFSet.IsFunc (toZFSetOrderIso o k) (zfNat 2) s)
    (he : binaryCode o t = binaryCode o s) : t = s := by
  have hhk : h = k := le_antisymm
    ((binaryCode_eq_zero_iff ht).1 (by rw [he]; exact binaryCode_of_le hs le_rfl))
    ((binaryCode_eq_zero_iff hs).1 (by rw [← he]; exact binaryCode_of_le ht le_rfl))
  subst hhk
  exact eq_of_binaryCode_eq_of_lt ht hs fun a _ => congrFun he a

/-! ### Decoding -/

open Classical in
/-- The `ZFSet` binary sequence of length `h` read off a code `f`: the value `1` where `f` is `1`,
and `0` elsewhere. -/
def binaryDecode (o : Ordinal.{u}) (h : o.ToType) (f : o.ToType → ℤ) : ZFSet.{u} :=
  funGraph (toZFSetOrderIso o h) fun x =>
    if f ((toZFSetOrderIso o).symm ⟨x.val, toZFSetOrderIso_subset h x.property⟩) = 1 then
      zfNat 1
    else zfNat 0

theorem isFunc_binaryDecode (h : o.ToType) (f : o.ToType → ℤ) :
    ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) (binaryDecode o h f) := by
  classical
  refine isFunc_funGraph fun x => ?_
  split_ifs
  · exact mem_zfNat_two.2 (Or.inr rfl)
  · exact mem_zfNat_two.2 (Or.inl rfl)

/-- Decoding a code that takes the values `±1` below `h` and `0` from `h` on, then coding the
result, gives the code back. -/
theorem binaryCode_binaryDecode {f : o.ToType → ℤ} (hb : ∀ a < h, f a = -1 ∨ f a = 1)
    (hz : ∀ a, h ≤ a → f a = 0) : binaryCode o (binaryDecode o h f) = f := by
  classical
  funext a
  rcases lt_or_ge a h with ha | ha
  · rw [binaryCode_of_lt (isFunc_binaryDecode h f) ha]
    unfold binaryDecode
    rw [apply_funGraph _ (toZFSetOrderIso_mem_iff.2 ha)]
    simp only [Subtype.coe_eta, OrderIso.symm_apply_apply]
    have h01 := zfNat_zero_ne_zfNat_one.{u}
    rcases hb a ha with h1 | h1 <;> simp [h1, h01]
  · rw [binaryCode_of_le (isFunc_binaryDecode h f) ha, hz a ha]

/-! ### Restriction and extension -/

/-- Restricting a binary sequence to an initial segment of its length gives a binary sequence of
that length. -/
theorem isFunc_sep_restrict (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t) (hk : k ≤ h) :
    ZFSet.IsFunc (toZFSetOrderIso o k) (zfNat 2)
      (ZFSet.sep (fun p => ∃ γ ∈ (toZFSetOrderIso o k : ZFSet.{u}), ∃ b ∈ zfNat.{u} 2,
        p = ZFSet.pair γ b) t) := by
  refine ⟨fun p hp => ?_, fun x hx => ?_⟩
  · obtain ⟨-, γ, hγ, b, hb, rfl⟩ := ZFSet.mem_sep.1 hp
    exact ZFSet.pair_mem_prod.2 ⟨hγ, hb⟩
  · have hxh : x ∈ (toZFSetOrderIso o h : ZFSet.{u}) := toZFSetOrderIso_subset_iff.2 hk hx
    obtain ⟨y, hy, huniq⟩ := ht.2 x hxh
    have hy2 := (ZFSet.pair_mem_prod.1 (ht.1 hy)).2
    refine ⟨y, ZFSet.mem_sep.2 ⟨hy, x, hx, y, hy2, rfl⟩, fun y' hy' => ?_⟩
    exact huniq y' (ZFSet.mem_sep.1 hy').1

/-- Adding one letter at the end of a binary sequence of length `h` gives a binary sequence of
length `k`, for `k` the immediate successor of `h`. -/
theorem isFunc_insert_pair (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t) (hk : h ⋖ k)
    {c : ZFSet.{u}} (hc : c ∈ zfNat.{u} 2) :
    ZFSet.IsFunc (toZFSetOrderIso o k) (zfNat 2)
      (insert (ZFSet.pair (toZFSetOrderIso o h : ZFSet.{u}) c) t) := by
  rw [toZFSetOrderIso_eq_insert_of_covBy hk]
  refine ⟨fun p hp => ?_, fun x hx => ?_⟩
  · rcases ZFSet.mem_insert_iff.1 hp with rfl | hp
    · exact ZFSet.pair_mem_prod.2 ⟨ZFSet.mem_insert _ _, hc⟩
    · obtain ⟨x, -, y, -, rfl⟩ := ZFSet.mem_prod.1 (ht.1 hp)
      obtain ⟨hx, hy⟩ := ZFSet.pair_mem_prod.1 (ht.1 hp)
      exact ZFSet.pair_mem_prod.2 ⟨ZFSet.mem_insert_of_mem _ hx, hy⟩
  · have hnot : (toZFSetOrderIso o h : ZFSet.{u}) ∉ dom t := by
      rw [dom_eq_of_isFunc ht]; exact ZFSet.mem_irrefl _
    rcases ZFSet.mem_insert_iff.1 hx with rfl | hx
    · refine ⟨c, ZFSet.mem_insert _ _, fun y hy => ?_⟩
      rcases ZFSet.mem_insert_iff.1 hy with he | hy
      · exact (ZFSet.pair_inj.1 he).2
      · exact absurd (mem_dom.2 ⟨y, hy⟩) hnot
    · obtain ⟨y, hy, huniq⟩ := ht.2 x hx
      refine ⟨y, ZFSet.mem_insert_of_mem _ hy, fun y' hy' => ?_⟩
      rcases ZFSet.mem_insert_iff.1 hy' with he | hy'
      · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.1 he
        exact absurd (mem_dom.2 ⟨y, hy⟩) hnot
      · exact huniq y' hy'

open scoped Classical in
/-- The letter added at the end of a binary sequence is read off its code. -/
theorem binaryCode_insert_pair_self (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t)
    (hk : h ⋖ k) {c : ZFSet.{u}} (hc : c ∈ zfNat.{u} 2) :
    binaryCode o (insert (ZFSet.pair (toZFSetOrderIso o h : ZFSet.{u}) c) t) h =
      if c = zfNat 1 then 1 else -1 := by
  have hs := isFunc_insert_pair ht hk hc
  rw [binaryCode_of_lt hs hk.lt,
    apply_eq_of_mem (isFunction_of_isFunc hs) (ZFSet.mem_insert _ _)]

end TopologyByExample.Forcing

end

end _Consolidated_005

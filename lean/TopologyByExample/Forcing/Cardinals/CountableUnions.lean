/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.Model.PairingNaturals

/-!
# Countable unions of countable sets

A countable union of countable sets of a transitive model is countable in the model, and so is the
product of two countable sets. More generally the union of `a` many countable sets injects into `a`
if `a × ω` does.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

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
    simpa only [ZFSet.pair_eq_singleton] using isCountableIn_singleton hx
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
    ext z; simp only [ZFSet.mem_union, ZFSet.sUnion_pair]
  rw [heq]
  refine isCountableIn_sUnion_of_isCountableIn (TransitiveModel.upair_mem ha hb)
    (isCountableIn_upair ha hb) fun s hs => ?_
  rcases ZFSet.mem_pair.mp hs with rfl | rfl <;> assumption

theorem isCountableIn_insert {x a : ZFSet.{u}} (hx : x ∈ M) (ha : a ∈ M)
    (hca : IsCountableIn M a) : IsCountableIn M (insert x a) := by
  rw [ZFSet.insert_eq]
  exact isCountableIn_union (TransitiveModel.singleton_mem hx) ha (isCountableIn_singleton hx) hca

/-- Product of two countable sets in `M` is countable in `M`. -/
theorem isCountableIn_prod {a b : ZFSet.{u}} (haM : a ∈ M) (hbM : b ∈ M)
    (ha : IsCountableIn M a) (hb : IsCountableIn M b) :
    IsCountableIn M (ZFSet.prod a b) :=
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  hasInjectionIn_trans (TransitiveModel.prod_mem haM hbM) (TransitiveModel.prod_mem hW hW) hW
    (hasInjectionIn_prod_map haM hbM hW hW ha hb) hasInjectionIn_omega_prod_omega

end TopologyByExample.Forcing

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.DeltaSystem
public import TopologyByExample.Forcing.Model.Recursion

/-!
# The `Δ`-system lemma for indexed families

If a function of the model maps an uncountable set to finite sets, then for the members of some
uncountable subset any two values have the same intersection
(`exists_uncountable_delta_subset`). The proof uses the pigeonhole principle for functions from an
uncountable set to a countable set.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of finite subsets of `A` inside `M`. -/
def nsvFinSubsetsIn (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => IsFiniteIn M s) (TransitiveModel.powersetIn M A)

theorem mem_nsvFinSubsetsIn {A s : ZFSet.{u}} (hA : A ∈ M) :
    s ∈ nsvFinSubsetsIn M A ↔ s ∈ M ∧ s ⊆ A ∧ IsFiniteIn M s := by
  unfold nsvFinSubsetsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn hA]
  exact ⟨fun ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, h2, h3⟩, fun ⟨h1, h2, h3⟩ => ⟨⟨h1, h2⟩, h3⟩⟩

theorem nsvFinSubsetsIn_mem {A : ZFSet.{u}} (hA : A ∈ M) : nsvFinSubsetsIn M A ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_isFiniteIn (TransitiveModel.powersetIn_mem hA)

/-- Pigeonhole principle in `M`: if `f : W → C` maps an uncountable set `W ∈ M` into a countable
set `C ∈ M`, then some fiber `{ γ ∈ W | (γ, c) ∈ f }` is uncountable in `M`. -/
theorem pigeonhole_uncountable_to_countable {W C f : ZFSet.{u}}
    (hWM : W ∈ M) (hCM : C ∈ M) (hfM : f ∈ M)
    (hWUnc : ¬ IsCountableIn M W) (hCCnt : IsCountableIn M C)
    (hfFunc : ZFSet.IsFunc W C f) :
    ∃ c ∈ C, ¬ IsCountableIn M (ZFSet.sep (fun γ => ZFSet.pair γ c ∈ f) W) := by
  by_contra hAll; push Not at hAll
  let Fibs := ZFSet.sep (fun S => ∃ c ∈ C,
      (∀ γ ∈ S, γ ∈ W ∧ ZFSet.pair γ c ∈ f) ∧ (∀ γ ∈ W, ZFSet.pair γ c ∈ f → γ ∈ S))
    (TransitiveModel.powersetIn M W)
  have hFibsM : Fibs ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ c ∈ ρ 1, (∀ γ ∈ ρ 0, γ ∈ ρ 2 ∧ ZFSet.pair γ c ∈ ρ 3) ∧
          (∀ γ ∈ ρ 2, ZFSet.pair γ c ∈ ρ 3 → γ ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 ((PureDelta0.mem 0 4).and
        (PureDelta0.pair_mem 0 1 5))).and
        (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 5).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [C, W, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.powersetIn_mem hWM)
  have hMemFibs : ∀ S, S ∈ Fibs ↔ ∃ c ∈ C, S = ZFSet.sep (fun γ => ZFSet.pair γ c ∈ f) W := by
    intro S; simp only [Fibs, ZFSet.mem_sep, TransitiveModel.mem_powersetIn hWM]
    constructor
    · rintro ⟨_, c, hcC, h1, h2⟩
      exact ⟨c, hcC, ZFSet.ext fun γ => by
        rw [ZFSet.mem_sep]; exact ⟨h1 γ, fun ⟨hW, hfc⟩ => h2 γ hW hfc⟩⟩
    · rintro ⟨c, hcC, rfl⟩
      have hSepM : ZFSet.sep (fun γ => ZFSet.pair γ c ∈ f) W ∈ M := by
        have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [c, f] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          · exact TransitiveModel.trans hCM hcC
          · exact hfM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) hWM
      exact ⟨⟨hSepM, ZFSet.sep_subset⟩, c, hcC,
        fun γ hγ => ZFSet.mem_sep.mp hγ, fun γ hW hfc => ZFSet.mem_sep.mpr ⟨hW, hfc⟩⟩
  let surj := ZFSet.sep (fun pr => ∃ c ∈ C, ∃ S ∈ Fibs, pr = ZFSet.pair c S ∧
      (∀ γ ∈ S, γ ∈ W ∧ ZFSet.pair γ c ∈ f) ∧ (∀ γ ∈ W, ZFSet.pair γ c ∈ f → γ ∈ S))
    (ZFSet.prod C Fibs)
  have hSurjM : surj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ c ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair c S ∧
          (∀ γ ∈ S, γ ∈ ρ 3 ∧ ZFSet.pair γ c ∈ ρ 4) ∧
          (∀ γ ∈ ρ 3, ZFSet.pair γ c ∈ ρ 4 → γ ∈ S)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and (PureDelta0.pair_mem 0 2 7))).and
         (PureDelta0.ball 5 ((PureDelta0.pair_mem 0 2 7).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [C, Fibs, W, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hCM hFibsM)
  have hFibsCnt : IsCountableIn M Fibs :=
    isCountableIn_of_hasSurjectionIn hFibsM hCM ⟨surj, hSurjM, ⟨ZFSet.sep_subset, fun c hc => by
      have hSF := (hMemFibs _).mpr ⟨c, hc, rfl⟩
      refine ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hSF⟩, c, hc, _, hSF, rfl,
        fun γ hγ => ZFSet.mem_sep.mp hγ, fun γ hW hfc => ZFSet.mem_sep.mpr ⟨hW, hfc⟩⟩,
        fun S' hS' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ZFSet.ext fun γ => by rw [ZFSet.mem_sep]; exact ⟨h1 γ, fun ⟨hW, hfc⟩ => h2 γ hW hfc⟩⟩,
      fun S hS => by
        obtain ⟨c, hc, rfl⟩ := (hMemFibs S).mp hS
        exact ⟨c, hc, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hS⟩, c, hc, _, hS, rfl,
          fun γ hγ => ZFSet.mem_sep.mp hγ, fun γ hW hfc => ZFSet.mem_sep.mpr ⟨hW, hfc⟩⟩⟩⟩ hCCnt
  have hWSub : W ⊆ ZFSet.sUnion Fibs := fun γ hγW => by
    obtain ⟨c, hγc, _⟩ := hfFunc.2 γ hγW
    have hcC := (ZFSet.pair_mem_prod.mp (hfFunc.1 hγc)).2
    exact ZFSet.mem_sUnion.mpr ⟨_, (hMemFibs _).mpr ⟨c, hcC, rfl⟩, ZFSet.mem_sep.mpr ⟨hγW, hγc⟩⟩
  exact hWUnc (isCountableIn_of_subset hWM (TransitiveModel.sUnion_mem hFibsM) hWSub
    (isCountableIn_sUnion_of_isCountableIn hFibsM hFibsCnt fun S hS => by
      obtain ⟨c, hcC, rfl⟩ := (hMemFibs S).mp hS; exact hAll c hcC))

/-- **Uncountable `Δ`-System Helper:** given an uncountable `W ∈ M` and a function `F : W → Fin(U)`
in `M`, there exist an uncountable `W' ⊆ W` (`W' ∈ M`) and a finite root `R ∈ M` such that
`apply F γ₁ ∩ apply F γ₂ = R` for all distinct `γ₁, γ₂ ∈ W'`. -/
theorem exists_uncountable_delta_subset {W U F : ZFSet.{u}}
    (hWM : W ∈ M) (hUM : U ∈ M) (hFM : F ∈ M) (hWUnc : ¬ IsCountableIn M W)
    (hFFunc : ZFSet.IsFunc W (nsvFinSubsetsIn M U) F) :
    ∃ W' ∈ M, W' ⊆ W ∧ ¬ IsCountableIn M W' ∧
      ∃ R ∈ M, IsFiniteIn M R ∧ R ⊆ U ∧
        ∀ γ₁ ∈ W', ∀ γ₂ ∈ W', γ₁ ≠ γ₂ → apply F γ₁ ∩ apply F γ₂ = R := by
  let A := ran F
  have hAM : A ∈ M := ran_mem hFM
  have hAFin : ∀ d ∈ A, IsFiniteIn M d := fun d hd => by
    obtain ⟨γ, hγd⟩ := mem_ran.mp hd
    exact ((mem_nsvFinSubsetsIn hUM).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hγd)).2).2.2
  by_cases hACnt : IsCountableIn M A
  · have hFToA : ZFSet.IsFunc W A F :=
      ⟨fun p hp => by
        obtain ⟨γ, hγ, d, _, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hp)
        exact ZFSet.pair_mem_prod.mpr ⟨hγ, mem_ran.mpr ⟨γ, hp⟩⟩, hFFunc.2⟩
    obtain ⟨R, hRA, hFibUnc⟩ := pigeonhole_uncountable_to_countable hWM hAM hFM hWUnc hACnt hFToA
    have hRM : R ∈ M := TransitiveModel.trans hAM hRA
    have hRSub : R ⊆ U := by
      obtain ⟨γ, hγR⟩ := mem_ran.mp hRA
      exact ((mem_nsvFinSubsetsIn hUM).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hγR)).2).2.1
    have hFibM : ZFSet.sep (fun γ => ZFSet.pair γ R ∈ F) W ∈ M := by
      have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [R, F] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hWM
    refine ⟨ZFSet.sep (fun γ => ZFSet.pair γ R ∈ F) W, hFibM, ZFSet.sep_subset, hFibUnc,
      R, hRM, hAFin R hRA, hRSub, fun γ₁ h₁ γ₂ h₂ _ => ?_⟩
    have h1 := apply_eq_of_mem (isFunction_of_isFunc hFFunc) (ZFSet.mem_sep.mp h₁).2
    have h2 := apply_eq_of_mem (isFunction_of_isFunc hFFunc) (ZFSet.mem_sep.mp h₂).2
    rw [h1, h2]; ext x; simp only [Std.le_refl, ZFSet.inter_eq_left_of_subset]
  · obtain ⟨B, hBM, hBSubA, hBUnc, R, hRM, hDelta⟩ := delta_system_lemma hAM hACnt hAFin
    obtain ⟨θ, hθM, hθOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hWM
    let W' := ZFSet.sep (fun γ => ∃ d ∈ B, ZFSet.pair γ d ∈ F ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ γ ∈ e ∧
          ∀ ξ' ∈ ξ, ∀ γ' ∈ W, ZFSet.pair ξ' γ' ∈ e → ZFSet.pair γ' d ∉ F) W
    have hW'M : W' ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ d ∈ ρ 1, ZFSet.pair (ρ 0) d ∈ ρ 2 ∧ ∃ ξ ∈ ρ 3, ZFSet.pair ξ (ρ 0) ∈ ρ 4 ∧
            ∀ ξ' ∈ ξ, ∀ γ' ∈ ρ 5, ZFSet.pair ξ' γ' ∈ ρ 4 → ZFSet.pair γ' d ∉ ρ 2) :=
        PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.bex 4
          ((PureDelta0.pair_mem 0 2 6).and (PureDelta0.ball 0 (PureDelta0.ball 8
            ((PureDelta0.pair_mem 1 0 8).imp (PureDelta0.pair_mem 0 3 6).not))))))
      have hD1 := hRaw.toDefinable1 (M := M) [B, F, θ, e, W] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hWM
    have hFInjOnW' : HasInjectionIn M B W' := by
      let g := ZFSet.sep (fun pr => ∃ d ∈ B, ∃ γ ∈ W', pr = ZFSet.pair d γ ∧ ZFSet.pair γ d ∈ F)
        (ZFSet.prod B W')
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ d ∈ ρ 1, ∃ γ ∈ ρ 2, ρ 0 = ZFSet.pair d γ ∧ ZFSet.pair γ d ∈ ρ 3) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.pair_mem 0 1 5)))
        have hD1 := hRaw.toDefinable1 (M := M) [B, W', F] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hBM hW'M)
      refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun d hdB => ?_⟩, fun d₁ _ d₂ _ γ _ h1 h2 => ?_⟩
      · let S : Set Ordinal.{u} :=
          { o | ∃ ξ ∈ θ, o = ξ.rank ∧ ∃ γ ∈ W, ZFSet.pair ξ γ ∈ e ∧ ZFSet.pair γ d ∈ F }
        have hSne : S.Nonempty := by
          obtain ⟨γ, hγd⟩ := mem_ran.mp (hBSubA hdB)
          have hγW := (ZFSet.pair_mem_prod.mp (hFFunc.1 hγd)).1
          obtain ⟨ξ, hξθ, hξγ⟩ := heSurj γ hγW
          exact ⟨ξ.rank, ξ, hξθ, rfl, γ, hγW, hξγ, hγd⟩
        obtain ⟨ξ₀, hξ₀θ, hξ₀r, γ₀, hγ₀W, hξ₀γ₀, hγ₀d⟩ :=
          WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
        have hMin : ∀ ξ' ∈ ξ₀, ∀ γ' ∈ W, ZFSet.pair ξ' γ' ∈ e → ZFSet.pair γ' d ∉ F :=
          fun ξ' hξ' γ' hγ' hξ'γ' hγ'd =>
            WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
              ⟨ξ', hθOrd.isTransitive _ hξ₀θ hξ', rfl, γ', hγ', hξ'γ', hγ'd⟩
              (hξ₀r ▸ ZFSet.rank_lt_of_mem hξ')
        have hγ₀W' : γ₀ ∈ W' :=
          ZFSet.mem_sep.mpr ⟨hγ₀W, d, hdB, hγ₀d, ξ₀, hξ₀θ, hξ₀γ₀, hMin⟩
        refine ⟨γ₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hdB, hγ₀W'⟩, d, hdB, γ₀, hγ₀W',
          rfl, hγ₀d⟩, fun γ₁ hγ₁ => ?_⟩
        obtain ⟨_, _, _, _, hγ₁W', hp, hγ₁d⟩ := ZFSet.mem_sep.mp hγ₁
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨hγ₁W, d', _, hγ₁d', ξ₁, hξ₁θ, hξ₁γ₁, hMin₁⟩ := ZFSet.mem_sep.mp hγ₁W'
        have hdEq : d' = d := (isFunction_of_isFunc hFFunc).2 γ₁ d' d hγ₁d' hγ₁d
        subst hdEq
        have hξEq : ξ₁ = ξ₀ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ₁θ) (hθOrd.mem hξ₀θ) with
            hlt | heq | hgt
          · exact (hMin ξ₁ hlt γ₁ hγ₁W hξ₁γ₁ hγ₁d).elim
          · exact heq
          · exact (hMin₁ ξ₀ hgt γ₀ hγ₀W hξ₀γ₀ hγ₀d).elim
        exact (isFunction_of_isFunc heFunc).2 ξ₀ γ₁ γ₀ (hξEq ▸ hξ₁γ₁) hξ₀γ₀
      · obtain ⟨_, _, _, _, _, hp1, h1F⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨_, _, _, _, _, hp2, h2F⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        exact (isFunction_of_isFunc hFFunc).2 γ d₁ d₂ h1F h2F
    have hW'Unc : ¬ IsCountableIn M W' := fun hCnt =>
      hBUnc (isCountableIn_of_hasInjectionIn hBM hW'M hFInjOnW' hCnt)
    -- `B` has at least two elements (since it is uncountable), so `R ⊆ d₀ ∈ B ⊆ A`.
    have hBNonempty : ∃ d₀ ∈ B, ∃ d₁ ∈ B, d₀ ≠ d₁ := by
      by_contra hNo; push Not at hNo
      by_cases hE : ∃ d₀, d₀ ∈ B
      · obtain ⟨d₀, hd₀B⟩ := hE
        exact hBUnc (isCountableIn_of_subset hBM
          (TransitiveModel.singleton_mem (TransitiveModel.trans hBM hd₀B))
          (fun d hd => ZFSet.mem_singleton.mpr (hNo d₀ hd₀B d hd).symm)
          (isCountableIn_singleton (TransitiveModel.trans hBM hd₀B)))
      · push Not at hE
        exact hBUnc (isCountableIn_of_subset hBM (TransitiveModel.empty_mem M)
          (fun d hd => (hE d hd).elim) isCountableIn_empty)
    obtain ⟨d₀, hd₀B, d₁, hd₁B, hdne⟩ := hBNonempty
    have hRSubD₀ : R ⊆ d₀ := fun x hx =>
      (ZFSet.mem_inter.mp ((hDelta d₀ hd₀B d₁ hd₁B hdne).symm ▸ hx)).1
    have hD₀SubU : d₀ ⊆ U := by
      obtain ⟨γ, hγd⟩ := mem_ran.mp (hBSubA hd₀B)
      exact ((mem_nsvFinSubsetsIn hUM).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hγd)).2).2.1
    refine ⟨W', hW'M, ZFSet.sep_subset, hW'Unc, R, hRM,
      isFiniteIn_of_subset hRM (TransitiveModel.trans hBM hd₀B) hRSubD₀ (hAFin d₀ (hBSubA hd₀B)),
      fun x hx => hD₀SubU (hRSubD₀ hx), fun γ₁ h₁ γ₂ h₂ hne => ?_⟩
    obtain ⟨hγ₁W, d₁', hd₁'B, hγ₁d₁', ξ₁, hξ₁θ, hξ₁γ₁, hMin₁⟩ := ZFSet.mem_sep.mp h₁
    obtain ⟨hγ₂W, d₂', hd₂'B, hγ₂d₂', ξ₂, hξ₂θ, hξ₂γ₂, hMin₂⟩ := ZFSet.mem_sep.mp h₂
    have h1Eq := apply_eq_of_mem (isFunction_of_isFunc hFFunc) hγ₁d₁'
    have h2Eq := apply_eq_of_mem (isFunction_of_isFunc hFFunc) hγ₂d₂'
    rw [h1Eq, h2Eq]
    refine hDelta d₁' hd₁'B d₂' hd₂'B fun hEq => hne ?_
    subst hEq
    have hξEq : ξ₁ = ξ₂ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ₁θ) (hθOrd.mem hξ₂θ) with
        hlt | heq | hgt
      · exact (hMin₂ ξ₁ hlt γ₁ hγ₁W hξ₁γ₁ hγ₁d₁').elim
      · exact heq
      · exact (hMin₁ ξ₂ hgt γ₂ hγ₂W hξ₂γ₂ hγ₂d₂').elim
    exact (isFunction_of_isFunc heFunc).2 ξ₁ γ₁ γ₂ hξ₁γ₁ (hξEq ▸ hξ₂γ₂)

end TopologyByExample.Forcing

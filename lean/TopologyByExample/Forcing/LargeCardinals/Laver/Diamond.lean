/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeCardinals.Laver.Formulas
public import TopologyByExample.Forcing.LargeCardinals.Ultrapower.Factor

/-!
# Existence of a Laver function

Laver's theorem in a transitive model: every supercompact cardinal has a Laver function. The
function takes at each step a counterexample of least rank, and a counterexample to the whole
function would be reflected by an ultrapower.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private def IsActiveLaverStage (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ α r : ZFSet.{u}) : Prop :=
  α ∈ κ ∧ ZFSet.omega.{u} ∈ α ∧ IsCardinalIn M α ∧ ZFSet.IsFunc α (vStageIn M α) r ∧
  ∃ lam ∈ κ, ZFSet.IsOrdinal lam ∧ α ⊆ lam ∧
    ∃ x ∈ vStageIn M κ, IsLaverCounterexampleIn M α r lam x

private def IsLaverChoice (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ γ e α r y : ZFSet.{u}) : Prop :=
  (IsActiveLaverStage M κ α r ∧
    ∃ lam₁ ∈ κ, ZFSet.IsOrdinal lam₁ ∧ α ⊆ lam₁ ∧
      (∀ lam' ∈ lam₁, α ⊆ lam' →
        ¬ ∃ x ∈ vStageIn M κ, IsLaverCounterexampleIn M α r lam' x) ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ y ∈ e ∧ IsLaverCounterexampleIn M α r lam₁ y ∧
        ∀ η ∈ ξ, ∀ y' ∈ vStageIn M κ, ZFSet.pair η y' ∈ e →
          ¬ IsLaverCounterexampleIn M α r lam₁ y') ∨
  (¬ IsActiveLaverStage M κ α r ∧ y = ∅)

private theorem exists_unique_isLaverChoice {κ γ e α r : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκOrd : ZFSet.IsOrdinal κ)
    (hγOrd : ZFSet.IsOrdinal γ)
    (heFunc : ZFSet.IsFunc γ (vStageIn M κ) e)
    (heSurj : ∀ x ∈ vStageIn M κ, ∃ ξ ∈ γ, ZFSet.pair ξ x ∈ e) :
    ∃! y, y ∈ vStageIn M κ ∧ IsLaverChoice M κ γ e α r y := by
  classical
  have h0V : (∅ : ZFSet.{u}) ∈ vStageIn M κ := (mem_vStageIn_iff hκM hκOrd).mpr
    ⟨TransitiveModel.empty_mem M,
      ZFSet.rank_empty ▸ ZFSet.rank_lt_of_mem (hκOrd.isTransitive.mem_trans ZFSet.omega_zero hWκ)⟩
  by_cases hAct : IsActiveLaverStage M κ α r
  · have ⟨hακ, hWα, hαCard, hrFunc, lam₀, hlam₀κ, hlam₀Ord, hαlam₀, x₀, hx₀Vk, hx₀Ce⟩ := hAct
    let S₁ : Set Ordinal.{u} := { rk | ∃ lam ∈ κ, rk = lam.rank ∧ ZFSet.IsOrdinal lam ∧
      α ⊆ lam ∧ ∃ x ∈ vStageIn M κ, IsLaverCounterexampleIn M α r lam x }
    obtain ⟨lam₁, hlam₁κ, hlam₁r, hlam₁Ord, hαlam₁, x₁, hx₁Vk, hx₁Ce⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S₁
        ⟨lam₀.rank, lam₀, hlam₀κ, rfl, hlam₀Ord, hαlam₀, x₀, hx₀Vk, hx₀Ce⟩
    have hMinLam : ∀ lam' ∈ lam₁, α ⊆ lam' →
        ¬ ∃ x ∈ vStageIn M κ, IsLaverCounterexampleIn M α r lam' x := fun lam' hlam' hαlam' hEx =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S₁
        ⟨lam', hκOrd.isTransitive.mem_trans hlam' hlam₁κ, rfl, hlam₁Ord.mem hlam', hαlam', hEx⟩
        (hlam₁r ▸ ZFSet.rank_lt_of_mem hlam')
    obtain ⟨ξ₀, hξ₀γ, hξ₀x₁⟩ := heSurj x₁ hx₁Vk
    let S₂ : Set Ordinal.{u} := { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ y ∈ vStageIn M κ,
      ZFSet.pair ξ y ∈ e ∧ IsLaverCounterexampleIn M α r lam₁ y }
    obtain ⟨ξ, hξγ, hξr, y, hyVk, hξy, hyCe⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S₂
        ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, x₁, hx₁Vk, hξ₀x₁, hx₁Ce⟩
    have hMinXi : ∀ η ∈ ξ, ∀ y' ∈ vStageIn M κ, ZFSet.pair η y' ∈ e →
        ¬ IsLaverCounterexampleIn M α r lam₁ y' := fun η hη y' hy' hηy' hy'Ce =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S₂
        ⟨η, hγOrd.isTransitive.mem_trans hη hξγ, rfl, y', hy', hηy', hy'Ce⟩
        (hξr ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨y, ⟨hyVk, Or.inl ⟨hAct, lam₁, hlam₁κ, hlam₁Ord, hαlam₁, hMinLam,
      ξ, hξγ, hξy, hyCe, hMinXi⟩⟩, fun y' ⟨hy'Vk, hy'Ch⟩ => ?_⟩
    rcases hy'Ch with ⟨_, lam₁', hlam₁'κ, hlam₁'Ord, hαlam₁', hMinLam',
      ξ', hξ'γ, hξ'y', hy'Ce, hMinXi'⟩ | ⟨hNot, _⟩
    · have hLamEq : lam₁' = lam₁ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous hlam₁'Ord hlam₁Ord with hlt | heq | hgt
        · exact (hMinLam lam₁' hlt hαlam₁' ⟨y', hy'Vk, hy'Ce⟩).elim
        · exact heq
        · exact (hMinLam' lam₁ hgt hαlam₁ ⟨y, hyVk, hyCe⟩).elim
      subst hLamEq
      have hXiEq : ξ' = ξ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξγ) with
          hlt | heq | hgt
        · exact (hMinXi ξ' hlt y' hy'Vk hξ'y' hy'Ce).elim
        · exact heq
        · exact (hMinXi' ξ hgt y hyVk hξy hyCe).elim
      subst hXiEq
      exact (isFunction_of_isFunc heFunc).2 ξ' y' y hξ'y' hξy
    · exact (hNot hAct).elim
  · refine ⟨∅, ⟨h0V, Or.inr ⟨hAct, rfl⟩⟩, fun y' ⟨_, hy'Ch⟩ => ?_⟩
    rcases hy'Ch with ⟨hA, _⟩ | ⟨_, rfl⟩
    · exact (hAct hA).elim
    · rfl

open Classical in
private def laverStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ γ e α r : ZFSet.{u}) : ZFSet.{u} :=
  if h : ∃ y ∈ vStageIn M κ, IsLaverChoice M κ γ e α r y then Classical.choose h else ∅

private theorem laverStep_spec {κ γ e α r : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκOrd : ZFSet.IsOrdinal κ)
    (hγOrd : ZFSet.IsOrdinal γ)
    (heFunc : ZFSet.IsFunc γ (vStageIn M κ) e)
    (heSurj : ∀ x ∈ vStageIn M κ, ∃ ξ ∈ γ, ZFSet.pair ξ x ∈ e) :
    laverStep M κ γ e α r ∈ vStageIn M κ ∧
    IsLaverChoice M κ γ e α r (laverStep M κ γ e α r) ∧
    ∀ y, y = laverStep M κ γ e α r ↔ IsLaverChoice M κ γ e α r y := by
  classical
  obtain ⟨y₀, ⟨hy₀Vk, hy₀Ch⟩, hy₀Uniq⟩ :=
    exists_unique_isLaverChoice (M := M) (α := α) (r := r) hκM hWκ hκOrd hγOrd heFunc heSurj
  have hex : ∃ y ∈ vStageIn M κ, IsLaverChoice M κ γ e α r y := ⟨y₀, hy₀Vk, hy₀Ch⟩
  have hStepEq : laverStep M κ γ e α r = Classical.choose hex := by simp only [laverStep, hex,
      ↓reduceDIte]
  obtain ⟨hVk, hCh⟩ := Classical.choose_spec hex
  rw [← hStepEq] at hVk hCh
  refine ⟨hVk, hCh, fun y => ⟨fun heq => heq ▸ hCh, fun hyCh => ?_⟩⟩
  have hyVk : y ∈ vStageIn M κ := by
    rcases hyCh with ⟨_, _, _, _, _, _, ξ, hξγ, hξy, _⟩ | ⟨_, rfl⟩
    · exact (ZFSet.pair_mem_prod.mp (heFunc.1 hξy)).2
    · exact (mem_vStageIn_iff hκM hκOrd).mpr
        ⟨TransitiveModel.empty_mem M,
          ZFSet.rank_empty ▸ ZFSet.rank_lt_of_mem
            (hκOrd.isTransitive.mem_trans ZFSet.omega_zero hWκ)⟩
  exact (hy₀Uniq y ⟨hyVk, hyCh⟩).trans (hy₀Uniq _ ⟨hVk, hCh⟩).symm

/-- First-order formula for `IsActiveLaverStage` under `interleave ρ σ` with
`0=α, 1=ω, 2=r, 3=κ, 4=y, 5=V_κ, 7=γ, 9=e`. -/
private def ZFFormula.isActiveLaverStageF : ZFFormula :=
  .and (.mem 0 3)
    (.and (.mem 1 0)
      (.and (ZFFormula.isCardInF 0)
        (.ex (.and (isVStageF 1 0)
          (.and (isFunc 1 0 3)
            (bex 4 (.and (isOrdinal 0)
              (.and (subset 2 0)
                (bex 7 (isLaverCounterexampleF 3 5 1 0))))))))))

/-- First-order formula for `IsLaverChoice` under `interleave ρ σ` with
`0=α, 1=ω, 2=r, 3=κ, 4=y, 5=V_κ, 7=γ, 9=e`. -/
private def ZFFormula.isLaverChoiceF : ZFFormula :=
  .or
    (.and isActiveLaverStageF
      (bex 3 (.and (isOrdinal 0)
        (.and (subset 1 0)
          (.and (ball 0 ((subset 2 0).imp
            (.not (bex 7 (isLaverCounterexampleF 3 5 1 0)))))
            (bex 8 (.and (pairMemF 0 6 11)
              (.and (isLaverCounterexampleF 2 4 1 6)
                (ball 0 (ball 8 ((pairMemF 1 0 13).imp
                  (.not (isLaverCounterexampleF 4 6 3 0)))))))))))))
    (.and (.not isActiveLaverStageF) (isEmpty 4))

private theorem realize_isActiveLaverStageF {κ γ e : ZFSet.{u}}
    (hκM : κ ∈ M) (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ M) :
    Realize M ZFFormula.isActiveLaverStageF
      (interleave ρ (fun | 0 => ZFSet.omega.{u} | 1 => κ | 2 => vStageIn M κ
                         | 3 => γ | _ => e)) ↔
      IsActiveLaverStage M κ (ρ 0) (ρ 1) := by
  let σ : ℕ → ZFSet.{u} := fun | 0 => ZFSet.omega.{u} | 1 => κ | 2 => vStageIn M κ
                               | 3 => γ | _ => e
  change Realize M ZFFormula.isActiveLaverStageF (interleave ρ σ) ↔ _
  have hT := TransitiveModel.trans (M := M)
  have hVkM : vStageIn M κ ∈ M := vStageIn_mem hκM
  have h0 : interleave ρ σ 0 = ρ 0 := by simp only [interleave, Nat.zero_mod, ↓reduceIte,
      Nat.zero_div]
  have h1 : interleave ρ σ 1 = ZFSet.omega.{u} := by simp only [interleave, Nat.mod_succ,
      one_ne_zero, ↓reduceIte, Nat.reduceDiv, σ]
  have h2 : interleave ρ σ 2 = ρ 1 := by simp only [interleave, Nat.mod_self, ↓reduceIte,
      Order.lt_two_iff, zero_le, Nat.div_self]
  have h3 : interleave ρ σ 3 = κ := by simp only [interleave, Nat.reduceMod, one_ne_zero,
      ↓reduceIte, Nat.reduceDiv, σ]
  have h5 : interleave ρ σ 5 = vStageIn M κ := by simp only [interleave, Nat.reduceMod,
      one_ne_zero, ↓reduceIte, Nat.reduceDiv, σ]
  rw [ZFFormula.isActiveLaverStageF, IsActiveLaverStage, realize_and, realize_and, realize_and,
    realize_mem, realize_mem, realize_isCardInF (h0.symm ▸ hρ 0), realize_ex]
  rw [h0, h1, h3]
  refine and_congr_right fun _ => and_congr_right fun hWα => and_congr_right fun hαCard => ?_
  constructor
  · rintro ⟨Vα, hVαM, hVα, hrFunc, hEx⟩
    rw [realize_isVStageF (by simpa [h0] using hρ 0) (by simpa [h0] using hαCard.1) hVαM] at hVα
    simp only [envCons_zero, envCons_succ, h0] at hVα; subst hVα
    rw [realize_isFunc hT (by simpa only [envCons_succ, h0] using hρ 0) (vStageIn_mem (hρ 0))
      (by simpa only [envCons_succ, h2] using hρ 1)] at hrFunc
    simp only [envCons_zero, envCons_succ, h0, h2] at hrFunc
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, h3] using hκM)] at hEx
    obtain ⟨lam, hlamκ, hlam⟩ := hEx
    simp only [envCons_succ, h3] at hlamκ
    have hlamM := hT hκM hlamκ
    rw [realize_and, realize_and, realize_isOrdinal hT hlamM,
      realize_subset hT (by simpa only [envCons_succ, h0] using hρ 0),
      realize_bex_of_transitive hT (by simpa only [envCons_succ, h5] using hVkM)] at hlam
    obtain ⟨hlamOrd, hαlam, x, hxVk, hCe⟩ := hlam
    simp only [envCons_zero, envCons_succ, h0, h5] at hαlam hxVk
    rw [realize_isLaverCounterexampleF (by simpa [h0] using hρ 0) (by simpa [h0] using hWα)
      (by simpa [h0] using hαCard.1) (by simpa [h2] using hρ 1) (by simpa [h0, h2] using hrFunc)
      (by simpa only [envCons_succ, envCons_zero] using hlamM) (hT hVkM hxVk)] at hCe
    simp only [envCons_zero, envCons_succ, h0, h2] at hCe
    exact ⟨hrFunc, lam, hlamκ, hlamOrd, hαlam, x, hxVk, hCe⟩
  · rintro ⟨hrFunc, lam, hlamκ, hlamOrd, hαlam, x, hxVk, hCe⟩
    have hlamM := hT hκM hlamκ
    refine ⟨vStageIn M (ρ 0), vStageIn_mem (hρ 0),
      (realize_isVStageF (by simpa [h0] using hρ 0) (by simpa [h0] using hαCard.1)
        (vStageIn_mem (hρ 0))).mpr (by simp only [envCons_zero, envCons_succ, h0]),
      (realize_isFunc hT (by simpa only [envCons_succ, h0] using hρ 0) (vStageIn_mem (hρ 0))
        (by simpa [h2] using hρ 1)).mpr (by simpa [h0, h2] using hrFunc), ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, h3] using hκM)]
    refine ⟨lam, by simpa only [envCons_succ, h3] using hlamκ, ?_⟩
    rw [realize_and, realize_and, realize_isOrdinal hT hlamM,
      realize_subset hT (by simpa only [envCons_succ, h0] using hρ 0),
      realize_bex_of_transitive hT (by simpa only [envCons_succ, h5] using hVkM)]
    refine ⟨hlamOrd, by simpa [h0] using hαlam, x, by simpa [h5] using hxVk, ?_⟩
    rw [realize_isLaverCounterexampleF (by simpa [h0] using hρ 0) (by simpa [h0] using hWα)
      (by simpa [h0] using hαCard.1) (by simpa [h2] using hρ 1) (by simpa [h0, h2] using hrFunc)
      (by simpa only [envCons_succ, envCons_zero] using hlamM) (hT hVkM hxVk)]
    simpa only [envCons_succ, h0, h2, envCons_zero] using hCe

private theorem definable3_laverStep {κ γ e : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκOrd : ZFSet.IsOrdinal κ)
    (hγM : γ ∈ M) (hγOrd : ZFSet.IsOrdinal γ)
    (heM : e ∈ M) (heFunc : ZFSet.IsFunc γ (vStageIn M κ) e)
    (heSurj : ∀ x ∈ vStageIn M κ, ∃ ξ ∈ γ, ZFSet.pair ξ x ∈ e) :
    Definable3 M (fun α r y => y = laverStep M κ γ e α r) := by
  let σ : ℕ → ZFSet.{u} := fun | 0 => ZFSet.omega.{u} | 1 => κ | 2 => vStageIn M κ
                               | 3 => γ | _ => e
  have hσM : ∀ i, σ i ∈ M := fun
    | 0 => TransitiveModel.omega_mem
    | 1 => hκM
    | 2 => vStageIn_mem hκM
    | 3 => hγM
    | _ + 4 => heM
  refine ⟨ZFFormula.isLaverChoiceF, σ, hσM, fun ρ hρ => ?_⟩
  dsimp only
  rw [(laverStep_spec hκM hWκ hκOrd hγOrd heFunc heSurj).2.2 (ρ 2)]
  have hT := TransitiveModel.trans (M := M)
  have hVkM : vStageIn M κ ∈ M := vStageIn_mem hκM
  have h0 : interleave ρ σ 0 = ρ 0 := by simp only [interleave, Nat.zero_mod, ↓reduceIte,
      Nat.zero_div]
  have h2 : interleave ρ σ 2 = ρ 1 := by simp only [interleave, Nat.mod_self, ↓reduceIte,
      Order.lt_two_iff, zero_le, Nat.div_self]
  have h3 : interleave ρ σ 3 = κ := by simp only [interleave, Nat.reduceMod, one_ne_zero,
      ↓reduceIte, Nat.reduceDiv, σ]
  have h4 : interleave ρ σ 4 = ρ 2 := by simp only [interleave, Nat.reduceMod, ↓reduceIte,
      Nat.reduceDiv]
  have h5 : interleave ρ σ 5 = vStageIn M κ := by simp only [interleave, Nat.reduceMod,
      one_ne_zero, ↓reduceIte, Nat.reduceDiv, σ]
  have h7 : interleave ρ σ 7 = γ := by simp only [interleave, Nat.reduceMod, one_ne_zero,
      ↓reduceIte, Nat.reduceDiv, σ]
  have h9 : interleave ρ σ 9 = e := by simp only [interleave, Nat.reduceMod, one_ne_zero,
      ↓reduceIte, Nat.reduceDiv, σ]
  rw [ZFFormula.isLaverChoiceF, IsLaverChoice, realize_or, realize_and, realize_and,
    realize_not, realize_isActiveLaverStageF (γ := γ) (e := e) hκM ρ hρ,
    realize_isEmpty hT (h4.symm ▸ hρ 2), h4]
  refine (or_congr ?_ Iff.rfl).symm
  refine and_congr_right fun hAct => ?_
  obtain ⟨_, hWα, hαCard, hrFunc, _⟩ := hAct
  rw [realize_bex_of_transitive hT (h3.symm ▸ hκM), h3]
  refine exists_congr fun lam₁ => and_congr_right fun hlam₁κ => ?_
  have hlam₁M := hT hκM hlam₁κ
  rw [realize_and, realize_and, realize_and, realize_isOrdinal hT hlam₁M,
    realize_subset hT (by simpa [h0] using hρ 0), realize_ball_of_transitive hT hlam₁M,
    realize_bex_of_transitive hT (by simpa only [envCons_succ, h7] using hγM)]
  simp only [envCons_zero, envCons_succ, h0, h7]
  refine and_congr Iff.rfl (and_congr Iff.rfl (and_congr ?_ ?_))
  · refine forall_congr' fun lam' => imp_congr_right fun hlam' => ?_
    have hlam'M := hT hlam₁M hlam'
    rw [realize_imp, realize_subset hT (by simpa only [envCons_succ, h0] using hρ 0), realize_not,
      realize_bex_of_transitive hT (by simpa only [envCons_succ, h5] using hVkM)]
    simp only [envCons_zero, envCons_succ, h0, h5]
    refine imp_congr_right fun _ => not_congr (exists_congr fun x => and_congr_right fun hxVk => ?_)
    rw [realize_isLaverCounterexampleF (by simpa [h0] using hρ 0) (by simpa [h0] using hWα)
      (by simpa [h0] using hαCard.1) (by simpa [h2] using hρ 1) (by simpa [h0, h2] using hrFunc)
      (by simpa only [envCons_succ, envCons_zero] using hlam'M) (hT hVkM hxVk)]
    simp only [envCons_zero, envCons_succ, h0, h2]
  · refine exists_congr fun ξ => and_congr_right fun hξγ => ?_
    have hξM := hT hγM hξγ
    rw [realize_and, realize_and, realize_pairMemF (by simpa only [envCons_succ, h9] using heM),
      realize_isLaverCounterexampleF (by simpa [h0] using hρ 0) (by simpa [h0] using hWα)
        (by simpa [h0] using hαCard.1) (by simpa [h2] using hρ 1) (by simpa [h0, h2] using hrFunc)
        (by simpa using hlam₁M) (by simpa [h4] using hρ 2),
      realize_ball_of_transitive hT hξM]
    simp only [envCons_zero, envCons_succ, h0, h2, h4, h9]
    refine and_congr Iff.rfl
      (and_congr Iff.rfl (forall_congr' fun η => imp_congr_right fun hη => ?_))
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, h5] using hVkM)]
    simp only [envCons_succ, h5]
    refine forall_congr' fun y' => imp_congr_right fun hy'Vk => ?_
    rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ, h9] using heM), realize_not,
      realize_isLaverCounterexampleF (by simpa [h0] using hρ 0) (by simpa [h0] using hWα)
        (by simpa [h0] using hαCard.1) (by simpa [h2] using hρ 1) (by simpa [h0, h2] using hrFunc)
        (by simpa only [envCons_succ, envCons_zero] using hlam₁M) (hT hVkM hy'Vk)]
    simp only [envCons_zero, envCons_succ, h0, h2, h9]

/-- Construction of the Laver candidate `f = wfRecGraph (laverStep M κ γ e) κ ∈ M` and proof that
it satisfies `isLaverSpecF 0 1` at `[f, κ]`. -/
private theorem exists_laverCandidate_spec {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκOrd : ZFSet.IsOrdinal κ) :
    ∃ f ∈ M, ZFSet.IsFunc κ (vStageIn M κ) f ∧
      Realize M (ZFFormula.isLaverSpecF 0 1) (fun | 0 => f | _ => κ) := by
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice (vStageIn_mem hκM)
  let G := laverStep M κ γ e
  have hGMem : ∀ x ∈ M, ∀ r ∈ M, G x r ∈ M := fun _ _ _ _ =>
    TransitiveModel.trans (vStageIn_mem hκM)
      (laverStep_spec hκM hWκ hκOrd hγOrd heFunc heSurj).1
  have hGDef : Definable3 M (fun x r y => y = G x r) :=
    definable3_laverStep hκM hWκ hκOrd hγM hγOrd heM heFunc heSurj
  let f := wfRecGraph G κ
  have hfM : f ∈ M := wfRecGraph_mem hGMem hGDef hκM
  have hfFunc : ZFSet.IsFunc κ (vStageIn M κ) f := by
    refine ⟨fun p hp => ?_, fun α hακ => ?_⟩
    · obtain ⟨α, hακ, rfl⟩ := mem_wfRecGraph.mp hp
      refine ZFSet.pair_mem_prod.mpr ⟨hακ, ?_⟩
      rw [wfRec_eq]
      exact (laverStep_spec hκM hWκ hκOrd hγOrd heFunc heSurj).1
    · refine ⟨wfRec G α, mem_wfRecGraph.mpr ⟨α, hακ, rfl⟩, fun y hy => ?_⟩
      obtain ⟨α', _, hp⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rfl
  have hfRestr : ∀ α ∈ κ, restrict f α = wfRecGraph G α := fun α hακ => by
    ext p; rw [mem_restrict]
    constructor
    · rintro ⟨hpf, a, haα, b, rfl⟩
      obtain ⟨a', _, hp⟩ := mem_wfRecGraph.mp hpf
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact mem_wfRecGraph.mpr ⟨a, haα, rfl⟩
    · intro hp
      obtain ⟨a, haα, rfl⟩ := mem_wfRecGraph.mp hp
      exact ⟨mem_wfRecGraph.mpr ⟨a, hκOrd.isTransitive.mem_trans haα hακ, rfl⟩, a, haα, _, rfl⟩
  refine ⟨f, hfM, hfFunc, (realize_isLaverSpecF hfM hκM hκOrd).mpr ⟨hfFunc, ?_⟩⟩
  intro α hακ hWα hαCard hrFunc hEx
  have hAct : IsActiveLaverStage M κ α (wfRecGraph G α) := by
    rw [← hfRestr α hακ]
    exact ⟨hακ, hWα, hαCard, hrFunc, hEx⟩
  have hSpec := (laverStep_spec (α := α) (r := wfRecGraph G α)
    hκM hWκ hκOrd hγOrd heFunc heSurj).2.1
  rcases hSpec with ⟨_, lam₁, hlam₁κ, hlam₁Ord, hαlam₁, hMin, ξ, _, hξy, hyCe, _⟩ | ⟨hNot, _⟩
  · have hyEq : wfRec G α = laverStep M κ γ e α (wfRecGraph G α) := wfRec_eq G α
    rw [← hfRestr α hακ] at hyEq hMin hyCe
    refine ⟨lam₁, hlam₁κ, hlam₁Ord, hαlam₁, hMin, wfRec G α, ?_,
      mem_wfRecGraph.mpr ⟨α, hακ, rfl⟩, hyEq.symm ▸ hyCe⟩
    rw [hyEq]
    exact (laverStep_spec hκM hWκ hκOrd hγOrd heFunc heSurj).1
  · exact (hNot hAct).elim

private theorem restrict_ultrapowerEmb_eq_self {κ lam U f : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκOrd : ZFSet.IsOrdinal κ)
    (hSmallV : ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M (vStageIn M α) γ)
    (hlamM : lam ∈ M) (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    (hfM : f ∈ M) (hfFunc : ZFSet.IsFunc κ (vStageIn M κ) f) :
    restrict (ultrapowerEmb M hκM hWκ hlamM hU f) κ = f := by
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let j := ultrapowerEmb M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hjfN : j f ∈ N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hfM
  have hjfFn : IsFunction (j f) :=
    (realize_isFunctionF (M := N) hjfN).mp
      ((ultrapowerEmb_elementary hκM hWκ hlamM hU (ZFFormula.isFunctionF 0)
        (fun _ => f) (fun _ => hfM)).mp
        ((realize_isFunctionF hfM).mpr (isFunction_of_isFunc hfFunc)))
  ext p
  rw [mem_restrict]
  constructor
  · rintro ⟨hpjf, α, hακ, y, rfl⟩
    have hαM := TransitiveModel.trans hκM hακ
    have hyM := TransitiveModel.trans (vStageIn_mem hκM) (apply_mem_codomain hfFunc hακ)
    let ρp : ℕ → ZFSet.{u} := fun | 0 => α | 1 => apply f α | _ => f
    have hρp : ∀ i, ρp i ∈ M := fun | 0 => hαM | 1 => hyM | _ + 2 => hfM
    have hPairM : Realize M (pairMemF 0 1 2) ρp :=
      (realize_pairMemF hfM).mpr (pair_apply_mem (isFunction_of_isFunc hfFunc)
        ((dom_eq_of_isFunc hfFunc).symm ▸ hακ))
    have hPairN := (ultrapowerEmb_elementary hκM hWκ hlamM hU (pairMemF 0 1 2) ρp hρp).mp hPairM
    rw [realize_pairMemF (M := N) hjfN] at hPairN
    simp only [Function.comp_apply, ρp,
      j_U_eq_self_of_lt_kappa hκM hWκ hκOrd hlamM hU hακ,
      j_U_eq_self_of_mem_vStageIn hκM hWκ hκOrd hSmallV hlamM hU
        (apply_mem_codomain hfFunc hακ)] at hPairN
    have hyEq : y = apply f α := hjfFn.2 α y (apply f α) hpjf hPairN
    rw [hyEq]
    exact pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hακ)
  · intro hpf
    obtain ⟨α, hακ, y, hyVk, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hpf)
    have hαM := TransitiveModel.trans hκM hακ
    have hyM := TransitiveModel.trans (vStageIn_mem hκM) hyVk
    let ρp : ℕ → ZFSet.{u} := fun | 0 => α | 1 => y | _ => f
    have hρp : ∀ i, ρp i ∈ M := fun | 0 => hαM | 1 => hyM | _ + 2 => hfM
    have hPairN := (ultrapowerEmb_elementary hκM hWκ hlamM hU (pairMemF 0 1 2) ρp hρp).mp
      ((realize_pairMemF hfM).mpr hpf)
    rw [realize_pairMemF (M := N) hjfN] at hPairN
    simp only [Function.comp_apply, ρp,
      j_U_eq_self_of_lt_kappa hκM hWκ hκOrd hlamM hU hακ,
      j_U_eq_self_of_mem_vStageIn hκM hWκ hκOrd hSmallV hlamM hU hyVk] at hPairN
    exact ⟨hPairN, α, hακ, y, rfl⟩

/-- **Laver's 1978 Diamond Theorem (`exists_laverFunction_of_supercompact`)**:
Every supercompact cardinal `κ` inside a transitive model `M` of ZFC carries a Laver function
`f : κ → V_κ^M` in `M`. -/
theorem exists_laverFunction_of_supercompact {κ : ZFSet.{u}} (hSC : IsSupercompactIn M κ) :
    ∃ f ∈ M, IsLaverFunctionIn M κ f := by
  have ⟨hκM, hWκ, hκReg, hUlt⟩ := hSC
  have hκCard : IsCardinalIn M κ := hκReg.1
  have hκOrd : ZFSet.IsOrdinal κ := hκCard.1
  have hSmallV : ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M (vStageIn M α) γ :=
    fun α hα => exists_lt_hasInjectionIn_vStageIn_of_isSupercompactIn hSC hα
  obtain ⟨f, hfM, hfFunc, hfSpec⟩ := exists_laverCandidate_spec hκM hWκ hκOrd
  refine ⟨f, hfM, hfM, hfFunc, ?_⟩
  intro x₀ hx₀M lam₀ hlam₀M hlam₀Ord hκlam₀ hx₀Inj
  by_contra hFail
  have hNoWitness : ∀ U, ¬ (IsNormalFineKappaCompleteUltrafilterIn M κ lam₀ U ∧
      UltApplyAtKappaEq M κ lam₀ U f x₀) := fun U ⟨hU₀, hApp⟩ =>
    hFail ⟨hκM, hWκ, hlam₀M, U, hU₀,
      (ultApplyAtKappaEq_iff_ultrapowerEmb hκM hWκ hκCard hlam₀M hlam₀Ord hκlam₀ hU₀
        hfM hfFunc).mp hApp⟩
  -- Choose `lam` large enough so `N_U` agrees with `M` on `P_κ(lam₁)`, `𝒫(P_κ(lam₁))`, `tc {x₀}`,
  -- and contains `x₀ ∈ V_{j_U κ}^{N_U}`.
  let P₀ := pKappaLambdaIn M κ lam₀
  let Q₀ := TransitiveModel.powersetIn M P₀
  have hP₀M : P₀ ∈ M := pKappaLambdaIn_mem hκM hlam₀M
  have hQ₀M : Q₀ ∈ M := TransitiveModel.powersetIn_mem hP₀M
  have hrkM : x₀.rank.toZFSet ∈ M := rank_toZFSet_mem hx₀M
  let A := lam₀ ∪ x₀.rank.toZFSet ∪ P₀ ∪ Q₀
  have hAM : A ∈ M := TransitiveModel.union_mem
    (TransitiveModel.union_mem (TransitiveModel.union_mem hlam₀M hrkM) hP₀M) hQ₀M
  let lam := cardSuccIn M A
  have hlamM : lam ∈ M := cardSuccIn_mem hAM
  have hlamCard : IsCardinalIn M lam := isCardinalIn_cardSuccIn hAM
  have hlamOrd : ZFSet.IsOrdinal lam := hlamCard.1
  have hAInj : HasInjectionIn M A lam := hasInjectionIn_self_cardSuccIn hAM
  have hOrdInLam : ∀ μ ∈ M, ZFSet.IsOrdinal μ → μ ⊆ A → μ ∈ lam := fun μ hμM hμOrd hμA => by
    rcases ZFSet.IsOrdinal.mem_trichotomous hμOrd hlamOrd with hlt | heq | hgt
    · exact hlt
    · exact (not_hasInjectionIn_cardSuccIn hAM
        (by change HasInjectionIn M lam A; rw [← heq]; exact hasInjectionIn_of_subset hμM hμA)).elim
    · exact (not_hasInjectionIn_cardSuccIn hAM
        (hasInjectionIn_trans hlamM hμM hAM
          (hasInjectionIn_of_subset hlamM (hμOrd.isTransitive _ hgt))
          (hasInjectionIn_of_subset hμM hμA))).elim
  have hlam₀InLam : lam₀ ∈ lam :=
    hOrdInLam lam₀ hlam₀M hlam₀Ord (fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
      (Or.inl (ZFSet.mem_union.mpr (Or.inl hz))))))
  have hrkInLam : x₀.rank.toZFSet ∈ lam :=
    hOrdInLam x₀.rank.toZFSet hrkM (ZFSet.isOrdinal_toZFSet _)
      (fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
        (Or.inl (ZFSet.mem_union.mpr (Or.inr hz))))))
  have hlam₀SubLam : lam₀ ⊆ lam := hlamOrd.isTransitive _ hlam₀InLam
  have hκSubLam : κ ⊆ lam := fun z hz => hlam₀SubLam (hκlam₀ hz)
  obtain ⟨U, _, hU⟩ := hUlt lam hlamM hlamOrd hκSubLam
  let N := ultrapowerCarrier M hκM hWκ hlamM hU
  let j := ultrapowerEmb M hκM hWκ hlamM hU
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  -- Transfer `isLaverSpecF` to `N` via `j`!
  let ρM : ℕ → ZFSet.{u} := fun | 0 => f | _ => κ
  have hρM : ∀ i, ρM i ∈ M := fun | 0 => hfM | _ + 1 => hκM
  have hjSpec := (ultrapowerEmb_elementary hκM hWκ hlamM hU (ZFFormula.isLaverSpecF 0 1) ρM hρM).mp
    hfSpec
  have hjfN : j f ∈ N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hfM
  have hjκN : j κ ∈ N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hκM
  have hjκOrd : ZFSet.IsOrdinal (j κ) := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hκM hκOrd
  have hjSpec' : Realize N (ZFFormula.isLaverSpecF 0 1) (fun | 0 => j f | _ => j κ) := by
    refine (realize_congr fun i _ => ?_).mp hjSpec
    cases i <;> rfl
  obtain ⟨hjfFunc, hjStage⟩ := (realize_isLaverSpecF (M := N) hjfN hjκN hjκOrd).mp hjSpec'
  -- Verify `κ ∈ j κ`, `restrict (j f) κ = f`, `lam₀ ∈ j κ`, `x₀ ∈ V_{j κ}^N`, and counterexample!
  have hlamInJκ : lam ∈ j κ := j_U_kappa_gt_lambda hκM hWκ hκCard hlamM hlamOrd hU
  have hlam₀InJκ : lam₀ ∈ j κ := hjκOrd.isTransitive.mem_trans hlam₀InLam hlamInJκ
  have hκInJκ : κ ∈ j κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd hlam₀Ord with hlt | heq | hgt
    · exact hjκOrd.isTransitive.mem_trans hlt hlam₀InJκ
    · exact heq ▸ hlam₀InJκ
    · exact (ZFSet.mem_irrefl _ (hκlam₀ hgt)).elim
  have hκCardN : IsCardinalIn N κ :=
    ⟨hκOrd, fun α hα ⟨g, hgN, hgInj⟩ =>
      hκCard.2 α hα ⟨g, ultrapowerCarrier_subset hκM hWκ hlamM hU hgN, hgInj⟩⟩
  have hVEq : vStageIn N κ = vStageIn M κ :=
    vStageIn_ultrapower_eq hκM hWκ hκOrd hSmallV hlamM hU
  have hRestrEq : restrict (j f) κ = f :=
    restrict_ultrapowerEmb_eq_self hκM hWκ hκOrd hSmallV hlamM hU hfM hfFunc
  have htc₀N : tc ({x₀} : ZFSet.{u}) ∈ N := by
    have htc₀M : tc ({x₀} : ZFSet.{u}) ∈ M := tc_mem (TransitiveModel.singleton_mem hx₀M)
    have hθM := cardSuccIn_mem (M := M) hlamM
    have hθCard := isCardinalIn_cardSuccIn (M := M) hlamM
    have htcInjLam : HasInjectionIn M (tc ({x₀} : ZFSet.{u})) lam :=
      hasInjectionIn_trans htc₀M hlam₀M hlamM hx₀Inj (hasInjectionIn_of_subset hlam₀M hlam₀SubLam)
    have htcInH : tc ({x₀} : ZFSet.{u}) ∈ heredCardLtIn M (cardSuccIn M lam) :=
      (mem_heredCardLtIn hθM hθCard).mpr ⟨htc₀M, lam, mem_cardSuccIn_of_isOrdinal hlamM hlamOrd, by
        have hEq : tc (tc ({x₀} : ZFSet.{u})) = tc ({x₀} : ZFSet.{u}) :=
          ZFSet.ext fun z => ⟨fun hz => tc_subset_of_isTransitive (fun _ h => h)
            (isTransitive_tc _) hz, fun hz => subset_tc _ hz⟩
        rwa [hEq]⟩
    exact heredCardLtIn_subset_ultrapower hκM hWκ hκCard hlamM hlamOrd hU _ htcInH
  have hx₀N : x₀ ∈ N := TransitiveModel.trans htc₀N (subset_tc _ (ZFSet.mem_singleton.mpr rfl))
  have hx₀Vjκ : x₀ ∈ vStageIn N (j κ) := (mem_vStageIn_iff (M := N) hjκN hjκOrd).mpr
    ⟨hx₀N, by
      have h1 := ZFSet.rank_lt_of_mem (hjκOrd.isTransitive.mem_trans hrkInLam hlamInJκ)
      rwa [Ordinal.rank_toZFSet] at h1⟩
  have hlam₀N : lam₀ ∈ N := TransitiveModel.trans hjκN hlam₀InJκ
  have hx₀InjN : HasInjectionIn N (tc ({x₀} : ZFSet.{u})) lam₀ :=
    (hasInjectionIn_ultrapower_iff hκM hWκ hκCard hlamM hlamOrd hU htc₀N hlam₀N
      (hasInjectionIn_trans (tc_mem (TransitiveModel.singleton_mem hx₀M)) hlam₀M hlamM hx₀Inj
        (hasInjectionIn_of_subset hlam₀M hlam₀SubLam))).mpr hx₀Inj
  have hP₀Inj : HasInjectionIn M P₀ lam := hasInjectionIn_trans hP₀M hAM hlamM
    (hasInjectionIn_of_subset hP₀M fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
      (Or.inr hz)))) hAInj
  have hQ₀Inj : HasInjectionIn M Q₀ lam := hasInjectionIn_trans hQ₀M hAM hlamM
    (hasInjectionIn_of_subset hQ₀M fun z hz => ZFSet.mem_union.mpr (Or.inr hz)) hAInj
  have hx₀CeN : IsLaverCounterexampleIn N κ f lam₀ x₀ := by
    refine ⟨hx₀InjN, fun ⟨U₀, hU₀N, hAppN⟩ => ?_⟩
    have hU₀M : IsNormalFineKappaCompleteUltrafilterIn M κ lam₀ U₀ :=
      (isNormalFineKappaCompleteUltrafilterIn_ultrapower_iff hκM hWκ hκCard hlamM hlamOrd hU
        hlam₀M hlam₀Ord hκlam₀ hlam₀SubLam hP₀Inj hQ₀Inj).mp hU₀N
    have hAppM : UltApplyAtKappaEq M κ lam₀ U₀ f x₀ :=
      (ultApplyAtKappaEq_ultrapower_iff hκM hWκ hκCard hSmallV hlamM hlamOrd hU
        hlam₀M hlam₀Ord hκlam₀ hlam₀SubLam hP₀Inj hQ₀Inj hU₀M hfM hfFunc).mp hAppN
    exact hNoWitness U₀ ⟨hU₀M, hAppM⟩
  -- Invoke `hjStage` at `κ ∈ j κ` to get minimal `lam₁ ∈ j κ` and `x₁ = apply (j f) κ`!
  obtain ⟨lam₁, hlam₁Jκ, hlam₁Ord, hκlam₁, hMinLam₁, x₁, hx₁Vjκ, hκx₁, hx₁CeN⟩ :=
    hjStage κ hκInJκ hWκ hκCardN (by rw [hRestrEq, hVEq]; exact hfFunc)
      ⟨lam₀, hlam₀InJκ, hlam₀Ord, hκlam₀, x₀, hx₀Vjκ, hRestrEq.symm ▸ hx₀CeN⟩
  rw [hRestrEq] at hMinLam₁ hx₁CeN
  have hlam₁Sub₀ : lam₁ ⊆ lam₀ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hlam₁Ord hlam₀Ord with hlt | heq | hgt
    · exact hlam₀Ord.isTransitive _ hlt
    · exact heq ▸ fun _ h => h
    · exact (hMinLam₁ lam₀ hgt hκlam₀ ⟨x₀, hx₀Vjκ, hx₀CeN⟩).elim
  have hlam₁SubLam : lam₁ ⊆ lam := fun z hz => hlam₀SubLam (hlam₁Sub₀ hz)
  have hlam₁M : lam₁ ∈ M := ultrapowerCarrier_subset hκM hWκ hlamM hU
    (TransitiveModel.trans hjκN hlam₁Jκ)
  -- Factor `j_U = k ∘ j_{U₁}` along `lam₁ ⊆ lam`!
  let hU₁ := isNormalFineKappaCompleteUltrafilterIn_restricted hκM hlamM hlam₁M hlam₁SubLam hU
  let U₁ := restrictedUltrafilter M κ lam U lam₁
  obtain ⟨hkMem, hkElem, hkComp, hkAlpha, hkLam, hkH⟩ :=
    ultrapower_factor_restriction hκM hWκ hκCard hlamM hlamOrd hlam₁M hlam₁Ord hlam₁SubLam hU
  let N₁ := ultrapowerCarrier M hκM hWκ hlam₁M hU₁
  let j₁ := ultrapowerEmb M hκM hWκ hlam₁M hU₁
  let k := factorEmb M hκM hWκ hlamM hlam₁M hlam₁SubLam hU
  have hx₁M : x₁ ∈ M := ultrapowerCarrier_subset hκM hWκ hlamM hU
    (TransitiveModel.trans (vStageIn_mem (M := N) hjκN) hx₁Vjκ)
  have hx₁InjM : HasInjectionIn M (tc ({x₁} : ZFSet.{u})) lam₁ :=
    let ⟨g, hgN, hgInj⟩ := hx₁CeN.1
    ⟨g, ultrapowerCarrier_subset hκM hWκ hlamM hU hgN, hgInj⟩
  have hx₁InH₁ : x₁ ∈ heredCardLtIn M (cardSuccIn M lam₁) := by
    refine (mem_heredCardLtIn (cardSuccIn_mem hlam₁M) (isCardinalIn_cardSuccIn hlam₁M)).mpr
      ⟨hx₁M, lam₁, mem_cardSuccIn_of_isOrdinal hlam₁M hlam₁Ord,
        hasInjectionIn_trans (tc_mem hx₁M) (tc_mem (TransitiveModel.singleton_mem hx₁M)) hlam₁M
          (hasInjectionIn_of_subset (tc_mem hx₁M)
            (tc_subset_of_isTransitive (fun z hz => isTransitive_tc _ _
              (subset_tc _ (ZFSet.mem_singleton.mpr rfl)) hz) (isTransitive_tc _)))
          hx₁InjM⟩
  have hkx₁ : k x₁ = x₁ := hkH x₁ hx₁InH₁
  have hkκ : k κ = κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd hlam₁Ord with hlt | heq | hgt
    · exact hkAlpha κ hlt
    · exact heq ▸ hkLam
    · exact (ZFSet.mem_irrefl _ (hκlam₁ hgt)).elim
  have hx₁N₁ : x₁ ∈ N₁ :=
    heredCardLtIn_subset_ultrapower hκM hWκ hκCard hlam₁M hlam₁Ord hU₁ x₁ hx₁InH₁
  have hκN₁ : κ ∈ N₁ := ord_mem_ultrapowerCarrier hκM hWκ hlam₁M hU₁ hκM hκOrd
  have hj₁fN₁ : j₁ f ∈ N₁ := ultrapowerEmb_mem_carrier hκM hWκ hlam₁M hU₁ hfM
  have hPairN₁ : ZFSet.pair κ x₁ ∈ j₁ f := by
    let ρk : ℕ → ZFSet.{u} := fun | 0 => κ | 1 => x₁ | _ => j₁ f
    have hρk : ∀ i, ρk i ∈ N₁ := fun | 0 => hκN₁ | 1 => hx₁N₁ | _ + 2 => hj₁fN₁
    have hInN : Realize N (pairMemF 0 1 2) (k ∘ ρk) := by
      rw [realize_pairMemF (M := N) (hkMem (j₁ f) hj₁fN₁)]
      change ZFSet.pair (k κ) (k x₁) ∈ k (j₁ f)
      rw [hkκ, hkx₁]
      dsimp only [k, j₁]
      rw [hkComp f hfM]
      exact hκx₁
    have hInN₁ := (hkElem (pairMemF 0 1 2) ρk hρk).mpr hInN
    let _ : TransitiveModel N₁ := transitiveModel_ultrapowerCarrier hκM hWκ hlam₁M hU₁
    exact (realize_pairMemF (M := N₁) hj₁fN₁).mp hInN₁
  have hj₁fFn : IsFunction (j₁ f) := by
    let _ : TransitiveModel N₁ := transitiveModel_ultrapowerCarrier hκM hWκ hlam₁M hU₁
    exact (realize_isFunctionF (M := N₁) hj₁fN₁).mp
      ((ultrapowerEmb_elementary hκM hWκ hlam₁M hU₁ (ZFFormula.isFunctionF 0)
        (fun _ => f) (fun _ => hfM)).mp
        ((realize_isFunctionF hfM).mpr (isFunction_of_isFunc hfFunc)))
  have hApp₁M : UltApplyAtKappaEq M κ lam₁ U₁ f x₁ :=
    (ultApplyAtKappaEq_iff_ultrapowerEmb hκM hWκ hκCard hlam₁M hlam₁Ord hκlam₁ hU₁ hfM hfFunc).mpr
      (apply_eq_of_mem hj₁fFn hPairN₁)
  -- Transfer `U₁` and `hApp₁M` from `M` to `N`!
  have hP₁Sub₀ : pKappaLambdaIn M κ lam₁ ⊆ P₀ := fun z hz => by
    obtain ⟨hzM, hzSub, γ, hγκ, hzγ⟩ := (mem_pKappaLambdaIn hlam₁M).mp hz
    exact (mem_pKappaLambdaIn hlam₀M).mpr ⟨hzM, fun w hw => hlam₁Sub₀ (hzSub hw), γ, hγκ, hzγ⟩
  have hP₁Inj : HasInjectionIn M (pKappaLambdaIn M κ lam₁) lam :=
    hasInjectionIn_trans (pKappaLambdaIn_mem hκM hlam₁M) hP₀M hlamM
      (hasInjectionIn_of_subset (pKappaLambdaIn_mem hκM hlam₁M) hP₁Sub₀) hP₀Inj
  have hQ₁Sub₀ : TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam₁) ⊆ Q₀ := fun B hB => by
    obtain ⟨hBM, hBSub⟩ := (TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlam₁M)).mp hB
    exact (TransitiveModel.mem_powersetIn hP₀M).mpr ⟨hBM, fun z hz => hP₁Sub₀ (hBSub hz)⟩
  have hQ₁Inj : HasInjectionIn M (TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam₁)) lam :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem (pKappaLambdaIn_mem hκM hlam₁M)) hQ₀M hlamM
      (hasInjectionIn_of_subset (TransitiveModel.powersetIn_mem (pKappaLambdaIn_mem hκM hlam₁M))
        hQ₁Sub₀) hQ₀Inj
  have hU₁N : IsNormalFineKappaCompleteUltrafilterIn N κ lam₁ U₁ :=
    (isNormalFineKappaCompleteUltrafilterIn_ultrapower_iff hκM hWκ hκCard hlamM hlamOrd hU
      hlam₁M hlam₁Ord hκlam₁ hlam₁SubLam hP₁Inj hQ₁Inj).mpr hU₁
  have hApp₁N : UltApplyAtKappaEq N κ lam₁ U₁ f x₁ :=
    (ultApplyAtKappaEq_ultrapower_iff hκM hWκ hκCard hSmallV hlamM hlamOrd hU
      hlam₁M hlam₁Ord hκlam₁ hlam₁SubLam hP₁Inj hQ₁Inj hU₁ hfM hfFunc).mpr hApp₁M
  exact hx₁CeN.2 ⟨U₁, hU₁N, hApp₁N⟩

end TopologyByExample.Forcing

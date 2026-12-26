/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable

/-!
# Successor cardinals in a model

The least ordinal of the model which does not inject into a given set. It is a cardinal and, for an
infinite cardinal, its successor. Infinite cardinals are limit ordinals.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Auxiliary set of ordinals in `M` that do not inject into `a` inside `M`. -/
def cardSuccSet (M : Set ZFSet.{u}) (a : ZFSet.{u}) : Set Ordinal.{u} :=
  { α | α.toZFSet ∈ M ∧ ¬ HasInjectionIn M α.toZFSet a }

theorem cardSuccSet_nonempty {a : ZFSet.{u}} (ha : a ∈ M) :
    (cardSuccSet M a).Nonempty := by
  obtain ⟨γ, hγM, hγOrd, hno⟩ := exists_ordinal_not_hasInjectionIn (M := M) ha
  exact ⟨γ.rank, hγOrd.toZFSet_rank_eq.symm ▸ hγM, hγOrd.toZFSet_rank_eq.symm ▸ hno⟩

open scoped Classical in
/-- The cardinal successor `a⁺` inside `M`: the least ordinal `κ ∈ M` such that there is no
injection in `M` from `κ` into `a`. -/
def cardSuccIn (M : Set ZFSet.{u}) [TransitiveModel M] (a : ZFSet.{u}) : ZFSet.{u} :=
  if ha : a ∈ M then
    (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) (cardSuccSet M a)
      (cardSuccSet_nonempty ha)).toZFSet
  else ∅

theorem cardSuccIn_mem {a : ZFSet.{u}} (ha : a ∈ M) : cardSuccIn M a ∈ M := by
  simp only [cardSuccIn, ha, ↓reduceDIte]
  exact (WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) (cardSuccSet M a)
    (cardSuccSet_nonempty ha)).1

theorem isOrdinal_cardSuccIn {a : ZFSet.{u}} (ha : a ∈ M) :
    ZFSet.IsOrdinal (cardSuccIn M a) := by
  simp only [cardSuccIn, ha, ↓reduceDIte]
  exact ZFSet.isOrdinal_toZFSet _

theorem not_hasInjectionIn_cardSuccIn {a : ZFSet.{u}} (ha : a ∈ M) :
    ¬ HasInjectionIn M (cardSuccIn M a) a := by
  simp only [cardSuccIn, ha, ↓reduceDIte]
  exact (WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) (cardSuccSet M a)
    (cardSuccSet_nonempty ha)).2

theorem hasInjectionIn_of_mem_cardSuccIn {a α : ZFSet.{u}} (ha : a ∈ M)
    (hα : α ∈ cardSuccIn M a) : HasInjectionIn M α a := by
  by_contra hno
  have hκM := cardSuccIn_mem (M := M) ha
  have hκOrd := isOrdinal_cardSuccIn (M := M) ha
  have hαM : α ∈ M := TransitiveModel.trans hκM hα
  have hαOrd : α.IsOrdinal := hκOrd.mem hα
  simp only [cardSuccIn, ha, ↓reduceDIte] at hα
  have hlt : α.rank < WellFounded.min (wellFounded_lt (α := Ordinal.{u}))
      (cardSuccSet M a) (cardSuccSet_nonempty ha) := by
    have := ZFSet.rank_lt_of_mem hα
    rwa [Ordinal.rank_toZFSet] at this
  exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) (cardSuccSet M a)
    (show α.rank ∈ cardSuccSet M a from
      ⟨hαOrd.toZFSet_rank_eq.symm ▸ hαM, hαOrd.toZFSet_rank_eq.symm ▸ hno⟩) hlt

theorem isCardinalIn_cardSuccIn {a : ZFSet.{u}} (ha : a ∈ M) :
    IsCardinalIn M (cardSuccIn M a) := by
  refine ⟨isOrdinal_cardSuccIn ha, fun α hα hinj => ?_⟩
  have hκM := cardSuccIn_mem (M := M) ha
  have hαM := TransitiveModel.trans hκM hα
  exact not_hasInjectionIn_cardSuccIn ha
    (hasInjectionIn_trans hκM hαM ha hinj (hasInjectionIn_of_mem_cardSuccIn ha hα))

theorem mem_cardSuccIn_of_isOrdinal {α : ZFSet.{u}} (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α) :
    α ∈ cardSuccIn M α := by
  have hκOrd := isOrdinal_cardSuccIn (M := M) hαM
  rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd hκOrd with h | heq | hgt
  · exact h
  · exact (not_hasInjectionIn_cardSuccIn hαM (heq ▸ hasInjectionIn_refl hαM)).elim
  · exact (not_hasInjectionIn_cardSuccIn hαM
      (hasInjectionIn_of_subset (cardSuccIn_mem hαM) (hαOrd.isTransitive _ hgt))).elim

/-- Every infinite cardinal `κ ∈ M` (`ω ⊆ κ`) is a limit ordinal. -/
theorem isLimitOrdinal_of_isCardinalIn {κ : ZFSet.{u}} (hκM : κ ∈ M)
    (hκ : IsCardinalIn M κ) (hinf : ZFSet.omega ⊆ κ) : IsLimitOrdinal κ := by
  refine ⟨hκ.1, fun h0 => ZFSet.notMem_empty _ (h0 ▸ hinf ZFSet.omega_zero), fun β hβ => ?_⟩
  have hβOrd := hκ.1.mem hβ
  have hsOrd := ZFSet.isOrdinal_succ hβOrd
  rcases ZFSet.IsOrdinal.mem_trichotomous hsOrd hκ.1 with hlt | heq | hgt
  · exact hlt
  · exfalso
    -- `κ = insert β β`, so `β` is an infinite ordinal and `κ` injects into `β` by shifting `ω`!
    have hβM : β ∈ M := TransitiveModel.trans hκM hβ
    have hWsub : ZFSet.omega ⊆ β := by
      intro x hx
      have hxs : insert x x ∈ ZFSet.omega := ZFSet.omega_succ hx
      have hxsk : insert x x ∈ insert β β := heq ▸ hinf hxs
      rcases ZFSet.mem_insert_iff.mp hxsk with hEq | hlt'
      · exact hEq ▸ ZFSet.mem_insert x x
      · exact hβOrd.isTransitive.mem_trans (ZFSet.mem_insert x x) hlt'
    -- Injection `insert β β ↪ β`: `β ↦ ∅`, `n ∈ ω ↦ insert n n`, `x ∈ β \ ω ↦ x`!
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    let f := ZFSet.sep (fun p => ∃ x ∈ insert β β, ∃ y ∈ β, p = ZFSet.pair x y ∧
        ((x = β ∧ y = ∅) ∨
         (x ∈ ZFSet.omega ∧ y = insert x x) ∨
         (x ∈ β ∧ x ∉ ZFSet.omega ∧ y = x))) (ZFSet.prod (insert β β) β)
    have hfM : f ∈ M := by
      have hP : Definable1 M (fun p => ∃ x ∈ insert β β, ∃ y ∈ β, p = ZFSet.pair x y ∧
          ((x = β ∧ y = ∅) ∨
           (x ∈ ZFSet.omega ∧ y = insert x x) ∨
           (x ∈ β ∧ x ∉ ZFSet.omega ∧ y = x))) :=
        ((Delta0Pred.bex_const hTrans (TransitiveModel.insert_mem hβM hβM)
          (Delta0Pred.bex_const hTrans hβM
            ((Delta0Pred.isPair hTrans hNe 1 0 2).and
              ((((Delta0Pred.eq hNe 2 0).spec hβM).and (Delta0Pred.isEmpty hTrans hNe 0)).or
                (((Delta0Pred.mem_const hW 1).and (Delta0Pred.isSucc hTrans hNe 1 0)).or
                  (((Delta0Pred.mem_const hβM 1).and (Delta0Pred.mem_const hW 1).not).and
                    (Delta0Pred.eq hNe 0 1))))))).toDefinable).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, and_assoc]
      exact TransitiveModel.sep_mem_of_definable hP
        (TransitiveModel.prod_mem (TransitiveModel.insert_mem hβM hβM) hβM)
    have hmem : ∀ x y, ZFSet.pair x y ∈ f ↔ x ∈ insert β β ∧ y ∈ β ∧
        ((x = β ∧ y = ∅) ∨
         (x ∈ ZFSet.omega ∧ y = insert x x) ∨
         (x ∈ β ∧ x ∉ ZFSet.omega ∧ y = x)) := by
      intro x y
      simp only [f, ZFSet.mem_sep, ZFSet.pair_mem_prod]
      constructor
      · rintro ⟨⟨hx, hy⟩, x', _, y', _, hp, h⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hx, hy, h⟩
      · rintro ⟨hx, hy, h⟩; exact ⟨⟨hx, hy⟩, x, hx, y, hy, rfl, h⟩
    have hβnw : β ∉ ZFSet.omega := fun h => ZFSet.mem_irrefl β (hWsub h)
    have h0β : (∅ : ZFSet.{u}) ∈ β := hWsub ZFSet.omega_zero
    have hinj : IsInjection (insert β β) β f := by
      refine ⟨⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ _ x₂ _ y _ h₁ h₂ => ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hx with rfl | hxβ
        · refine ⟨∅, (hmem _ _).mpr ⟨hx, h0β, Or.inl ⟨rfl, rfl⟩⟩, fun y hy => ?_⟩
          obtain ⟨_, _, ⟨_, rfl⟩ | ⟨hw, _⟩ | ⟨hself, _, _⟩⟩ := (hmem _ _).mp hy
          · rfl
          · exact (hβnw hw).elim
          · exact (ZFSet.mem_irrefl _ hself).elim
        · by_cases hxw : x ∈ ZFSet.omega
          · refine ⟨insert x x, (hmem _ _).mpr ⟨hx, hWsub (ZFSet.omega_succ hxw),
              Or.inr (Or.inl ⟨hxw, rfl⟩)⟩, fun y hy => ?_⟩
            obtain ⟨_, _, ⟨rfl, _⟩ | ⟨_, rfl⟩ | ⟨_, hnw, _⟩⟩ := (hmem _ _).mp hy
            · exact (ZFSet.mem_irrefl _ hxβ).elim
            · rfl
            · exact (hnw hxw).elim
          · refine ⟨x, (hmem _ _).mpr ⟨hx, hxβ, Or.inr (Or.inr ⟨hxβ, hxw, rfl⟩)⟩, fun y hy => ?_⟩
            obtain ⟨_, _, ⟨rfl, _⟩ | ⟨hw, _⟩ | ⟨_, _, rfl⟩⟩ := (hmem _ _).mp hy
            · exact (ZFSet.mem_irrefl _ hxβ).elim
            · exact (hxw hw).elim
            · rfl
      · obtain ⟨_, _, ⟨rfl, rfl⟩ | ⟨hw₁, rfl⟩ | ⟨hβ₁, hnw₁, rfl⟩⟩ := (hmem _ _).mp h₁ <;>
          obtain ⟨_, _, ⟨rfl, hy₂⟩ | ⟨hw₂, hy₂⟩ | ⟨hβ₂, hnw₂, hy₂⟩⟩ := (hmem _ _).mp h₂
        · rfl
        · exact (ZFSet.notMem_empty _ (hy₂ ▸ ZFSet.mem_insert x₂ x₂)).elim
        · exact (hnw₂ (hy₂ ▸ ZFSet.omega_zero)).elim
        · exact (ZFSet.notMem_empty _ (hy₂.symm ▸ ZFSet.mem_insert x₁ x₁)).elim
        · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hw₁
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hw₂
          have := zfNat_injective (show zfNat (m + 1) = zfNat (n + 1) from hy₂)
          exact congrArg zfNat (Nat.succ.inj this)
        · exact (hnw₂ (hy₂ ▸ ZFSet.omega_succ hw₁)).elim
        · exact (hnw₁ (hy₂.symm ▸ ZFSet.omega_zero)).elim
        · exact (hnw₁ (hy₂.symm ▸ ZFSet.omega_succ hw₂)).elim
        · exact hy₂
    exact hκ.2 β hβ (heq ▸ ⟨f, hfM, hinj⟩)
  · exfalso
    rcases ZFSet.mem_insert_iff.mp hgt with rfl | hκβ
    · exact ZFSet.mem_irrefl _ hβ
    · exact ZFSet.mem_irrefl _ (hκ.1.isTransitive.mem_trans hκβ hβ)

/-! ### Characterization of the cardinal successor -/

/-- Uniqueness characterization of `cardSuccIn M a`: the unique ordinal `κ` that does not inject
into `a` in `M`, while every `α ∈ κ` injects into `a` in `M`. -/
theorem eq_cardSuccIn_of_char {a κ : ZFSet.{u}} (ha : a ∈ M) (hκOrd : ZFSet.IsOrdinal κ)
    (hno : ¬ HasInjectionIn M κ a) (hmem : ∀ α ∈ κ, HasInjectionIn M α a) :
    κ = cardSuccIn M a := by
  rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd (isOrdinal_cardSuccIn ha) with hlt | heq | hgt
  · exact (hno (hasInjectionIn_of_mem_cardSuccIn ha hlt)).elim
  · exact heq
  · exact (not_hasInjectionIn_cardSuccIn ha (hmem _ hgt)).elim

end TopologyByExample.Forcing

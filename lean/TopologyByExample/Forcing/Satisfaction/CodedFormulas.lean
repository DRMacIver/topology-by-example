/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Algebra.Order.Ring.Nat
public import TopologyByExample.Forcing.Model.Naturals

/-!
# Formulas as sets

Formulas coded by hereditarily finite sets, the set of all codes, the depth of a formula and a
well-order of the codes.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- Encode a `ZFFormula` as a hereditarily finite `ZFSet.{u}` using tags `0..4`. -/
def codeFormula : ZFFormula → ZFSet.{u}
  | .mem i j => ZFSet.pair (zfNat 0) (ZFSet.pair (zfNat i) (zfNat j))
  | .eq i j => ZFSet.pair (zfNat 1) (ZFSet.pair (zfNat i) (zfNat j))
  | .not φ => ZFSet.pair (zfNat 2) (codeFormula φ)
  | .and φ ψ => ZFSet.pair (zfNat 3) (ZFSet.pair (codeFormula φ) (codeFormula ψ))
  | .ex φ => ZFSet.pair (zfNat 4) (codeFormula φ)

theorem zfNat_ne_of_ne {m n : ℕ} (h : m ≠ n) : zfNat.{u} m ≠ zfNat.{u} n :=
  fun heq => h (zfNat_injective heq)

theorem codeFormula_injective : Function.Injective (codeFormula.{u}) := by
  intro φ
  induction φ with
  | mem i j =>
    intro ψ h; cases ψ with
    | mem i' j' =>
      have h1 := (ZFSet.pair_inj.mp h).2
      have h2 := ZFSet.pair_inj.mp h1
      rw [zfNat_injective h2.1, zfNat_injective h2.2]
    | _ => exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h).1).elim
  | eq i j =>
    intro ψ h; cases ψ with
    | eq i' j' =>
      have h1 := (ZFSet.pair_inj.mp h).2
      have h2 := ZFSet.pair_inj.mp h1
      rw [zfNat_injective h2.1, zfNat_injective h2.2]
    | _ => exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h).1).elim
  | not φ ih =>
    intro ψ h; cases ψ with
    | not ψ => exact congrArg ZFFormula.not (ih (ZFSet.pair_inj.mp h).2)
    | _ => exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h).1).elim
  | and φ₁ φ₂ ih₁ ih₂ =>
    intro ψ h; cases ψ with
    | and ψ₁ ψ₂ =>
      have h2 := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h).2
      rw [ih₁ h2.1, ih₂ h2.2]
    | _ => exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h).1).elim
  | ex φ ih =>
    intro ψ h; cases ψ with
    | ex ψ => exact congrArg ZFFormula.ex (ih (ZFSet.pair_inj.mp h).2)
    | _ => exact (zfNat_ne_of_ne (by decide) (ZFSet.pair_inj.mp h).1).elim

/-- The set of all coded `ZFFormula`s inside `ZFSet.{u}`. -/
def codedFormulas : ZFSet.{u} :=
  ZFSet.range (codeFormula.{u})

theorem mem_codedFormulas {x : ZFSet.{u}} :
    x ∈ codedFormulas.{u} ↔ ∃ φ : ZFFormula, codeFormula.{u} φ = x :=
  ZFSet.mem_range

theorem codeFormula_mem_codedFormulas (φ : ZFFormula) :
    codeFormula.{u} φ ∈ codedFormulas.{u} :=
  mem_codedFormulas.mpr ⟨φ, rfl⟩

/-- Syntactic depth of a `ZFFormula`. -/
def formDepthNat : ZFFormula → ℕ
  | .mem _ _ => 0
  | .eq _ _ => 0
  | .not φ => formDepthNat φ + 1
  | .and φ ψ => max (formDepthNat φ) (formDepthNat ψ) + 1
  | .ex φ => formDepthNat φ + 1

/-- Function `codedFormulas → ω` assigning each coded formula its syntactic depth. -/
def formDepth : ZFSet.{u} :=
  ZFSet.range (fun φ : ZFFormula => ZFSet.pair (codeFormula.{u} φ) (zfNat.{u} (formDepthNat φ)))

theorem mem_formDepth {p : ZFSet.{u}} :
    p ∈ formDepth.{u} ↔ ∃ φ : ZFFormula,
      p = ZFSet.pair (codeFormula.{u} φ) (zfNat.{u} (formDepthNat φ)) := by
  simp only [formDepth, ZFSet.mem_range, eq_comm]

theorem pair_mem_formDepth {φ : ZFFormula} {d : ZFSet.{u}} :
    ZFSet.pair (codeFormula.{u} φ) d ∈ formDepth.{u} ↔ d = zfNat.{u} (formDepthNat φ) := by
  rw [mem_formDepth]
  constructor
  · rintro ⟨ψ, hp⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
    rw [← codeFormula_injective h1] at h2
    exact h2
  · rintro rfl; exact ⟨φ, rfl⟩

/-- Canonical tag number `0..4` of a `ZFFormula`. -/
def formTag : ZFFormula → ℕ
  | .mem _ _ => 0
  | .eq _ _ => 1
  | .not _ => 2
  | .and _ _ => 3
  | .ex _ => 4

/-- Structural tie-breaker order on `ZFFormula` (used only between formulas of equal depth). -/
def formSubLt : ZFFormula → ZFFormula → Prop
  | .mem i₁ j₁, .mem i₂ j₂ => i₁ < i₂ ∨ (i₁ = i₂ ∧ j₁ < j₂)
  | .eq i₁ j₁, .eq i₂ j₂ => i₁ < i₂ ∨ (i₁ = i₂ ∧ j₁ < j₂)
  | .not φ₁, .not φ₂ => formDepthNat φ₁ < formDepthNat φ₂ ∨
      (formDepthNat φ₁ = formDepthNat φ₂ ∧ formSubLt φ₁ φ₂)
  | .and φ₁ ψ₁, .and φ₂ ψ₂ =>
      (formDepthNat φ₁ < formDepthNat φ₂ ∨
        (formDepthNat φ₁ = formDepthNat φ₂ ∧ formSubLt φ₁ φ₂)) ∨
      (φ₁ = φ₂ ∧ (formDepthNat ψ₁ < formDepthNat ψ₂ ∨
        (formDepthNat ψ₁ = formDepthNat ψ₂ ∧ formSubLt ψ₁ ψ₂)))
  | .ex φ₁, .ex φ₂ => formDepthNat φ₁ < formDepthNat φ₂ ∨
      (formDepthNat φ₁ = formDepthNat φ₂ ∧ formSubLt φ₁ φ₂)
  | φ, ψ => formTag φ < formTag ψ

/-- Canonical strict total well-ordering on `ZFFormula`: compare syntactic depth first, then
`formSubLt`. -/
def formLt (φ ψ : ZFFormula) : Prop :=
  formDepthNat φ < formDepthNat ψ ∨ (formDepthNat φ = formDepthNat ψ ∧ formSubLt φ ψ)

theorem formLt_irrefl (φ : ZFFormula) : ¬ formLt φ φ := by
  induction φ with
  | mem i j => simp only [formLt, lt_self_iff_false, formSubLt, and_false, or_self,
      not_false_eq_true]
  | eq i j => simp only [formLt, lt_self_iff_false, formSubLt, and_false, or_self,
      not_false_eq_true]
  | not φ ih =>
    rintro (h | ⟨_, h⟩)
    · exact Nat.lt_irrefl _ h
    · exact ih h
  | and φ ψ ih₁ ih₂ =>
    rintro (h | ⟨_, h⟩)
    · exact Nat.lt_irrefl _ h
    · rcases h with h1 | ⟨_, h2⟩
      · exact ih₁ h1
      · exact ih₂ h2
  | ex φ ih =>
    rintro (h | ⟨_, h⟩)
    · exact Nat.lt_irrefl _ h
    · exact ih h

theorem formLt_trans {φ ψ χ : ZFFormula} (h1 : formLt φ ψ) (h2 : formLt ψ χ) :
    formLt φ χ := by
  have hAux : ∀ n, ∀ φ ψ χ, formDepthNat φ ≤ n → formLt φ ψ → formLt ψ χ → formLt φ χ := by
    intro n; induction n with
    | zero =>
      intro φ ψ χ hφ h1 h2
      rcases h1 with hd1 | ⟨heq1, hs1⟩ <;> rcases h2 with hd2 | ⟨heq2, hs2⟩
      · exact Or.inl (lt_trans hd1 hd2)
      · exact Or.inl (heq2 ▸ hd1)
      · exact Or.inl (heq1.symm ▸ hd2)
      · right; refine ⟨heq1.trans heq2, ?_⟩
        cases φ <;> cases ψ <;> cases χ <;>
          simp only [formDepthNat, Nat.le_zero, Nat.add_eq_zero_iff, one_ne_zero,
            and_false] at hφ heq1 heq2
        all_goals simp only [formSubLt, formTag] at hs1 hs2 ⊢; omega
    | succ n ih =>
      intro φ ψ χ hφ h1 h2
      rcases h1 with hd1 | ⟨heq1, hs1⟩ <;> rcases h2 with hd2 | ⟨heq2, hs2⟩
      · exact Or.inl (lt_trans hd1 hd2)
      · exact Or.inl (heq2 ▸ hd1)
      · exact Or.inl (heq1.symm ▸ hd2)
      · right; refine ⟨heq1.trans heq2, ?_⟩
        cases φ <;> cases ψ <;> cases χ
        all_goals
          try (simp only [formSubLt, formTag] at hs1 hs2 ⊢; omega)
        · exact ih _ _ _ (by simp only [formDepthNat, add_le_add_iff_right] at hφ; omega) hs1 hs2
        · rcases hs1 with h1' | ⟨rfl, h1'⟩ <;> rcases hs2 with h2' | ⟨rfl, h2'⟩
          · exact Or.inl (ih _ _ _ (by simp [formDepthNat] at hφ; omega) h1' h2')
          · exact Or.inl h1'
          · exact Or.inl h2'
          · exact Or.inr ⟨rfl, ih _ _ _ (by simp [formDepthNat] at hφ; omega) h1' h2'⟩
        · exact ih _ _ _ (by simp only [formDepthNat, add_le_add_iff_right] at hφ; omega) hs1 hs2
  exact hAux (formDepthNat φ) φ ψ χ le_rfl h1 h2

theorem formLt_trichotomous (φ ψ : ZFFormula) :
    formLt φ ψ ∨ φ = ψ ∨ formLt ψ φ := by
  have hAux : ∀ d, ∀ φ ψ, formDepthNat φ = d → formLt φ ψ ∨ φ = ψ ∨ formLt ψ φ := by
    intro d
    refine Nat.strong_induction_on d fun d ih φ ψ hφd => ?_
    by_cases hd : formDepthNat φ = formDepthNat ψ
    · have hTag : ∀ a b : ZFFormula, formDepthNat a = formDepthNat b →
          formTag a < formTag b → formLt a b := fun a b hab ht => by
        right; refine ⟨hab, ?_⟩
        cases a <;> cases b <;> simp [formTag, formSubLt] at ht ⊢
      by_cases ht : formTag φ = formTag ψ
      · cases φ with
        | mem i₁ j₁ =>
          cases ψ with
          | mem i₂ j₂ =>
            rcases lt_trichotomy i₁ i₂ with hi | rfl | hi
            · exact Or.inl (Or.inr ⟨hd, Or.inl hi⟩)
            · rcases lt_trichotomy j₁ j₂ with hj | rfl | hj
              · exact Or.inl (Or.inr ⟨hd, Or.inr ⟨rfl, hj⟩⟩)
              · exact Or.inr (Or.inl rfl)
              · exact Or.inr (Or.inr (Or.inr ⟨hd.symm, Or.inr ⟨rfl, hj⟩⟩))
            · exact Or.inr (Or.inr (Or.inr ⟨hd.symm, Or.inl hi⟩))
          | _ => simp [formTag] at ht
        | eq i₁ j₁ =>
          cases ψ with
          | eq i₂ j₂ =>
            rcases lt_trichotomy i₁ i₂ with hi | rfl | hi
            · exact Or.inl (Or.inr ⟨hd, Or.inl hi⟩)
            · rcases lt_trichotomy j₁ j₂ with hj | rfl | hj
              · exact Or.inl (Or.inr ⟨hd, Or.inr ⟨rfl, hj⟩⟩)
              · exact Or.inr (Or.inl rfl)
              · exact Or.inr (Or.inr (Or.inr ⟨hd.symm, Or.inr ⟨rfl, hj⟩⟩))
            · exact Or.inr (Or.inr (Or.inr ⟨hd.symm, Or.inl hi⟩))
          | _ => simp [formTag] at ht
        | not φ₁ =>
          cases ψ with
          | not ψ₁ =>
            rcases ih _ (by simp only [formDepthNat] at hφd; omega) φ₁ ψ₁ rfl with h | rfl | h
            · exact Or.inl (Or.inr ⟨hd, h⟩)
            · exact Or.inr (Or.inl rfl)
            · exact Or.inr (Or.inr (Or.inr ⟨hd.symm, h⟩))
          | _ => simp [formTag] at ht
        | and φ₁ φ₂ =>
          cases ψ with
          | and ψ₁ ψ₂ =>
            rcases ih _ (by simp only [formDepthNat] at hφd; omega) φ₁ ψ₁ rfl with h | rfl | h
            · exact Or.inl (Or.inr ⟨hd, Or.inl h⟩)
            · rcases ih _ (by simp only [formDepthNat] at hφd; omega) φ₂ ψ₂ rfl with h' | rfl | h'
              · exact Or.inl (Or.inr ⟨hd, Or.inr ⟨rfl, h'⟩⟩)
              · exact Or.inr (Or.inl rfl)
              · exact Or.inr (Or.inr (Or.inr ⟨hd.symm, Or.inr ⟨rfl, h'⟩⟩))
            · exact Or.inr (Or.inr (Or.inr ⟨hd.symm, Or.inl h⟩))
          | _ => simp [formTag] at ht
        | ex φ₁ =>
          cases ψ with
          | ex ψ₁ =>
            rcases ih _ (by simp only [formDepthNat] at hφd; omega) φ₁ ψ₁ rfl with h | rfl | h
            · exact Or.inl (Or.inr ⟨hd, h⟩)
            · exact Or.inr (Or.inl rfl)
            · exact Or.inr (Or.inr (Or.inr ⟨hd.symm, h⟩))
          | _ => simp [formTag] at ht
      · rcases lt_or_gt_of_ne ht with h | h
        · exact Or.inl (hTag φ ψ hd h)
        · exact Or.inr (Or.inr (hTag ψ φ hd.symm h))
    · rcases lt_or_gt_of_ne hd with h | h
      · exact Or.inl (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
  exact hAux (formDepthNat φ) φ ψ rfl

theorem wellFounded_formLt : WellFounded formLt := by
  have hAcc : ∀ d, ∀ φ, formDepthNat φ = d → Acc formLt φ := by
    intro d
    refine Nat.strong_induction_on d fun d ih => ?_
    -- Within a fixed depth `d`, induct on `formTag` (and on `ℕ × ℕ` for tags 0, 1).
    have hSub : ∀ t, ∀ φ, formDepthNat φ = d → formTag φ = t → Acc formLt φ := by
      intro t
      refine Nat.strong_induction_on t fun t iht => ?_
      intro φ hφd hφt
      cases φ with
      | mem i j =>
        have hIJ : ∀ p : ℕ × ℕ, Acc (Prod.Lex (· < ·) (· < ·)) p :=
          (WellFounded.prod_lex wellFounded_lt wellFounded_lt).apply
        have hMem : ∀ p : ℕ × ℕ, Acc formLt (.mem p.1 p.2) := fun p =>
          (hIJ p).rec fun ⟨i', j'⟩ _ ihp =>
            Acc.intro _ fun ψ hψ => by
              rcases hψ with hd | ⟨_, hs⟩
              · simp only [formDepthNat, not_lt_zero] at hd
              · cases ψ with
                | mem i'' j'' =>
                  exact ihp (i'', j'') (by
                    rcases hs with h1 | ⟨rfl, h2⟩
                    · exact Prod.Lex.left _ _ h1
                    · exact Prod.Lex.right _ h2)
                | _ => simp [formSubLt, formTag] at hs
        exact hMem (i, j)
      | eq i j =>
        have hIJ : ∀ p : ℕ × ℕ, Acc (Prod.Lex (· < ·) (· < ·)) p :=
          (WellFounded.prod_lex wellFounded_lt wellFounded_lt).apply
        have hEq : ∀ p : ℕ × ℕ, Acc formLt (.eq p.1 p.2) := fun p =>
          (hIJ p).rec fun ⟨i', j'⟩ _ ihp =>
            Acc.intro _ fun ψ hψ => by
              rcases hψ with hd | ⟨heq, hs⟩
              · simp only [formDepthNat, not_lt_zero] at hd
              · cases ψ with
                | mem i'' j'' =>
                  exact iht 0 (by simp only [formTag] at hφt; omega) (.mem i'' j'')
                    (by simpa only [formDepthNat] using hφd) rfl
                | eq i'' j'' =>
                  exact ihp (i'', j'') (by
                    rcases hs with h1 | ⟨rfl, h2⟩
                    · exact Prod.Lex.left _ _ h1
                    · exact Prod.Lex.right _ h2)
                | _ => simp [formSubLt, formTag] at hs
        exact hEq (i, j)
      | not φ₁ =>
        have h1 : Acc formLt φ₁ := ih _ (by simp only [formDepthNat] at hφd; omega) _ rfl
        have hNot : ∀ x, Acc formLt x → formDepthNat x + 1 = d → Acc formLt (.not x) := by
          intro x hx; induction hx with
          | intro x _ ihx =>
            intro hxd
            refine Acc.intro _ fun ψ hψ => ?_
            rcases hψ with hd | ⟨heq, hs⟩
            · exact ih _ (by simp only [formDepthNat, Order.lt_add_one_iff] at hd hxd; omega) _ rfl
            · by_cases htag : formTag ψ = 2
              · cases ψ with
                | not ψ₁ =>
                  exact ihx ψ₁ hs (by simp [formDepthNat] at heq hxd; omega)
                | _ => simp [formTag] at htag
              · have hlt : formTag ψ < 2 := by
                  cases ψ <;> simp [formSubLt, formTag] at htag hs ⊢
                exact iht (formTag ψ) (by simp only [formTag] at hφt; omega) ψ
                  (heq.trans hxd) rfl
        exact hNot φ₁ h1 hφd
      | and φ₁ φ₂ =>
        have h1 : Acc formLt φ₁ := ih _ (by simp only [formDepthNat] at hφd; omega) _ rfl
        have h2 : Acc formLt φ₂ := ih _ (by simp only [formDepthNat] at hφd; omega) _ rfl
        have hAnd : ∀ x, Acc formLt x → ∀ y, Acc formLt y →
            max (formDepthNat x) (formDepthNat y) + 1 = d → Acc formLt (.and x y) := by
          intro x hx; induction hx with
          | intro x _ ihx =>
            intro y hy; induction hy with
            | intro y _ ihy =>
              intro hxyd
              refine Acc.intro _ fun ψ hψ => ?_
              rcases hψ with hd | ⟨heq, hs⟩
              · exact ih _ (by simp [formDepthNat] at hd hxyd; omega) _ rfl
              · by_cases htag : formTag ψ = 3
                · cases ψ with
                  | and ψ₁ ψ₂ =>
                    rcases hs with hL | ⟨rfl, hR⟩
                    · have hψ₂ : Acc formLt ψ₂ :=
                        ih _ (by simp [formDepthNat] at heq hxyd; omega) _ rfl
                      exact ihx ψ₁ hL ψ₂ hψ₂ (by simp [formDepthNat] at heq hxyd; omega)
                    · exact ihy ψ₂ hR (by simp [formDepthNat] at heq hxyd; omega)
                  | _ => simp [formTag] at htag
                · have hlt : formTag ψ < 3 := by
                    cases ψ <;> simp [formSubLt, formTag] at htag hs ⊢
                  exact iht (formTag ψ) (by simp only [formTag] at hφt; omega) ψ
                    (heq.trans hxyd) rfl
        exact hAnd φ₁ h1 φ₂ h2 hφd
      | ex φ₁ =>
        have h1 : Acc formLt φ₁ := ih _ (by simp only [formDepthNat] at hφd; omega) _ rfl
        have hEx : ∀ x, Acc formLt x → formDepthNat x + 1 = d → Acc formLt (.ex x) := by
          intro x hx; induction hx with
          | intro x _ ihx =>
            intro hxd
            refine Acc.intro _ fun ψ hψ => ?_
            rcases hψ with hd | ⟨heq, hs⟩
            · exact ih _ (by simp only [formDepthNat, Order.lt_add_one_iff] at hd hxd; omega) _ rfl
            · by_cases htag : formTag ψ = 4
              · cases ψ with
                | ex ψ₁ =>
                  exact ihx ψ₁ hs (by simp [formDepthNat] at heq hxd; omega)
                | _ => simp [formTag] at htag
              · have hlt : formTag ψ < 4 := by
                  cases ψ <;> simp [formSubLt, formTag] at htag hs ⊢
                exact iht (formTag ψ) (by simp only [formTag] at hφt; omega) ψ
                  (heq.trans hxd) rfl
        exact hEx φ₁ h1 hφd
    intro φ hφ; exact hSub (formTag φ) φ hφ rfl
  exact ⟨fun φ => hAcc (formDepthNat φ) φ rfl⟩

/-- The canonical strict well-ordering `formOrder ⊆ codedFormulas × codedFormulas`. -/
def formOrder : ZFSet.{u} :=
  ZFSet.pairSep (fun x y => ∃ φ ψ : ZFFormula,
    x = codeFormula.{u} φ ∧ y = codeFormula.{u} ψ ∧ formLt φ ψ)
    codedFormulas.{u} codedFormulas.{u}

theorem pair_mem_formOrder {φ ψ : ZFFormula} :
    ZFSet.pair (codeFormula.{u} φ) (codeFormula.{u} ψ) ∈ formOrder.{u} ↔ formLt φ ψ := by
  rw [formOrder, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨x, _, y, _, hpair, φ', ψ', h1, h2, hlt⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    rw [codeFormula_injective h1, codeFormula_injective h2]; exact hlt
  · intro hlt
    exact ⟨_, codeFormula_mem_codedFormulas φ, _, codeFormula_mem_codedFormulas ψ, rfl,
      φ, ψ, rfl, rfl, hlt⟩

end TopologyByExample.Forcing

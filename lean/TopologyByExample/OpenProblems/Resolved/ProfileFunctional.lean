/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.PLots
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.Resolved.GenericCube
import Mathlib.Tactic

/-!
# Bit functionals on a matrix of pairs

Under GCH there are at most ℵ₂ lists of length ω₁ of additive bit
functionals on pairs of bits that depend only on countably many rows
below ω₂. Each functional includes its chosen countable support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal TopologyByExample.PLotsSpace

namespace TopologyByExample.OpenProblems.Resolved.ProfileFunctional

local notation "Ω" => OmegaOne
local notation "Γ" => OmegaTwo

/-- One entry in a column. -/
abbrev Bits := ZMod 2 × ZMod 2

/-- A column of pairs indexed by ordinals below ω₂. -/
abbrev Col := Γ → Bits

/-- An additive bit functional with a fixed countable support. -/
structure Test where
  /-- The bit observation. -/
  f : Col →+ ZMod 2
  /-- Its chosen support. -/
  seq : ℕ → Γ
  /-- The value is determined by the support. -/
  agree : ∀ u v, EqOn u v (range seq) → f u = f v

theorem mk_omega : #Ω = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

theorem mk_gamma : #Γ = Order.succ ℵ₁ := by
  change #ordTwo.ToType = _
  rw [Cardinal.mk_toType, ordTwo, card_ord]

/-- Chosen support of the observation. -/
def Test.S (t : Test) := range t.seq

theorem Test.small (t : Test) : t.S.Countable := countable_range _

theorem mk_initial (a : Γ) : #(Iio a) ≤ ℵ₁ := by
  have h := Ordinal.typein_lt_type (α := ordTwo.ToType) (· < ·) a
  rw [Ordinal.type_toType] at h
  have hl := Cardinal.lt_ord.mp h
  exact (Ordinal.card_typein (α := ordTwo.ToType) (r := (· < ·)) a).ge.trans
    (Order.le_of_lt_succ hl)

theorem bound {α : Type} (h : #α ≤ ℵ₁) (f : α → Γ) :
    ∃ b, ∀ i, f i < b := by
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (h.trans_eq mk_omega.symm)
  let g := Function.extend e f (fun _ ↦ ⊥)
  obtain ⟨b, hb⟩ := OmegaTwo.exists_gt_of_omegaOne g
  exact ⟨b, fun i ↦ by simpa only [g, e.injective.extend_apply] using hb (e i)⟩

theorem prod_le {α β : Type} (ha : #α ≤ ℵ₁) (hb : #β ≤ ℵ₁) :
    #(α × β) ≤ ℵ₁ := by
  simp only [mk_prod, lift_id]
  exact (mul_le_mul' ha hb).trans_eq (Cardinal.mul_eq_self (aleph0_le_aleph 1))

theorem finset_le {α : Type} (ha : #α ≤ ℵ₁) : #(Finset α) ≤ ℵ₁ := by
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (ha.trans_eq mk_omega.symm)
  apply (mk_le_of_injective (Finset.map_injective e)).trans
  rw [mk_finset_of_infinite, mk_omega]

theorem union_le {α β : Type} (ha : #α ≤ ℵ₁) {A : α → Set β}
    (h : ∀ i, #(A i) ≤ ℵ₁) : #(⋃ i, A i) ≤ ℵ₁ :=
  (mk_iUnion_le A).trans ((mul_le_mul' ha (ciSup_le' h)).trans_eq
    (Cardinal.mul_eq_self (aleph0_le_aleph 1)))

theorem ch_of_gch (h : Cardinals.GCH.{0}) : (𝔠 : Cardinal.{0}) = ℵ₁ := by
  rw [← two_power_aleph0, h _ le_rfl]
  simp

theorem countable_domain (h : Cardinals.GCH.{0}) {α β : Type}
    [Countable α] [Countable β] : #(α → β) ≤ ℵ₁ := by
  simp only [mk_arrow, lift_id]
  exact (power_le_power_right mk_le_aleph0).trans
    ((power_le_power_left aleph0_ne_zero mk_le_aleph0).trans_eq
      (aleph0_power_aleph0.trans (ch_of_gch h)))

private def code (t : Test) : (ℕ → Γ) × ((ℕ → Bits) → ZMod 2) :=
  (t.seq, fun v ↦ t.f (v ∘ Function.invFun t.seq))

private theorem decode (t : Test) (u : Col) : (code t).2 (u ∘ t.seq) = t.f u := by
  apply t.agree
  rintro i hi
  simp only [Function.comp_apply, Function.invFun_eq hi]

private theorem code_injective : Function.Injective code := by
  rintro ⟨f, p, hf⟩ ⟨g, q, hg⟩ he
  have h : p = q := congrArg Prod.fst he
  subst q
  have hfg : f = g := by
    ext u
    exact (decode ⟨f, p, hf⟩ u).symm.trans (by rw [he]; exact decode ⟨g, p, hg⟩ u)
  subst g
  rfl

theorem gamma_arrow (h : Cardinals.GCH.{0}) {α β : Type}
    (ha : #α ≤ ℵ₁) (hb : #β ≤ #Γ) : #(α → β) ≤ #Γ := by
  simp only [mk_arrow, lift_id]
  rw [mk_gamma, ← h _ (aleph0_le_aleph 1)] at hb ⊢
  refine (power_le_power_right hb).trans ?_
  rw [← Cardinal.power_mul]
  exact power_le_power_left two_ne_zero
    ((mul_le_mul' le_rfl ha).trans_eq (Cardinal.mul_eq_self (aleph0_le_aleph 1)))

theorem tests_le (h : Cardinals.GCH.{0}) : #Test ≤ #Γ := by
  have hb : ℵ₁ ≤ #Γ := by rw [mk_gamma]; exact Order.le_succ _
  have hc := (aleph0_le_aleph 1).trans hb
  have ht : #((ℕ → Bits) → ZMod 2) ≤ #Γ :=
    gamma_arrow h (countable_domain h) (mk_le_aleph0.trans hc)
  refine (mk_le_of_injective code_injective).trans ?_
  simp only [mk_prod, lift_id]
  exact (mul_le_mul' (gamma_arrow h (mk_le_aleph0.trans (aleph0_le_aleph 1)) le_rfl)
    ht).trans_eq (Cardinal.mul_eq_self hc)

/-- List all sequences, including the chosen countable supports. -/
theorem enumeration (h : Cardinals.GCH.{0}) :
    ∃ L : Γ → Ω → Test, Function.Surjective L := by
  have : Nonempty Test := ⟨⟨0, fun _ ↦ ⊥, fun _ _ _ ↦ rfl⟩⟩
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp
    (gamma_arrow h mk_omega.le (tests_le h))
  exact ⟨_, (Function.leftInverse_invFun e.injective).surjective⟩

end TopologyByExample.OpenProblems.Resolved.ProfileFunctional

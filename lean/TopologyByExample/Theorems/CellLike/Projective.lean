/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.SheetCohomology

/-!
# Cohomology of the simplicial mod two classifying space

The universal double cover has contractible total space. Multiplication
by its characteristic class is injective and spans the next degree, so
the powers form a basis starting from the unit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {X : SSet.{0}} {I : Type*}

theorem Family.basis_one_per_degree {U : Family X I} (h : Bijective U.deg)
    (hs : ∀ i, ∀ x : H X, Pure (U.deg i) x.val → x = 0 ∨ x = U.val i)
    (hi : ∀ i, U.val i ≠ 0) : U.Basis := by
  constructor
  · intro n x hx
    obtain ⟨i, rfl⟩ := h.2 n
    rcases hs i x hx with rfl | rfl
    · exact ⟨∅, by simp [Family.At], U.total_empty⟩
    · exact ⟨{i}, by simp [Family.At], U.total_singleton _⟩
  · intro n s ha he
    rcases s.eq_empty_or_nonempty with hz | ⟨i, hi'⟩
    · exact hz
    have hs : s = {i} := by
      ext j
      rw [mem_singleton]
      exact ⟨fun hj ↦ h.1 ((ha j hj).trans (ha i hi').symm), fun e ↦ e ▸ hi'⟩
    rw [hs, Family.total_singleton] at he
    exact False.elim (hi _ he)

/-- The simplicial space of a single normalized cocycle. -/
abbrev Space (n : ℕ) := EM (fun _ : Unit ↦ n)

namespace Space

open Classifier

/-- The fundamental cocycle. -/
abbrev generator (n : ℕ) : Co (Space n) := cocycle (fun _ : Unit ↦ n) ()

/-- The cohomology class of the fundamental cocycle. -/
def fundamental (n : ℕ) : H (Space n) := cl (generator n)

theorem normal_generator (n : ℕ) : Normal n (generator n) := normal (fun _ : Unit ↦ n) True ()

theorem closed_generator (n : ℕ) : d (generator n) = 0 := cycle (fun _ : Unit ↦ n) ()

theorem pure_fundamental (n : ℕ) : Pure n (fundamental n).val :=
  (normal_generator n).pure.on_cl

theorem scalar_zero (n : ℕ) : ScalarZero (Space (n + 1)) :=
  scalar (fun _ ↦ Nat.succ_pos n) True

/-- Universal projection of the two-sheeted cover. -/
abbrev double : Paths (fun _ : Unit ↦ 0) ⟶ Space 1 := differential (fun _ : Unit ↦ 0)

/-- The degree-zero sheet cochain. -/
abbrev sheet : Co (Paths (fun _ : Unit ↦ 0)) := coord (fun _ : Unit ↦ 0) ()

theorem double_sheets : TwoSheets double sheet :=
  (Principal.path (fun _ : Unit ↦ 0)).two_sheets

theorem d_sheet : d sheet = pull double (generator 1) :=
  (pull_differential (fun _ : Unit ↦ 0) ()).symm

theorem projective_surj {n : ℕ} (x : H (Space 1)) (hx : Pure (n + 1) x.val) :
    ∃ y : H (Space 1), Pure n y.val ∧ y * fundamental 1 = x := by
  unfold fundamental
  exact double_sheets.onto d_sheet (closed_generator _) (paths_acyclic _) x hx

theorem projective_inj (x : H (Space 1)) (h : x * fundamental 1 = 0) : x = 0 := by
  unfold fundamental at h
  exact double_sheets.injective d_sheet (closed_generator _) (surjective_act double) x h

theorem projective_scalar (n : ℕ) (x : H (Space 1)) (hx : Pure n x.val) :
    x = 0 ∨ x = fundamental 1 ^ n := by
  induction n generalizing x with
  | zero => rw [pow_zero]; exact (scalar_zero 0).scalar hx
  | succ n ih =>
    obtain ⟨y, hy, rfl⟩ := projective_surj x hx
    rcases ih y hy with rfl | rfl
    · exact .inl (zero_mul _)
    · exact .inr (pow_succ _ _).symm

theorem power_nonzero (n : ℕ) : fundamental 1 ^ n ≠ 0 := by
  induction n with
  | zero => rw [pow_zero]; exact (scalar_zero 0).nonzero
  | succ n ih =>
    rw [pow_succ]
    exact fun e ↦ ih (projective_inj _ e)

/-- Fundamental class as a one-element family. -/
abbrev single (n : ℕ) : Family (Space n) Unit :=
  Classifier.fundamental (fun _ : Unit ↦ n)

theorem degree_card (s : Multiset Unit) : (single 1).powers.deg s = s.card := by
  induction s using Multiset.induction_on with
  | empty => exact Family.powers_deg_zero _
  | cons i s ih =>
    rw [Family.powers_deg_cons, ih, Multiset.card_cons]
    exact add_comm _ _

theorem value_card (s : Multiset Unit) :
    (single 1).powers.val s = fundamental 1 ^ s.card := by
  induction s using Multiset.induction_on with
  | empty => rw [Family.powers_val_zero, Multiset.card_zero, pow_zero]
  | cons i s ih =>
    rw [Family.powers_val_cons, ih, Multiset.card_cons, pow_succ']
    cases i
    simp only [single, Classifier.fundamental, fundamental, generator]

theorem projective_basis : (single 1).powers.Basis := by
  apply Family.basis_one_per_degree
  · constructor
    · intro s t e
      rw [degree_card, degree_card] at e
      have hr (m : Multiset Unit) : m = Multiset.replicate m.card () :=
        Multiset.eq_replicate_card.mpr fun _ _ ↦ rfl
      exact (hr s).trans (by rw [e, ← hr t])
    · intro n
      exact ⟨Multiset.replicate n (), by rw [degree_card, Multiset.card_replicate]⟩
  · intro s x
    rw [degree_card, value_card]
    exact projective_scalar _ _
  · intro s
    rw [value_card]
    exact power_nonzero _

end Space

end TopologyByExample.CellLike

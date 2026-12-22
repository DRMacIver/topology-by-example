/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Numbers
public import TopologyByExample.Forcing.MeasuredQSet.System
import TopologyByExample.Forcing.CreatureQSet.Generic

/-!
# The two systems of creatures

The creatures without a measure and the measured creatures are systems of big sets of labels, for
the same numbers of points and of colours.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.MeasuredQSet

open CreatureQSet

variable {r : ℕ → ℕ → ℕ → Prop}

/-- The creatures without a measure form a system. -/
def plainSystem (h : ∀ j, RichOff (Num.P j) (r j) (Num.m j + 1) ∅ {d | d < Num.N j}) :
    System Num.P Num.N Num.C r where
  Big j n O := (∀ d ∈ O, d < Num.N j) ∧
    CreatureQSet.Big (Num.P j) (r j) (Num.C j) (Num.m j) n O
  lt h := h.1
  nonempty h := h.2.nonempty
  mono {j n n' O} h hn := ⟨h.1, h.2.mono (by have := Num.add_two_le_C j; omega) hn⟩
  fix j := 2 * Num.m j
  card_fixed h := h.2.card_fixed
  bounded j := ⟨Num.m j, fun n O h ↦ by
    have h1 := h.2.card
    have h2 : n < Num.C j ^ n := Nat.lt_pow_self (by have := Num.add_two_le_C j; omega)
    omega⟩
  all {j n} hn := by
    have hC : 0 < Num.C j := by have := Num.add_two_le_C j; omega
    have hm : Num.C j ^ n ≤ Num.m j := Nat.pow_le_pow_right hC hn
    exact ⟨fun _ h ↦ h, RichOff.big (E := ∅) ((h j).mono (by omega) (le_refl _) (le_refl _)) hC
      (by simpa using hm) (by simp)⟩
  colour h K hK := by
    obtain ⟨i, hi, O', hO', h'⟩ := h.2.colour K hK
    exact ⟨i, hi, O', hO', fun d hd ↦ h.1 d (hO' hd).1, h'⟩
  prescribe {j n O} h s hs hsj σ hσ := by
    have hC := Num.add_two_le_C j
    refine ⟨_, subset_rfl, fun d hd ↦ h.1 d hd.1, ((h.2.prescribe (by omega) hs ?_ σ hσ).mono
      (by omega) (Nat.le_succ n))⟩
    calc s.card ≤ Num.C j ^ 1 := by rw [pow_one]; omega
      _ ≤ _ := Nat.pow_le_pow_right (by omega) (by omega)
  remove {j n O} h a := by
    have hC := Num.add_two_le_C j
    obtain ⟨O', hO', h', ha⟩ := h.2.remove (A := {a}) (by omega) (Num.two_mul_m_lt_P j)
      Set.subsingleton_singleton
    exact ⟨O', hO', fun hd ↦ ha a hd rfl, fun d hd ↦ h.1 d (hO' hd), h'⟩

/-- **The measured creatures form a system.** -/
def measuredSystem (h : ∀ j, Uniform (Num.P j) (labels j) (patt j) j (r j)) :
    System Num.P labels Num.C r where
  Big j n O := ∃ F : Finset ℕ, (F : Set ℕ) = O ∧
    Creature (Num.P j) (labels j) (r j) j (Num.C j) n F
  lt := by
    rintro j n _ ⟨F, rfl, h⟩ d hd
    exact Finset.mem_range.mp (h.sub hd)
  nonempty := by
    rintro j n _ ⟨F, rfl, h⟩
    exact h.ne
  mono := by
    rintro j n n' _ ⟨F, rfl, h⟩ hn
    exact ⟨F, rfl, h.mono (by have := Num.add_two_le_C j; omega) hn⟩
  fix := patt
  card_fixed := by
    rintro j n _ ⟨F, rfl, h⟩
    exact h.card.trans ((Nat.mul_le_mul_right _ (Nat.sub_le _ _)).trans (mul_C_le_patt j))
  bounded j := ⟨j, fun n O ⟨F, _, h⟩ ↦ h.le⟩
  all {j n} hn := ⟨Finset.range (labels j), by ext; simp,
    (h j).creature (labels_pos j) (by unfold patt; omega)
      (by have := Num.add_two_le_C j; omega) hn⟩
  colour := by
    rintro j n _ ⟨F, rfl, h'⟩ K hK
    obtain ⟨i, hi, F', hF', hi', h''⟩ := h'.colour (h j) (fit_C (by have := h'.le; omega))
      (mul_C_le_patt j) K hK
    exact ⟨i, hi, F', fun d hd ↦ ⟨hF' hd, hi' d hd⟩, F', rfl, h''⟩
  prescribe := by
    rintro j n _ ⟨F, rfl, h'⟩ s hs hsj σ hσ
    have hC := Num.add_two_le_C j
    obtain ⟨F', hF', h''⟩ := h'.thin (h j) (fit_C (by have := h'.le; omega)) (mul_C_le_patt j) hs
      hsj hσ subset_rfl (Nat.le_mul_of_pos_left _ (by omega))
    exact ⟨F', fun d hd ↦ mem_sel.mp (hF' hd), F', rfl, h''.mono (by omega) (Nat.le_succ n)⟩
  remove := by
    rintro j n _ ⟨F, rfl, h'⟩ a
    obtain ⟨F', hF', ha, h''⟩ := h'.remove (h j) (fit_C (by have := h'.le; omega))
      (mul_C_le_patt j) (mul_C_lt_P j) a
    exact ⟨F', hF', ha, F', rfl, h''⟩

/-- Systems of measured creatures exist. -/
theorem exists_measured : ∃ r : ℕ → ℕ → ℕ → Prop,
    ∀ j, Uniform (Num.P j) (labels j) (patt j) j (r j) :=
  ⟨_, fun j ↦ (exists_uniform_labels j).choose_spec⟩

end TopologyByExample.Forcing.MeasuredQSet

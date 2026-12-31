/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ShearGroup.Generator
import Mathlib.Tactic.Ring

/-!
# Commutators and escape from each compact probe

Every word commutes with all the shears on sufficiently high coordinates.
If a homomorphism detects a given shear, commutators show that the whole row
of nontrivial shears eventually escapes the image of any single probe.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.ShearGroup

open TopologicalSpace

variable {i j k l : ℕ}

private theorem disjoint_commute (h : i ≠ j) (g : k ≠ l)
    (a : ℝ) (b : ℝ) (hik : i ≠ k) (hil : i ≠ l) (hjk : j ≠ k) :
    Commute (letter h a) (letter g b) := by
  apply rep_injective
  ext x t
  by_cases ht : t = i
  · subst t
    simp [rep_letter, shear_apply, hik, hjk]
  by_cases ht' : t = k
  · subst t
    simp [rep_letter, shear_apply, hik.symm, hil.symm]
  simp [rep_letter, shear_apply, ht, ht']

private theorem commute_high (w : Word) : ∃ n : ℕ, ∀ k l : ℕ, n < k → n < l →
    ∀ (h : k ≠ l) (b : ℝ) (p : P), Commute (probe w p) (letter h b) := by
  induction w with
  | one => exact ⟨0, fun _ _ _ _ _ _ _ ↦ Commute.one_left _⟩
  | gen i n =>
    refine ⟨max i.val.1 i.val.2, fun k l hk hl h b p ↦ ?_⟩
    exact disjoint_commute i.property h _ b
      (lt_of_le_of_lt (le_max_left _ _) hk).ne (lt_of_le_of_lt (le_max_left _ _) hl).ne
      (lt_of_le_of_lt (le_max_right _ _) hk).ne
  | inv w ih =>
    obtain ⟨n, hn⟩ := ih
    exact ⟨n, fun k l hk hl h b p ↦ (hn k l hk hl h b p).inv_left⟩
  | mul w v ih jh =>
    obtain ⟨m, hm⟩ := ih
    obtain ⟨n, hn⟩ := jh
    refine ⟨max m n, fun k l hk hl h b p ↦ ?_⟩
    rw [max_lt_iff] at hk hl
    exact (hm k l hk.1 hl.1 h b (branch false p)).mul_left
      (hn k l hk.2 hl.2 h b (branch true p))

private theorem commutator (h : i ≠ k) (g : k ≠ l) (e : i ≠ l) (a b : ℝ) :
    letter h a * letter g b = letter e (a * b) * (letter g b * letter h a) := by
  apply rep_injective
  ext x t
  by_cases ht : t = i
  · subst t
    simp [rep_letter, shear_apply, h, g.symm, e.symm]
    ring
  by_cases ht' : t = k
  · subst t
    simp [rep_letter, shear_apply, h.symm, e.symm]
  simp [rep_letter, shear_apply, ht, ht']

variable {H : Type} [Group H] (φ : G →* H)

private theorem kills (h : i ≠ k) (g : k ≠ l) (e : i ≠ l) (a b : ℝ)
    (hc : Commute (φ (letter h a)) (φ (letter g b))) :
    φ (letter e (a * b)) = 1 := by
  have he := congrArg φ (commutator h g e a b)
  rw [map_mul, map_mul, map_mul, hc.eq] at he
  exact mul_right_cancel (he.symm.trans (one_mul _).symm)

theorem escape (h : i ≠ j) {t : ℝ} (ht : φ (letter h t) ≠ 1) (w : Word) :
    ∃ n : ℕ, ∀ k : ℕ, n < k → ∀ (e : i ≠ k) (a : ℝ), a ≠ 0 →
      ∀ p : P, φ (probe w p) ≠ φ (letter e a) := by
  obtain ⟨n, hn⟩ := commute_high w
  refine ⟨n, fun k hk e a ha p hp ↦ ?_⟩
  let l := max (max i j) k + 1
  have hi : i ≠ l := by unfold l; omega
  have hj : l ≠ j := by unfold l; omega
  have hl : k < l := Nat.lt_succ_of_le (le_max_right _ _)
  have hc := (hn k l hk (hk.trans hl) hl.ne (t / a) p).map φ
  rw [hp] at hc
  have he := kills φ e hl.ne hi _ _ hc
  rw [mul_div_cancel₀ _ ha] at he
  apply ht
  simpa using kills φ hi hj h t 1 (by rw [he]; exact Commute.one_left _)

end TopologyByExample.OpenProblems.Resolved.ShearGroup

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Frechet.Interleaving

/-!
# Deforming interleaving while leaving a prescribed prefix unchanged

At stage n the first n entries of the first sequence are protected.
The path ends exactly at the start of the next stage. The inverse
identities on protected coordinates follow from the forward identities.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Banach.Frechet

/-- Split off the leading coordinate of the first input, applying a
given homeomorphism to the remaining pair of sequences. -/
def insert (e : Lines × Lines ≃ₜ Lines) : Lines × Lines ≃ₜ Lines :=
  (split.prodCongr (Homeomorph.refl Lines)).trans <|
    (Homeomorph.prodAssoc ℝ Lines Lines).trans <|
    ((Homeomorph.refl ℝ).prodCongr e).trans split.symm

/-- One step of the recurrence, reversing the sign in the second stream. -/
def advance (e : Lines × Lines ≃ₜ Lines) : Lines × Lines ≃ₜ Lines :=
  insert (((Homeomorph.refl Lines).prodCongr (Homeomorph.neg Lines)).trans e)

/-- Interleaving with n protected coordinates, deforming to protect
one more. -/
def path : ℕ → ℝ → (Lines × Lines ≃ₜ Lines)
  | 0, t => insert ((Homeomorph.prodComm _ _).trans ((turn t).trans interleave))
  | n + 1, t => advance (path n t)

theorem path_start : path 0 0 = interleave := by
  ext ⟨x, y⟩ : 1
  apply split.injective
  change split (split.symm (x 0, interleave (turn 0 (y, (split x).2)))) = _
  rw [split.apply_symm_apply, turn_zero, split_interleave x y]

theorem path_end (n : ℕ) : path n 1 = path (n + 1) 0 := by
  induction n with
  | zero =>
    rw [show path 1 0 = advance (path 0 0) from rfl, path_start]
    ext ⟨x, y⟩ : 1
    change split.symm (x 0, interleave (turn 1 (y, (split x).2))) =
      split.symm (x 0, interleave ((split x).2, -y))
    rw [turn_one]
  | succ n ih => exact congrArg advance ih

/-- Taking an initial segment commutes with each stage. -/
theorem path_prefix (n : ℕ) (t : ℝ) (u : Lines × Lines) {i : ℕ} (hi : i < n) :
    path n t u i = u.1 i := by
  induction n generalizing u i with
  | zero => omega
  | succ n ih =>
    cases i with
    | zero => rfl
    | succ i => exact ih ((split u.1).2, -u.2) (Nat.lt_of_succ_lt_succ hi)

theorem path_symm_prefix (n : ℕ) (t : ℝ) (x : Lines) {i : ℕ} (hi : i < n) :
    ((path n t).symm x).1 i = x i := by
  rw [← path_prefix n t _ hi, Homeomorph.apply_symm_apply]

private theorem continuous_insert {f : ℝ → (Lines × Lines ≃ₜ Lines)}
    (hf : Continuous fun u : ℝ × (Lines × Lines) ↦ f u.1 u.2) :
    Continuous fun u : ℝ × (Lines × Lines) ↦ insert (f u.1) u.2 := by
  let a := (split.prodCongr (Homeomorph.refl Lines)).trans (Homeomorph.prodAssoc ℝ Lines Lines)
  have ha := a.continuous.comp (continuous_snd (X := ℝ))
  exact split.symm.continuous.comp
    (ha.fst.prodMk (hf.comp (continuous_fst.prodMk ha.snd)))

private theorem continuous_insert_symm {f : ℝ → (Lines × Lines ≃ₜ Lines)}
    (hf : Continuous fun u : ℝ × Lines ↦ (f u.1).symm u.2) :
    Continuous fun u : ℝ × Lines ↦ (insert (f u.1)).symm u.2 := by
  let a := (split.prodCongr (Homeomorph.refl Lines)).trans (Homeomorph.prodAssoc ℝ Lines Lines)
  have hb := split.continuous.comp (continuous_snd (X := ℝ))
  exact a.symm.continuous.comp (hb.fst.prodMk (hf.comp (continuous_fst.prodMk hb.snd)))

theorem continuous_path (n : ℕ) :
    Continuous fun u : ℝ × (Lines × Lines) ↦ path n u.1 u.2 := by
  induction n with
  | zero =>
    simp only [path]
    apply continuous_insert (f := fun t ↦
      (Homeomorph.prodComm _ _).trans ((turn t).trans interleave))
    let s := Homeomorph.prodComm Lines Lines
    let f := fun p : ℝ × (Lines × Lines) ↦ (p.1, s p.2)
    have hf : Continuous f := continuous_fst.prodMk (s.continuous.comp continuous_snd)
    have hc := interleave.continuous.comp (continuous_turn.comp hf)
    simpa only [Homeomorph.trans_apply, Function.comp_def, f, s] using hc
  | succ n ih =>
    simp only [path, advance]
    apply continuous_insert (f := fun t ↦
      ((Homeomorph.refl Lines).prodCongr (Homeomorph.neg Lines)).trans (path n t))
    exact ih.comp (continuous_fst.prodMk (continuous_snd.fst.prodMk continuous_snd.snd.neg))

theorem continuous_path_symm (n : ℕ) :
    Continuous fun u : ℝ × Lines ↦ (path n u.1).symm u.2 := by
  induction n with
  | zero =>
    simp only [path]
    apply continuous_insert_symm (f := fun t ↦
      (Homeomorph.prodComm _ _).trans ((turn t).trans interleave))
    let f := fun p : ℝ × Lines ↦ (p.1, interleave.symm p.2)
    have hf : Continuous f := continuous_fst.prodMk (interleave.symm.continuous.comp continuous_snd)
    have hc := (Homeomorph.prodComm Lines Lines).symm.continuous.comp (continuous_turn_symm.comp hf)
    simpa only [Homeomorph.symm_trans_apply, Function.comp_def, f] using hc
  | succ n ih =>
    simp only [path, advance]
    apply continuous_insert_symm (f := fun t ↦
      ((Homeomorph.refl Lines).prodCongr (Homeomorph.neg Lines)).trans (path n t))
    exact ih.fst.prodMk ih.snd.neg

end TopologyByExample.Banach.Frechet

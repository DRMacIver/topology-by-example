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

variable {E : Type*} [TopologicalSpace E] [AddCommGroup E] [Module ℝ E]
  [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]

local notation "Seqs" => (ℕ → E)

/-- Split off the leading coordinate of the first input, applying a
given homeomorphism to the remaining pair of sequences. -/
def insert (e : Seqs × Seqs ≃ₜ Seqs) : Seqs × Seqs ≃ₜ Seqs :=
  (split.prodCongr (Homeomorph.refl Seqs)).trans <|
    (Homeomorph.prodAssoc E Seqs Seqs).trans <|
    ((Homeomorph.refl E).prodCongr e).trans split.symm

/-- One step of the recurrence, reversing the sign in the second stream. -/
def advance (e : Seqs × Seqs ≃ₜ Seqs) : Seqs × Seqs ≃ₜ Seqs :=
  insert (((Homeomorph.refl Seqs).prodCongr (Homeomorph.neg Seqs)).trans e)

/-- Interleaving with n protected coordinates, deforming to protect
one more. -/
def path : ℕ → ℝ → (Seqs × Seqs ≃ₜ Seqs)
  | 0, t => insert ((Homeomorph.prodComm _ _).trans ((turn t).trans interleave))
  | n + 1, t => advance (path n t)

theorem path_start : path (E := E) 0 0 = interleave := by
  ext ⟨x, y⟩ : 1
  apply (split (E := E)).injective
  change split (split.symm (x 0, interleave (turn 0 (y, (split x).2)))) = _
  rw [split.apply_symm_apply, turn_zero, split_interleave x y]

theorem path_end (n : ℕ) : path (E := E) n 1 = path (n + 1) 0 := by
  induction n with
  | zero =>
    rw [show path 1 0 = advance (path 0 0) from rfl, path_start]
    ext ⟨x, y⟩ : 1
    change split.symm (x 0, interleave (turn 1 (y, (split x).2))) =
      split.symm (x 0, interleave ((split x).2, -y))
    rw [turn_one]
  | succ n ih => exact congrArg advance ih

/-- Taking an initial segment commutes with each stage. -/
theorem path_prefix (n : ℕ) (t : ℝ) (u : Seqs × Seqs) {i : ℕ} (hi : i < n) :
    path n t u i = u.1 i := by
  induction n generalizing u i with
  | zero => omega
  | succ n ih =>
    cases i with
    | zero => rfl
    | succ i => exact ih ((split u.1).2, -u.2) (Nat.lt_of_succ_lt_succ hi)

theorem path_symm_prefix (n : ℕ) (t : ℝ) (x : Seqs) {i : ℕ} (hi : i < n) :
    ((path n t).symm x).1 i = x i := by
  rw [← path_prefix n t _ hi, Homeomorph.apply_symm_apply]

omit [AddCommGroup E] [Module ℝ E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in
private theorem continuous_insert {f : ℝ → (Seqs × Seqs ≃ₜ Seqs)}
    (hf : Continuous fun u : ℝ × (Seqs × Seqs) ↦ f u.1 u.2) :
    Continuous fun u : ℝ × (Seqs × Seqs) ↦ insert (f u.1) u.2 := by
  let a := (split.prodCongr (Homeomorph.refl Seqs)).trans (Homeomorph.prodAssoc E Seqs Seqs)
  have ha := a.continuous.comp (continuous_snd (X := ℝ))
  exact split.symm.continuous.comp
    (ha.fst.prodMk (hf.comp (continuous_fst.prodMk ha.snd)))

omit [AddCommGroup E] [Module ℝ E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in
private theorem continuous_insert_symm {f : ℝ → (Seqs × Seqs ≃ₜ Seqs)}
    (hf : Continuous fun u : ℝ × Seqs ↦ (f u.1).symm u.2) :
    Continuous fun u : ℝ × Seqs ↦ (insert (f u.1)).symm u.2 := by
  let a := (split.prodCongr (Homeomorph.refl Seqs)).trans (Homeomorph.prodAssoc E Seqs Seqs)
  have hb := (split (E := E)).continuous.comp (continuous_snd (X := ℝ))
  exact a.symm.continuous.comp (hb.fst.prodMk (hf.comp (continuous_fst.prodMk hb.snd)))

theorem continuous_path (n : ℕ) :
    Continuous fun u : ℝ × (Seqs × Seqs) ↦ path n u.1 u.2 := by
  induction n with
  | zero =>
    simp only [path]
    apply continuous_insert (f := fun t ↦
      (Homeomorph.prodComm _ _).trans ((turn t).trans interleave))
    let s := Homeomorph.prodComm Seqs Seqs
    let f := fun p : ℝ × (Seqs × Seqs) ↦ (p.1, s p.2)
    have hf : Continuous f := continuous_fst.prodMk (s.continuous.comp continuous_snd)
    have hc := interleave.continuous.comp (continuous_turn.comp hf)
    simpa only [Homeomorph.trans_apply, Function.comp_def, f, s] using hc
  | succ n ih =>
    simp only [path, advance]
    apply continuous_insert (f := fun t ↦
      ((Homeomorph.refl Seqs).prodCongr (Homeomorph.neg Seqs)).trans (path n t))
    exact ih.comp (continuous_fst.prodMk (continuous_snd.fst.prodMk continuous_snd.snd.neg))

theorem continuous_path_symm (n : ℕ) :
    Continuous fun u : ℝ × Seqs ↦ (path n u.1).symm u.2 := by
  induction n with
  | zero =>
    simp only [path]
    apply continuous_insert_symm (f := fun t ↦
      (Homeomorph.prodComm _ _).trans ((turn t).trans interleave))
    let f := fun p : ℝ × Seqs ↦ (p.1, interleave.symm p.2)
    have hf : Continuous f := continuous_fst.prodMk (interleave.symm.continuous.comp continuous_snd)
    have hc := (Homeomorph.prodComm Seqs Seqs).symm.continuous.comp (continuous_turn_symm.comp hf)
    simpa only [Homeomorph.symm_trans_apply, Function.comp_def, f] using hc
  | succ n ih =>
    simp only [path, advance]
    apply continuous_insert_symm (f := fun t ↦
      ((Homeomorph.refl Seqs).prodCongr (Homeomorph.neg Seqs)).trans (path n t))
    exact ih.fst.prodMk ih.snd.neg

end TopologyByExample.Banach.Frechet

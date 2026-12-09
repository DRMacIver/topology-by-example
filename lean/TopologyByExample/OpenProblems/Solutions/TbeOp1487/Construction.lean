/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1487.Core

/-!
# The recursive choice of atoms

We build, for every `n`, a family of `2 ^ n` real numbers `c n j` (the atoms of stage `n`) and a
scale `η n > 0`, such that

* the atoms of each stage are rationally independent (each is `θ k + q` for distinct `k`, where
  `1` and the `θ k` are rationally independent and `q` is rational);
* `η (n + 1) ≤ η n / 16`, and `η (n + 1) ≤ ε n / (12 (K n + 1) T n)`, where `T n = n + 1`,
  `ε n = 1 / (n + 1)` and `K n` is the bound of `exists_uniform_bound` for the atoms of stage `n`,
  the accuracy `ε n / 4` and the box `[T n⁻¹, T n] × [0, T n]`;
* each atom of stage `n` has two children at stage `n + 1`: the child with label `i ∈ {0, 1}`
  lies within `η (n + 1) / 2` of `c n j + 2 i η (n + 1)`.

The order of the choices is the point of the construction: the bound `K n` is chosen after the
atoms of stage `n`, and the scale `η (n + 1)` after `K n`.

This file is part of our own argument for Open Problem 1.4.4 of Arhangel'skii and Tkachenko
(see `TopologyByExample.OpenProblems.Solutions.TbeOp1487`); it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1487

open TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-- There is a family `θ : ℕ → ℝ` such that `1` and the `θ k` are rationally independent. -/
theorem exists_theta : ∃ θ : ℕ → ℝ, LinearIndependent ℚ (Option.elim' (1 : ℝ) θ) :=
  exists_linearIndependent_of_injective (fun n : ℕ ↦ (n : ℝ)) Nat.cast_injective

/-- A family `θ` such that `1` and the `θ k` are rationally independent. -/
def theta : ℕ → ℝ := exists_theta.choose

/-- `1` and the numbers `theta k` are rationally independent. -/
theorem theta_spec : LinearIndependent ℚ (Option.elim' (1 : ℝ) theta) :=
  exists_theta.choose_spec

/-- The size of the box used at stage `n`. -/
def boxT (n : ℕ) : ℝ := n + 1

/-- The accuracy used at stage `n`. -/
def eps (n : ℕ) : ℝ := 1 / (n + 1)

/-- The box size is positive. -/
theorem boxT_pos (n : ℕ) : 0 < boxT n := by unfold boxT; positivity

/-- The accuracy is positive. -/
theorem eps_pos (n : ℕ) : 0 < eps n := by unfold eps; positivity

/-- The splitting of the index set of stage `n + 1` into a parent and a label in `Fin 2`. -/
def split (n : ℕ) : Fin (2 ^ (n + 1)) ≃ Fin (2 ^ n) × Fin 2 :=
  (finCongr (pow_succ 2 n)).trans finProdFinEquiv.symm

/-- The data of one stage: the atoms, written as `θ (2 ^ n + j) + q j`, and a scale. -/
structure Stage (n : ℕ) where
  /-- The rational shifts of the atoms. -/
  q : Fin (2 ^ n) → ℚ
  /-- The scale. -/
  η : ℝ
  η_pos : 0 < η

namespace Stage

variable {n : ℕ} (S : Stage n)

/-- The atoms of a stage. -/
def c (j : Fin (2 ^ n)) : ℝ := theta (2 ^ n + j) + S.q j

/-- The atoms of a stage are rationally independent. -/
theorem linearIndependent_c : LinearIndependent ℚ S.c :=
  linearIndependent_add_rat theta_spec (fun j : Fin (2 ^ n) ↦ 2 ^ n + (j : ℕ))
    (fun _ _ h ↦ Fin.ext (by simpa using h)) S.q

/-- The uniform bound of `exists_uniform_bound` for the atoms of a stage. -/
theorem exists_K : ∃ K : ℕ, ∀ t ∈ Icc (boxT n)⁻¹ (boxT n), ∀ s ∈ Icc (0 : ℝ) (boxT n),
    ∃ k ≤ K, ∃ j₀ : Fin (2 ^ n), ∀ j, j ≠ j₀ → circNorm ((k * t - s) * S.c j) < eps n / 4 :=
  exists_uniform_bound S.linearIndependent_c (pow_pos two_pos n) (by linarith [eps_pos n])
    (boxT_pos n)

/-- The uniform bound of stage `n`. -/
def K : ℕ := S.exists_K.choose

/-- The defining property of the uniform bound `K`. -/
theorem K_spec : ∀ t ∈ Icc (boxT n)⁻¹ (boxT n), ∀ s ∈ Icc (0 : ℝ) (boxT n),
    ∃ k ≤ S.K, ∃ j₀ : Fin (2 ^ n), ∀ j, j ≠ j₀ → circNorm ((k * t - s) * S.c j) < eps n / 4 :=
  S.exists_K.choose_spec

/-- The scale of the next stage. -/
def nextη : ℝ := min (S.η / 16) (eps n / (12 * (S.K + 1) * boxT n))

/-- The next scale is positive. -/
theorem nextη_pos : 0 < S.nextη :=
  lt_min (by linarith [S.η_pos]) (div_pos (eps_pos n) (by have := boxT_pos n; positivity))

/-- Where the child with index `j` should be. -/
def center (j : Fin (2 ^ (n + 1))) : ℝ :=
  S.c (split n j).1 + 2 * ((split n j).2 : ℝ) * S.nextη

/-- A rational shift placing the child `j` within `nextη / 2` of its center. -/
theorem exists_nextQ (j : Fin (2 ^ (n + 1))) : ∃ q : ℚ,
    S.center j - S.nextη / 2 - theta (2 ^ (n + 1) + j) < q ∧
      (q : ℝ) < S.center j + S.nextη / 2 - theta (2 ^ (n + 1) + j) :=
  exists_rat_btwn (by linarith [S.nextη_pos])

/-- The next stage. -/
def next : Stage (n + 1) where
  q j := (S.exists_nextQ j).choose
  η := S.nextη
  η_pos := S.nextη_pos

/-- Each atom of the next stage lies within `nextη / 2` of its center. -/
theorem abs_next_c_sub_center (j : Fin (2 ^ (n + 1))) :
    |S.next.c j - S.center j| < S.nextη / 2 := by
  have h := (S.exists_nextQ j).choose_spec
  rw [abs_lt]
  simp only [c, next]
  constructor <;> linarith [h.1, h.2]

end Stage

/-- The first stage: one atom `θ 1` and scale `1`. -/
def stage0 : Stage 0 where
  q _ := 0
  η := 1
  η_pos := one_pos

/-- All stages. -/
def stage : (n : ℕ) → Stage n
  | 0 => stage0
  | n + 1 => (stage n).next

/-- The atoms of stage `n`. -/
def atom (n : ℕ) : Fin (2 ^ n) → ℝ := (stage n).c

/-- The scale of stage `n`. -/
def scale (n : ℕ) : ℝ := (stage n).η

/-- The scales are positive. -/
theorem scale_pos (n : ℕ) : 0 < scale n := (stage n).η_pos

/-- The scale of stage `n + 1` is the next scale of stage `n`. -/
theorem scale_succ (n : ℕ) : scale (n + 1) = (stage n).nextη := rfl

/-- The scales decrease by a factor of at least `16`. -/
theorem scale_succ_le (n : ℕ) : scale (n + 1) ≤ scale n / 16 := by
  rw [scale_succ]; exact min_le_left _ _

/-- The scale of stage `n + 1` is small compared with the uniform bound of stage `n`. -/
theorem scale_succ_le_eps (n : ℕ) :
    scale (n + 1) ≤ eps n / (12 * ((stage n).K + 1) * boxT n) := by
  rw [scale_succ]; exact min_le_right _ _

/-- Geometric decay of the scales. -/
theorem scale_add_le (n i : ℕ) : scale (n + i) ≤ scale n * (1 / 16) ^ i := by
  induction i with
  | zero => simp
  | succ i ih =>
    calc scale (n + (i + 1)) = scale (n + i + 1) := by rw [Nat.add_assoc]
      _ ≤ scale (n + i) / 16 := scale_succ_le _
      _ ≤ scale n * (1 / 16) ^ i / 16 := by gcongr
      _ = scale n * (1 / 16) ^ (i + 1) := by ring

/-- The scale of stage `n` is at most `16⁻ⁿ`. -/
theorem scale_le (n : ℕ) : scale n ≤ (1 / 16) ^ n := by
  have h := scale_add_le 0 n
  rw [Nat.zero_add] at h
  simpa [scale, stage, stage0] using h

/-- The child `j` of stage `n + 1` is close to its parent, shifted by `2 i η`. -/
theorem abs_atom_succ_sub (n : ℕ) (j : Fin (2 ^ (n + 1))) :
    |atom (n + 1) j - (atom n (split n j).1 + 2 * ((split n j).2 : ℝ) * scale (n + 1))| <
      scale (n + 1) / 2 :=
  (stage n).abs_next_c_sub_center j

/-- Each atom of stage `n + 1` is within `3 η (n + 1)` of its parent. -/
theorem abs_atom_succ_sub_parent (n : ℕ) (j : Fin (2 ^ (n + 1))) :
    |atom (n + 1) j - atom n (split n j).1| ≤ 3 * scale (n + 1) := by
  have h := abs_atom_succ_sub n j
  have hi : ((split n j).2 : ℝ) ≤ 1 := by
    have := (split n j).2.isLt
    exact_mod_cast Nat.lt_succ_iff.mp this
  have hi0 : (0 : ℝ) ≤ ((split n j).2 : ℝ) := by positivity
  have hs := scale_pos (n + 1)
  rw [abs_lt] at h
  rw [abs_le]
  constructor <;> nlinarith

/-- The two children of an atom are between `η` and `3 η` apart. -/
theorem children_gap (n : ℕ) (p : Fin (2 ^ n)) :
    scale (n + 1) < atom (n + 1) ((split n).symm (p, 1)) - atom (n + 1) ((split n).symm (p, 0)) ∧
      atom (n + 1) ((split n).symm (p, 1)) - atom (n + 1) ((split n).symm (p, 0)) <
        3 * scale (n + 1) := by
  have h1 := abs_atom_succ_sub n ((split n).symm (p, 1))
  have h0 := abs_atom_succ_sub n ((split n).symm (p, 0))
  simp only [Equiv.apply_symm_apply] at h1 h0
  rw [abs_lt] at h1 h0
  simp only [Fin.isValue, Fin.val_one, Nat.cast_one, Fin.val_zero, Nat.cast_zero] at h1 h0
  constructor <;> linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1487

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DescriptiveSetTheory.KondoUniformization

/-!
# Coding choices for coanalytic induction

A real is coded by four interleaved binary sequences. The first two record a parameter
and a point forbidden at all stages, the third codes an arbitrary real, and the fourth
diagonalizes against countably many forbidden points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ProperCoanalytic

open DescriptiveSetTheory MeasureTheory

/-- Earlier choices in a countable stage of coanalytic induction.
The flag distinguishes entries from padding. -/
abbrev History := ℕ → Bool × Cantor

/-- Extract the parameter of a choice. -/
def read (a : Cantor) : Cantor := fun n ↦ a (4 * n)

/-- Extract the forbidden point of a choice. -/
def reserve (a : Cantor) : Cantor := fun n ↦ a (4 * n + 1)

theorem continuous_read : Continuous read :=
  continuous_pi fun n ↦ continuous_apply (4 * n)

theorem continuous_reserve : Continuous reserve :=
  continuous_pi fun n ↦ continuous_apply (4 * n + 1)

private def mix (p b r d : Cantor) : Cantor :=
  fun n ↦ if n % 4 = 0 then p (n / 4) else if n % 4 = 1 then b (n / 4)
    else if n % 4 = 2 then r (n / 4) else d (n / 4)

private theorem read_mix (p b r d : Cantor) : read (mix p b r d) = p := by
  ext n
  simp only [read, mix, show 4 * n % 4 = 0 by omega, ↓reduceIte, show 4 * n / 4 = n by omega]

private theorem reserve_mix (p b r d : Cantor) : reserve (mix p b r d) = b := by
  ext n
  simp [reserve, mix, show (4 * n + 1) % 4 = 1 by omega, show (4 * n + 1) / 4 = n by omega]

private theorem mix_code (p b r d : Cantor) (n : ℕ) : mix p b r d (4 * n + 2) = r n := by
  simp [mix, show (4 * n + 2) % 4 = 2 by omega, show (4 * n + 2) / 4 = n by omega]

private theorem mix_diag (p b r d : Cantor) (n : ℕ) : mix p b r d (4 * n + 3) = d n := by
  simp [mix, show (4 * n + 3) % 4 = 3 by omega, show (4 * n + 3) / 4 = n by omega]

/-- Make a coded choice, avoiding the forbidden point and the countably many
points forbidden by previous choices. -/
theorem avoiding_code (A : History) (p b r : Cantor) :
    ∃ a : Cantor, read a = p ∧ reserve a = b ∧ a ≠ b ∧
      (∀ n, a ≠ reserve (A n).2) ∧ ∀ n, a (4 * n + 2) = r n := by
  let d : Cantor
    | 0 => !b 3
    | n + 1 => !reserve (A n).2 (4 * (n + 1) + 3)
  refine ⟨mix p b r d, read_mix .., reserve_mix .., ?_, ?_, mix_code p b r d⟩
  · intro he
    have h := mix_diag p b r d 0
    rw [he] at h
    exact Bool.not_ne_self _ h.symm
  · intro n he
    have h := mix_diag p b r d (n + 1)
    rw [he] at h
    exact Bool.not_ne_self _ h.symm

end TopologyByExample.ProperCoanalytic

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.CorootSpan

/-!
# Maximum principle for simple-root coordinates

If the simple roots take nonpositive values on a nonnegative
combination of their coroots, the combination has nonpositive squared
norm. Positivity in one common direction then forces the coefficients
to vanish. Taking positive parts gives the full maximum principle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

attribute [local instance] tracePair realPair

namespace Cartan

variable {S : Closed ι} {T : Cartan S}

namespace Family

variable {I : Type} (F : Family T I)

/-- The matrix with entries `α i (h j)`, the transpose of the Cartan matrix in the
convention `⟨αᵢ^∨, αⱼ⟩`. -/
def matrix : Matrix I I ℝ := Matrix.of (fun i j ↦ F.α i (F.h j))

theorem entry (i j : I) : F.matrix i j = F.α i (F.h j) := rfl

theorem zero_iff (i j : I) : F.matrix i j = 0 ↔ F.matrix j i = 0 := by
  have e := real_inner_comm (F.h i) (F.h j)
  rw [F.inner_h, F.inner_h] at e
  have e' : F.matrix i j * F.scale i = F.matrix j i * F.scale j := e
  simpa only [mul_eq_zero, (F.scale_pos i).ne', (F.scale_pos j).ne', or_false]
    using iff_of_eq (congrArg (· = 0) e')

variable [Fintype I]

/-- Form the linear combination of the coroots. -/
def sum (a : I → ℝ) := ∑ i, a i • F.h i

theorem mulVec (a : I → ℝ) (i : I) : (F.matrix *ᵥ a) i = F.α i (F.sum a) := by
  rw [sum, map_sum]
  simp only [Matrix.mulVec, dotProduct, entry, map_smul, smul_eq_mul, mul_comm]

private theorem nonnegative_case (b : I → ℝ) (hb : ∀ i, 0 ≤ b i)
    (h : ∀ i, 0 < b i → (F.matrix *ᵥ b) i ≤ 0) : ∀ i, b i = 0 := by
  have he : F.sum b = 0 := by
    have hv : inner ℝ (F.sum b) (F.sum b) ≤ 0 := by
      conv_lhs => rhs; rw [sum]
      rw [inner_sum]
      refine Finset.sum_nonpos fun i _ ↦ ?_
      rw [real_inner_smul_right, F.inner_h,← F.mulVec]
      rcases (hb i).eq_or_lt with e | hn
      · rw [← e, zero_mul]
      · exact mul_nonpos_of_nonneg_of_nonpos (hb i)
          (mul_nonpos_of_nonpos_of_nonneg (h i hn) (F.scale_pos i).le)
    exact inner_self_eq_zero.mp (le_antisymm hv real_inner_self_nonneg)
  have hp : inner ℝ F.d (F.sum b) = 0 := by rw [he, inner_zero_right]
  rw [sum, inner_sum] at hp
  simp_rw [real_inner_smul_right, F.inner_h] at hp
  have hs (i : I) : 0 < F.α i F.d * F.scale i := mul_pos (F.pos i) (F.scale_pos i)
  intro i
  have hz := (Finset.sum_eq_zero_iff_of_nonneg
    (fun j _ ↦ mul_nonneg (hb j) (hs j).le)).mp hp i (Finset.mem_univ _)
  exact (mul_eq_zero.mp hz).resolve_right (hs i).ne'

theorem maximum (a : I → ℝ) (h : F.matrix *ᵥ a ≤ 0) : a ≤ 0 := by
  let b (i : I) := max (a i) 0
  have hb (i : I) : 0 ≤ b i := le_max_right _ _
  have hs (i : I) (hi : 0 < b i) : (F.matrix *ᵥ b) i ≤ 0 := by
    apply le_trans _ (h i)
    refine Finset.sum_le_sum fun j _ ↦ ?_
    by_cases he : i = j
    · subst j
      have e : b i = a i := max_eq_left (le_of_lt (by simpa [b] using hi))
      rw [e]
    · exact mul_le_mul_of_nonpos_left (le_max_left _ _) (F.nonpos i j he)
  intro i
  exact (le_max_left (a i) 0).trans_eq (F.nonnegative_case b hb hs i)

end Family

end Cartan

end TopologyByExample.MaltsevCompact.Lie

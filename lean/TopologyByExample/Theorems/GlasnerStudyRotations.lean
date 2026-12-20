/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Katznelson.FreePhases
import Katznelson.SimpleTests

/-!
# Simultaneous linear tests in open subsets of tori

The arithmetic input is the free phases theorem of the recurrence construction
of Sohail Farhangi, using the earlier Alweiss–Farhangi certificate. Specializing
it to linear forms allows a direct compactness argument for a finite family of
times. The small frequency can be chosen before the open target, modulus or
accuracy. Compare the stronger tests used in the real word theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set NilBohr NilBohr.Alweiss

namespace TopologyByExample.GlasnerStudy

private theorem linear_angles (x : UnitAddCircle) :
    ∃ P : SpecialGP, complexity P ≤ 1 ∧ ∀ n : ℕ, integerDistance (P.eval n) = ‖n • x‖ := by
  obtain ⟨a, rfl⟩ := QuotientAddGroup.mk_surjective x
  let b := a - round a
  have hb : |b| ≤ 1 := (abs_sub_round a).trans (by norm_num)
  refine ⟨.atom b 1 one_pos, one_coeff hb, fun n ↦ ?_⟩
  have he : (b : UnitAddCircle) = (a : UnitAddCircle) := Katznelson.torus_sub_integer _ _
  rw [← he, ← AddCircle.coe_nsmul, nsmul_eq_mul, UnitAddCircle.norm_eq]
  simp [SpecialGP.eval, integerDistance, mul_comm]

/-- Linear specialization of the free phases theorem. For each test vector
one real subspace works for all targets and every tolerance. -/
theorem linear_phases (d : ℕ) :
    ∃ D : ℕ, ∀ (N : ℕ) (μ : ℝ), 0 < μ →
      ∃ θ : Fin N → UnitAddCircle, ‖θ‖ < μ ∧
      ∀ α : Fin d → UnitAddCircle,
      ∃ L : Submodule ℝ (Fin N → ℝ), Module.finrank ℝ ((Fin N → ℝ) ⧸ L) ≤ D ∧
        ∀ O : Set (Fin N → UnitAddCircle), IsOpen O →
          (∃ u ∈ L, (fun i ↦ (u i : UnitAddCircle)) ∈ O) →
          ∀ ε : ℝ, 0 < ε → ∃ n : ℕ, 0 < n ∧ n • θ ∈ O ∧ ∀ i, ‖n • α i‖ < ε := by
  obtain ⟨D, hD⟩ := free_phases (d + 1)
  refine ⟨D, fun N μ hμ ↦ ?_⟩
  obtain ⟨θ, hθ, ht⟩ := hD N _ (half_pos hμ)
  refine ⟨θ, hθ.trans_lt (half_lt_self hμ), fun α ↦ ?_⟩
  choose P hP ha using fun i ↦ linear_angles (α i)
  obtain ⟨L, hr, hh⟩ := ht d (Nat.le_succ _) P (fun i ↦ (hP i).trans (Nat.succ_pos _))
  refine ⟨L, hr, fun O ho hw ε hε ↦ ?_⟩
  obtain ⟨n, ⟨hn, hno⟩, h⟩ := hh O ho hw ε hε
  exact ⟨n, hn, hno, fun i ↦ (ha i n) ▸ (h i).2⟩

/-- A single small frequency works for every open target meeting all real
subspaces of bounded codimension modulo one. Given such a target, any modulus
and tolerance, finitely many positive multiples give simultaneous returns
for every vector of test angles. -/
theorem finite_rotation_tests (d : ℕ) :
    ∃ D : ℕ, ∀ (N : ℕ) (μ : ℝ), 0 < μ →
      ∃ θ : Fin N → UnitAddCircle, ‖θ‖ < μ ∧
      ∀ O : Set (Fin N → UnitAddCircle), IsOpen O →
        (∀ L : Submodule ℝ (Fin N → ℝ), Module.finrank ℝ ((Fin N → ℝ) ⧸ L) ≤ D →
          ∃ u ∈ L, (fun i ↦ (u i : UnitAddCircle)) ∈ O) →
        ∀ Q : ℕ, 0 < Q → ∀ ε : ℝ, 0 < ε →
          ∃ S : Finset ℕ, (∀ n ∈ S, 0 < n ∧ Q ∣ n ∧ n • θ ∈ O) ∧
            ∀ α : Fin d → UnitAddCircle, ∃ n ∈ S, ∀ i, ‖n • α i‖ < ε := by
  obtain ⟨D, hD⟩ := linear_phases (d + 1)
  refine ⟨D, fun N μ hμ ↦ ?_⟩
  obtain ⟨θ, hθ, ht⟩ := hD N μ hμ
  refine ⟨θ, hθ, fun O ho hh Q hQ ε hε ↦ ?_⟩
  let B := {n : ℕ | 0 < n ∧ Q ∣ n ∧ n • θ ∈ O}
  let U (n : B) := {α : Fin d → UnitAddCircle | ∀ i, ‖n.val • α i‖ < ε}
  have hu (n : B) : IsOpen (U n) := by
    unfold U
    rw [ofPred_forall]
    exact isOpen_iInter_of_finite fun i ↦
      isOpen_lt ((continuous_apply i).nsmul n.val).norm continuous_const
  have hcov : univ ⊆ ⋃ n : B, U n := by
    intro α _
    let β : Fin (d + 1) → UnitAddCircle := Fin.cons ((1 / Q : ℝ) : UnitAddCircle) α
    obtain ⟨L, hl, hr⟩ := ht β
    obtain ⟨n, hn, hw, h⟩ := hr O ho (hh L hl) (min ε (1 / (Q : ℝ))) (by positivity)
    have hq : Q ∣ n := by
      apply multiple_of_short hQ
      have hz : ‖n • ((1 / Q : ℝ) : UnitAddCircle)‖ < 1 / (Q : ℝ) := by
        simpa only [β, Fin.cons_zero] using (h 0).trans_le (min_le_right _ _)
      rw [← AddCircle.coe_nsmul, nsmul_eq_mul, UnitAddCircle.norm_eq] at hz
      simpa [SpecialGP.eval, integerDistance, mul_comm] using hz
    refine mem_iUnion.mpr ⟨⟨n, hn, hq, hw⟩, fun i ↦ ?_⟩
    simpa only [β, Fin.cons_succ] using (h i.succ).trans_le (min_le_left _ _)
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover U hu hcov
  refine ⟨F.image Subtype.val, ?_, fun α ↦ ?_⟩
  · intro n hn
    obtain ⟨m, _, rfl⟩ := Finset.mem_image.mp hn
    exact m.property
  · obtain ⟨n, hn, h⟩ := mem_iUnion₂.mp (hF (mem_univ α))
    exact ⟨n, Finset.mem_image_of_mem _ hn, h⟩

end TopologyByExample.GlasnerStudy

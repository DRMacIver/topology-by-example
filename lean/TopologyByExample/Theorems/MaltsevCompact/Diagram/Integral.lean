/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Diagram.Chain

/-!
# Clearing denominators on a non-chain diagram

Over the integers the adjugate clears denominators with a factor
equal to the absolute determinant. If the connected diagram is not
a unit chain, this factor is between one and four.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Matrix

namespace TopologyByExample.MaltsevCompact.Diagram

variable {I : Type} [Fintype I] (D : Diagram I)

variable [DecidableEq I]

theorem int_matrix : ∃ M : Matrix I I ℤ, (Int.castRingHom ℝ).mapMatrix M = D.C := by
  choose z hz using D.int
  exact ⟨Matrix.of z, Matrix.ext fun i j ↦ (hz i j).symm⟩

theorem det_int : ∃ n : ℤ, D.C.det = n := by
  obtain ⟨M, hM⟩ := D.int_matrix
  exact ⟨M.det, by rw [← hM,← RingHom.map_det]; rfl⟩

theorem adj_int (i j : I) : ∃ n : ℤ, D.C.adjugate i j = n := by
  obtain ⟨M, hM⟩ := D.int_matrix
  exact ⟨M.adjugate i j, by rw [← hM,← RingHom.map_adjugate]; rfl⟩

theorem det_multiple (a : I → ℝ) (ha : ∀ i, ∃ n : ℤ, (D.C *ᵥ a) i = n) (i : I) :
    ∃ n : ℤ, D.C.det * a i = n := by
  choose u hu using ha
  choose v hv using D.adj_int i
  refine ⟨∑ j, v j * u j, ?_⟩
  have he : D.C.adjugate *ᵥ (D.C *ᵥ a) = D.C.det • a := by
    rw [mulVec_mulVec, adjugate_mul, smul_mulVec, one_mulVec]
  calc
    _ = ∑ j, D.C.adjugate i j * (D.C *ᵥ a) j := (congrFun he i).symm
    _ = _ := by simp [hv, hu]

theorem small (a : I → ℝ) (ha : ∀ i, ∃ n : ℤ, (D.C *ᵥ a) i = n) (hd : |D.C.det| ≤ 4) :
    ∃ k : ℕ, ¬ 7 ∣ k ∧ ∀ i, ∃ n : ℤ, (k : ℝ) * a i = n := by
  obtain ⟨m, hm⟩ := D.det_int
  have e : (m.natAbs : ℝ) = |D.C.det| := by
    rw [hm,← Int.cast_abs,← Int.natCast_natAbs, Int.cast_natCast]
  have h₁ : 0 < m.natAbs := by exact_mod_cast e.trans_gt (abs_pos.mpr D.det_ne)
  have h₂ : m.natAbs ≤ 4 := by exact_mod_cast e.trans_le hd
  refine ⟨m.natAbs, by omega, fun i ↦ ?_⟩
  obtain ⟨n, hn⟩ := D.det_multiple a ha i
  rw [e]
  rcases le_total 0 D.C.det with h | h
  · exact ⟨n, by rw [abs_of_nonneg h, hn]⟩
  · exact ⟨-n, by rw [abs_of_nonpos h, neg_mul, hn, Int.cast_neg]⟩

omit [DecidableEq I] in
theorem alternative [Nonempty I] (hc : D.Joined)
    (a : I → ℝ) (ha : ∀ i, ∃ n : ℤ, (D.C *ᵥ a) i = n) :
    (∃ k : ℕ, ¬ 7 ∣ k ∧ ∀ i, ∃ n : ℤ, (k : ℝ) * a i = n) ∨
      ∃ (m : ℕ) (f : Fin m ≃ I), ∀ i j, D.C (f i) (f j) = chain i.val j.val := by
  classical
  exact hc.chain_or_small.imp_left (D.small a ha)

end TopologyByExample.MaltsevCompact.Diagram

/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.LineMotion
public import TopologyByExample.OpenProblems.Resolved.MotionProbe

/-!
# Reading coordinates on projective space

Rank is constant on each punctured line. A common nonzero coordinate
makes projective equality as informative as equality of vectors.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Motion.Line

variable {K : Type} [Field K]

/-- The support rank of a representative of the projective point. -/
def rankP (p : P K) : ℕ := rank p.rep

theorem rank_proj {x : X K} (hx : x ≠ 0) : rankP (proj x) = rank x := by
  rw [proj_ne hx, rankP]
  obtain ⟨a, ha⟩ := Projectivization.exists_smul_eq_mk_rep K x hx
  rw [← ha]
  change rank ((a : K) • x) = rank x
  rw [rank, rank, Finsupp.support_smul_eq a.ne_zero]

theorem same_top {I : Type} [Zero I] {x y : V I K} {n : I} (hx : x n ≠ 0) (h : x n = y n)
    (e : proj x = proj y) : x = y := by
  have hx' : x ≠ 0 := fun he ↦ hx (he ▸ rfl)
  have hy : y n ≠ 0 := h ▸ hx
  have hy' : y ≠ 0 := fun he ↦ hy (he ▸ rfl)
  rw [proj_ne hx', proj_ne hy', Projectivization.mk_eq_mk_iff'] at e
  obtain ⟨a, ha⟩ := e
  have h' := congrArg (fun v : V I K ↦ v n) ha
  change (a • y) n = x n at h'
  rw [Finsupp.smul_apply, smul_eq_mul, h] at h'
  have he : a = 1 := mul_right_cancel₀ hy (h'.trans (one_mul _).symm)
  rw [he, one_smul] at ha
  exact ha.symm

theorem top_ne {x : X K} {n : ℕ} (h : rank x = n + 1) : x n ≠ 0 := by
  intro hz
  have hle : rank x ≤ n := by
    refine Finset.sup_le fun i hi ↦ ?_
    have h1 : i + 1 ≤ rank x := Finset.le_sup (f := (· + 1)) hi
    have h2 : i ≠ n := fun he ↦ Finsupp.mem_support_iff.mp hi (he ▸ hz)
    change i + 1 ≤ n
    omega
  omega

theorem shift_rank (x : X K) (n : ℕ) (hn : rank x ≤ n) :
    rankP (proj (x + basis K n)) = n + 1 := by
  have hy : (x + basis K n) n = 1 := by
    rw [Finsupp.add_apply, vanish hn]
    simp [basis]
  have h : x + basis K n ≠ 0 := fun he ↦ one_ne_zero (hy.symm.trans (he ▸ rfl))
  rw [rank_proj h]
  refine rank_exact (hy.trans_ne one_ne_zero) fun i hi ↦ ?_
  simp [basis, Finsupp.single_eq_of_ne hi.ne', vanish (hn.trans hi.le)]

end TopologyByExample.OpenProblems.Resolved.Motion.Line

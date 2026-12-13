/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0464.Basic
public import Mathlib.Topology.Separation.Connected

/-!
# Exceptional points of a finite-dimensional representation

Disjoint supports give commuting subgroups. For a fixed representation, each member of a
disjoint family whose image is nonabelian contributes an independent matrix. This bounds
the number of points at which every neighborhood has nonabelian image.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0464

open Set Metric Opit2Ch38To55

variable {n : ℕ}

/-- Points where the representation has nonabelian image on every neighborhood. -/
def exceptional (π : FinUnitaryRep G n) : Set ThreeSphere :=
  {x | ¬ ∃ U : Set ThreeSphere, IsOpen U ∧ x ∈ U ∧ Good π U}

/-- The closed ball fits in an open set on which the representation has abelian image. -/
def Admissible (π : FinUnitaryRep G n) (u : ThreeSphere) (r : ℝ) : Prop :=
  0 < r ∧ r < 1 ∧ ∃ U : Set ThreeSphere, IsOpen U ∧ closedBall u r ⊆ U ∧ Good π U

private theorem supported_commute {U V : Set ThreeSphere} (hd : Disjoint U V) {g h : G}
    (hg : Supported g U) (hh : Supported h V) : g * h = h * g := by
  apply G.ext
  intro x
  by_cases hx : x ∈ U
  · simp [hh x (disjoint_left.mp hd hx)]
  · simp [hg x hx]

private theorem matrix_independent {ι : Type} [Finite ι] (A B : ι → Matrix (Fin n) (Fin n) ℂ)
    (h : ∀ i, A i * B i ≠ B i * A i) (hc : ∀ i j, i ≠ j → A i * B j = B j * A i) :
    LinearIndependent ℂ A := by
  classical
  let := Fintype.ofFinite ι
  refine Fintype.linearIndependent_iff.mpr fun w hw i ↦ ?_
  have he : (∑ j, w j • A j) * B i - B i * (∑ j, w j • A j) = 0 := by simp [hw]
  rw [Finset.sum_mul, Finset.mul_sum, ← Finset.sum_sub_distrib, Finset.sum_eq_single i] at he
  · rw [smul_mul_assoc, mul_smul_comm, ← smul_sub] at he
    exact (smul_eq_zero.mp he).resolve_right (sub_ne_zero.mpr (h i))
  · intro j _ hj
    rw [smul_mul_assoc, mul_smul_comm, hc j i hj, sub_self]
  · simp

private def mat (π : FinUnitaryRep G n) (g : G) : Matrix (Fin n) (Fin n) ℂ :=
  Matrix.of (π.val g).val

private theorem mat_mul (π : FinUnitaryRep G n) (g h : G) :
    mat π (g * h) = mat π g * mat π h := by
  unfold mat
  rw [π.property.2 g h]
  rfl

/-- Large disjoint families contain a set whose supported subgroup has abelian image. -/
theorem exists_good (π : FinUnitaryRep G n) (s : Finset ThreeSphere)
    (U : ThreeSphere → Set ThreeSphere)
    (hd : (s : Set ThreeSphere).PairwiseDisjoint U)
    (hs : Module.finrank ℂ (Matrix (Fin n) (Fin n) ℂ) < s.card) :
    ∃ x ∈ s, Good π (U x) := by
  classical
  by_contra! h
  have hw (i : s) : ∃ a b : G, Supported a (U i) ∧ Supported b (U i) ∧
      π.val (a * b) ≠ π.val (b * a) := by
    have hi := h i i.property
    unfold Good at hi
    push Not at hi
    exact hi
  choose a b ha hb hn using hw
  have hi : LinearIndependent ℂ (fun i ↦ mat π (a i)) := by
    apply matrix_independent _ (fun j ↦ mat π (b j))
    · intro i he
      rw [← mat_mul, ← mat_mul] at he
      exact hn i (Subtype.ext (Matrix.of.injective he))
    · intro i j hij
      rw [← mat_mul, ← mat_mul,
        supported_commute (hd i.property j.property (fun e ↦ hij (Subtype.ext e))) (ha i) (hb j)]
  exact hs.not_ge (by simpa using hi.fintype_card_le_finrank)

/-- Every representation has only finitely many exceptional points. -/
theorem finite_exceptional (π : FinUnitaryRep G n) : (exceptional π).Finite := by
  by_contra hinf
  obtain ⟨s, hsub, hs⟩ := Set.Infinite.exists_subset_card_eq hinf
    (Module.finrank ℂ (Matrix (Fin n) (Fin n) ℂ) + 1)
  obtain ⟨U, ho, hd⟩ := s.finite_toSet.t2_separation
  obtain ⟨x, hx, hg⟩ := exists_good π s U hd (by rw [hs]; exact Nat.lt_succ_self _)
  exact hsub hx ⟨U x, (ho x).2, (ho x).1, hg⟩

/-- A finite list of forbidden centers leaves some points on the sphere. -/
theorem sphere_infinite : Infinite ThreeSphere := by
  have : Nontrivial ThreeSphere := by
    refine ⟨1, -1, fun h ↦ ?_⟩
    have he : (1 : Quaternion ℝ) = -1 := congrArg Subtype.val h
    have he' := congrArg (fun x : Quaternion ℝ ↦ x.re) he
    norm_num at he'
  have : PathConnectedSpace ThreeSphere := CWManifolds.threeSphere_pathConnectedSpace
  exact PreconnectedSpace.infinite

end TopologyByExample.OpenProblems.Solutions.TbeOp0464

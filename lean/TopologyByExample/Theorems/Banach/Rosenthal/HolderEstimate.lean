/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.HolderDense
public import TopologyByExample.Theorems.Banach.Rosenthal.HolderDifference
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A bound on the difference span

Every vector in the algebraic difference span depends on finitely many
translations. If a test function has controlled scaled differences for
those translations, then every coordinate of the vector, read at that
test and multiplied by the same scale, has a fixed bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Banach.HolderAtoms

variable {G : Type*} [Group G] [MetricSpace G]

/-- Read a coordinate at a chosen Hölder test. -/
def read (i : ℕ) (f : holderCube (G × ℕ)) : StrongDual ℝ (space G) :=
  (ContinuousMap.evalCLM ℝ f).comp
    ((ContinuousMap.evalCLM ℝ (i : OnePoint ℕ)).comp (space G).subtypeL)

/-- Reading a coordinate at a test has norm at most one. -/
theorem abs_read_le (i : ℕ) (f : holderCube (G × ℕ)) (v : space G) :
    |read i f v| ≤ ‖v‖ :=
  ((v.val i).norm_coe_le_norm f).trans (v.val.norm_coe_le_norm _)

/-- Reading a generator. -/
theorem read_point (i : ℕ) (f : holderCube (G × ℕ)) (j : ℕ) (x : G) :
    read i f (point j x) = if i = j then f.val (x, 0) - f.val (1, 0) else 0 := by
  change atom j x i f = _
  rw [atom_apply]
  split <;> rfl

variable [IsTopologicalGroup G]
  (hd : ∀ x y z : G, dist (x * z) (y * z) = dist x y) (hb : ∀ x y : G, dist x y ≤ 1)

/-- The relation among tests gives a linear identity on all generators
and thus on their closed span. -/
theorem scaled_read_le {f : holderCube (G × ℕ)} {t : ℝ} {g : G}
    (h : HasHolderDifference f g t) (i : ℕ) (v : space G) :
    |t * read i f ((action hd hb).act g v - v)| ≤ 2 * ‖v‖ := by
  obtain ⟨u, hu⟩ := h
  let L := t • ((read i f).comp ((action hd hb).act g).toContinuousLinearMap - read i f) -
    (2 : ℝ) • read i u
  have he (x : space G) :
      L x = t * read i f ((action hd hb).act g x - x) - 2 * read i u x := by
    rw [map_sub]
    rfl
  have hl : L = 0 := by
    refine functional_eq_zero L fun j x ↦ ?_
    rw [he, action_point, map_sub, map_sub, read_point, read_point, read_point, read_point]
    by_cases hij : i = j
    · simp only [ite_eq_left hij]
      have hu' := hu 1
      rw [one_mul] at hu'
      linarith [hu x]
    · simp [hij]
  have ht := he v
  rw [hl, zero_apply, eq_comm, sub_eq_zero] at ht
  rw [ht, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
  exact mul_le_mul_of_nonneg_left (abs_read_le _ _ _) (by norm_num)

/-- Every vector in the difference span has a uniform bound whenever
scaled differences are controlled for a finite set of group elements. -/
theorem exists_read_bound {v : space G} (hv : v ∈ (action hd hb).differenceSpan) :
    ∃ (S : Finset G) (C : ℝ), ∀ (f : holderCube (G × ℕ)) (t : ℝ),
      (∀ g ∈ S, HasHolderDifference f g t) → ∀ i, |t * read i f v| ≤ C := by
  classical
  unfold StrongLinearAction.differenceSpan at hv
  induction hv using Submodule.span_induction with
  | mem v hv =>
    obtain ⟨⟨g, x⟩, rfl⟩ := hv
    exact ⟨{g}, 2 * ‖x‖, fun _ _ h i ↦ scaled_read_le hd hb (h g (by simp)) i x⟩
  | zero => exact ⟨∅, 0, fun _ _ _ _ ↦ by simp⟩
  | add v w _ _ hv hw =>
    obtain ⟨S, C, hC⟩ := hv
    obtain ⟨T, D, hD⟩ := hw
    refine ⟨S ∪ T, C + D, fun f t h i ↦ ?_⟩
    rw [map_add, mul_add]
    exact (abs_add_le _ _).trans (add_le_add
      (hC f t (fun g hg ↦ h g (Finset.mem_union_left _ hg)) i)
      (hD f t (fun g hg ↦ h g (Finset.mem_union_right _ hg)) i))
  | smul c v _ hv =>
    obtain ⟨S, C, hC⟩ := hv
    refine ⟨S, |c| * C, fun f t h i ↦ ?_⟩
    rw [map_smul, smul_eq_mul, mul_left_comm, abs_mul]
    exact mul_le_mul_of_nonneg_left (hC f t h i) (abs_nonneg _)

end TopologyByExample.Banach.HolderAtoms

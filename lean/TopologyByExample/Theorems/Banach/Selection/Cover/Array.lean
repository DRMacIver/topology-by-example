/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Banach.Sequence.C0Map
public import Mathlib.Analysis.Convex.Basic
import Mathlib.Topology.GDelta.Basic
import Mathlib.Tactic.Linarith

/-!
# A convex Gδ of nonnegative arrays for testing property C

Each row of a c₀ array is rescaled so that its total mass is at
most the row number plus one. The rescaled entries are required
to be unbounded over all rows. This is the weighted-coordinate
idea in the variation of Filippov's example used for TBE-OP-0153,
with arbitrary label sets in each row and a bound on the row mass.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped ZeroAtInfty

namespace TopologyByExample.Banach.CoverSelection

variable (ι : Type*) [TopologicalSpace ι]

/-- Arrays vanishing at infinity with the supremum norm. -/
abbrev Grid := C₀(ℕ × ι, ℝ)

variable {ι}

/-- The rescaled entry in a row. -/
def mass (z : Grid ι) (n : ℕ) (i : ι) : ℝ := (n + 1 : ℝ) ^ 2 * z (n, i)

/-- A nonnegative array with row mass bounded by the row number plus one. -/
def Rows (ι : Type*) [TopologicalSpace ι] : Set (Grid ι) :=
  {z | (∀ p, 0 ≤ z p) ∧ ∀ n : ℕ, ∀ s : Finset ι, ∑ i ∈ s, mass z n i ≤ n + 1}

/-- The selection target has unbounded rescaled entries. -/
def Target (ι : Type*) [TopologicalSpace ι] : Set (Grid ι) :=
  {z ∈ Rows ι | ∀ r : ℝ, ∃ n i, r < mass z n i}

/-- Evaluation of a single coordinate. -/
theorem continuous_entry (p : ℕ × ι) : Continuous fun z : Grid ι ↦ z p := by
  refine LipschitzWith.continuous (K := 1) (LipschitzWith.of_dist_le_mul ?_)
  intro z w
  simpa using dist_c0_apply_le z w p

/-- Evaluation followed by row rescaling. -/
theorem continuous_mass (n : ℕ) (i : ι) : Continuous fun z : Grid ι ↦ mass z n i :=
  continuous_const.mul (continuous_entry _)

/-- Nonnegative entries and row bounds are closed conditions. -/
theorem isClosed_rows : IsClosed (Rows ι) := by
  simp only [Rows, ofPred_and, ofPred_forall]
  refine IsClosed.inter (isClosed_iInter fun p ↦ isClosed_le continuous_const
    (continuous_entry p)) (isClosed_iInter fun n ↦ isClosed_iInter fun s ↦ ?_)
  exact isClosed_le (continuous_finsetSum _ (fun i _ ↦ continuous_mass n i)) continuous_const

/-- Unboundedness of the rescaled entries costs only a Gδ condition. -/
theorem isGδ_target : IsGδ (Target ι) := by
  let U (k : ℕ) := ⋃ n, ⋃ i : ι, {z : Grid ι | (k : ℝ) < mass z n i}
  have ho (k) : IsOpen (U k) := isOpen_iUnion fun n ↦ isOpen_iUnion fun i ↦
    isOpen_lt continuous_const (continuous_mass n i)
  have he : Target ι = Rows ι ∩ ⋂ k, U k := by
    ext z
    constructor
    · rintro ⟨hz, hu⟩
      refine ⟨hz, mem_iInter.mpr fun k ↦ ?_⟩
      obtain ⟨n, i, hi⟩ := hu k
      exact mem_iUnion₂.mpr ⟨n, i, hi⟩
    · rintro ⟨hz, hu⟩
      refine ⟨hz, fun r ↦ ?_⟩
      obtain ⟨k, hk⟩ := exists_nat_gt r
      obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (mem_iInter.mp hu k)
      exact ⟨n, i, hk.trans hi⟩
  rw [he]
  exact isClosed_rows.isGδ.inter (isGδ_iff_eq_iInter_nat.mpr ⟨U, ho, rfl⟩)

/-- Rescaled entries are affine in the array. -/
theorem mass_add_smul (z w : Grid ι) (a b : ℝ) (n : ℕ) (i : ι) :
    mass (a • z + b • w) n i = a * mass z n i + b * mass w n i := by
  change (n + 1 : ℝ) ^ 2 * (a * z (n, i) + b * w (n, i)) = _
  unfold mass
  ring

/-- The closed row constraints are convex. -/
theorem convex_rows : Convex ℝ (Rows ι) := by
  intro z hz w hw a b ha hb hab
  constructor
  · intro p
    exact add_nonneg (mul_nonneg ha (hz.1 p)) (mul_nonneg hb (hw.1 p))
  · intro n s
    simp_rw [mass_add_smul, Finset.sum_add_distrib, ← Finset.mul_sum]
    refine (add_le_add (mul_le_mul_of_nonneg_left (hz.2 n s) ha)
      (mul_le_mul_of_nonneg_left (hw.2 n s) hb)).trans_eq ?_
    rw [← add_mul, hab, one_mul]

/-- Any positive fraction of an unbounded array still has unbounded mass. -/
theorem convex_target : Convex ℝ (Target ι) := by
  intro z hz w hw a b ha hb hab
  rcases ha.eq_or_lt with he | ht
  · subst a
    simp only [zero_add] at hab
    simpa [hab] using hw
  refine ⟨convex_rows hz.1 hw.1 ha hb hab, fun r ↦ ?_⟩
  obtain ⟨n, i, hi⟩ := hz.2 (r / a)
  have hn : 0 ≤ mass w n i := mul_nonneg (sq_nonneg _) (hw.1.1 _)
  refine ⟨n, i, ?_⟩
  rw [mass_add_smul, mul_comm a]
  exact ((div_lt_iff₀ ht).mp hi).trans_le (le_add_of_nonneg_right (mul_nonneg hb hn))

end TopologyByExample.Banach.CoverSelection

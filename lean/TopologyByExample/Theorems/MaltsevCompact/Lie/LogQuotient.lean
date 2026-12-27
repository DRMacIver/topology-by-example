/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.SpecialLog
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Chord
public import Mathlib.Topology.Algebra.Star.Unitary

/-!
# The special unitary group as a compact quotient of logarithm data

Bounded trace-zero diagonal data and a unitary basis form a compact
space. The logarithm formula is a continuous surjection onto the
special unitary group. Its quotient property will supply continuity
for the integrated map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

theorem compact_unitary : CompactSpace (unitaryGroup ι ℂ) := by
  apply isCompact_iff_compactSpace.mp
  refine (isCompact_closedBall (0 : Mat ι) ‖(1 : Mat ι)‖).of_isClosed_subset
    isClosed_unitary fun X hx ↦ ?_
  rw [Metric.mem_closedBall, dist_zero_right]
  apply le_of_sq_le_sq _ (norm_nonneg _)
  rw [← realTrace_norm,← realTrace_norm, show X * Xᴴ = 1 from hx.2, conjTranspose_one, mul_one]

/-- A bounded real diagonal with sum zero. -/
def box (ι : Type) [Fintype ι] : Set (ι → ℝ) :=
  {a | (∑ i, a i) = 0 ∧ ∀ i, |a i| ≤ Fintype.card ι + (1 : ℝ)}

omit [DecidableEq ι] in
theorem compact_box : IsCompact (box ι) := by
  let c : ℝ := Fintype.card ι + 1
  have he : box ι = {a : ι → ℝ | (∑ i, a i) = 0} ∩
      Set.pi univ (fun _ ↦ Icc (-c) c) := by
    ext a
    simp only [box, Set.mem_ofPred_eq, mem_inter_iff, Set.mem_pi, mem_univ, true_implies,
      mem_Icc, abs_le]
    rfl
  rw [he]
  exact IsCompact.inter_left (isCompact_univ_pi (fun _ ↦ isCompact_Icc))
    (isClosed_eq (continuous_finsetSum _ fun i _ ↦ continuous_apply i) continuous_const)

/-- Compact logarithm data. -/
abbrev LogData (ι : Type) [Fintype ι] [DecidableEq ι] := unitaryGroup ι ℂ × box ι

namespace LogData

/-- The traceless Hermitian logarithm represented by the data. -/
def matrix (p : LogData ι) := byUnitary p.1 (realDiag p.2.val)

theorem herm (p : LogData ι) : p.matrix.IsHermitian :=
  byUnitary_hermitian p.1 (realDiag_herm _)

theorem trace (p : LogData ι) : p.matrix.trace = 0 := by
  rw [matrix, byUnitary_trace, realDiag_trace, p.2.property.1, Complex.ofReal_zero]

theorem continuous_matrix : Continuous (matrix : LogData ι → Mat ι) := by
  have hp : Continuous (fun p : LogData ι ↦ p.1.val) :=
    continuous_subtypeVal.comp continuous_fst
  have hd : Continuous (fun p : LogData ι ↦ realDiag p.2.val) :=
    continuous_realDiag.comp (continuous_subtypeVal.comp continuous_snd)
  exact (hp.mul hd).mul hp.matrix_conjTranspose

/-- Exponentiating the data. -/
def project (p : LogData ι) : specialUnitaryGroup ι ℂ :=
  ⟨rotation p.matrix, rotation_special p.herm p.trace⟩

theorem quotient [Nonempty ι] :
    Topology.IsQuotientMap (project : LogData ι → specialUnitaryGroup ι ℂ) := by
  let _ : CompactSpace (unitaryGroup ι ℂ) := compact_unitary
  let _ : CompactSpace (box ι) := isCompact_iff_compactSpace.mp compact_box
  apply Topology.IsQuotientMap.of_surjective_continuous
  · intro U
    obtain ⟨P, a, he, ha, hb⟩ := special_log U
    exact ⟨⟨P,⟨a, ha, hb⟩⟩, Subtype.ext he.symm⟩
  · exact (continuous_rotation.comp continuous_matrix).subtype_mk _

end LogData

end TopologyByExample.MaltsevCompact.Lie

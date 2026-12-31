/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FlatBundle.CellCount
public import TopologyByExample.Theorems.FlatBundle.Cells
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Finite CW structures and Euler characteristics of flat bundles

Count each cell of the base once for each tile of the fibre. Dimensions
add in these pairs, so the alternating cell sum factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FlatBundle

open Set Metric Topology CWComplexes CWOctagon TwistedTorus

variable {Γ U X F ι : Type} [Group Γ] [TopologicalSpace U] [TopologicalSpace X]
  [TopologicalSpace F] [MulAction Γ U] [MulAction Γ F] {p : U → X}
  (hp : IsQuotientCoveringMap p Γ) {d : F → ℕ}

/-- The alternating cell count computed from a finite paving. -/
theorem fibre_count [T2Space F] [Fintype ι] (t : ι → Tile d)
    (ht : ∀ y : F, ∃! i, y ∈ (t i).piece.cell) :
    HasEuler F (∑ i, (-1 : ℤ) ^ (t i).piece.dim) := by
  refine (count (fun i ↦ (t i).piece.dim) (fun i ↦ (t i).piece.disk)
    (fun i ↦ (t i).piece.disk.continuous.continuousOn) (fun i ↦ (t i).piece.inj) ?_ ?_ ?_).2
  · intro i j v w hv hw he
    exact (ht _).unique ⟨v, hv, he⟩ ⟨w, hw, rfl⟩
  · intro y
    obtain ⟨i, h, -⟩ := ht y
    exact ⟨i, h⟩
  intro i j v w hv hw he
  exact ((t j).level _ ⟨w, hw, rfl⟩).symm.trans_lt ((t i).lower _ ⟨v, hv, he⟩)

variable [CWComplexSpace X] [CompactSpace X] (hd : Paved d)

include hp hd

/-- Compactness follows from a finite cover by compact disk images. -/
theorem compact : CompactSpace (Total Γ U F) := by
  obtain ⟨ι, hι, t, ht⟩ := hd
  have := CWComplexSpace.t2 (X := X)
  let cw := Classical.choice (CWComplexSpace.cw (X := X))
  have : Finite (BaseCell X) := CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  have h : (⋃ i : BaseCell X × ι, param hp t i '' closedBall 0 1) = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨i, x, hx, rfl⟩ := param_onto hp t ht z
    exact mem_iUnion.mpr ⟨i, x, ball_subset_closedBall hx, rfl⟩
  constructor
  rw [← h]
  exact isCompact_iUnion fun i ↦
    (isCompact_closedBall _ _).image_of_continuousOn (param_cont hp t i)

/-- Flat bundles with a compact CW base and a finite fibre paving whose
cell dimensions are preserved by the action have a CW structure. The
Euler characteristic is the product of those of the base and fibre. -/
theorem finite [T2Space F] [ContinuousConstSMul Γ F]
    (ha : ∀ g : Γ, ∀ y : F, d (g • y) = d y) {a b : ℤ}
    (hx : HasEuler X a) (hf : HasEuler F b) :
    CWComplexSpace (Total Γ U F) ∧ HasEuler (Total Γ U F) (a * b) := by
  obtain ⟨ι, hι, t, ht⟩ := hd
  have := CWComplexSpace.t2 (X := X)
  let cw := Classical.choice (CWComplexSpace.cw (X := X))
  have : Finite (BaseCell X) := CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let := Fintype.ofFinite (BaseCell X)
  let := Fintype.ofFinite ι
  have := t2 (F := F) hp
  obtain ⟨hc, he⟩ := count (dim t (X := X)) (param hp t)
    (param_cont hp t) (param_inj hp t) (param_same hp t ht) (param_onto hp t ht)
    (param_lower hp t ha)
  have h : (∑ i : BaseCell X × ι, (-1 : ℤ) ^ dim t i) = a * b := by
    rw [hx.unique (cw_euler_cell_count (X := X)), hf.unique (fibre_count t ht),
      Fintype.sum_prod_type]
    simp only [dim, pow_add, ← Finset.mul_sum, ← Finset.sum_mul]
  rw [h] at he
  exact ⟨hc, he⟩

end TopologyByExample.FlatBundle

assert_standard_axioms TopologyByExample.FlatBundle.cover
assert_standard_axioms TopologyByExample.FlatBundle.t2
assert_standard_axioms TopologyByExample.FlatBundle.compact
assert_standard_axioms TopologyByExample.FlatBundle.finite

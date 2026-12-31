/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Bounds
public import TopologyByExample.Theorems.TwistedTorus.Separation
import all TopologyByExample.Spaces.CWTwistedCells
import TopologyByExample.Theorems.SparseTwin030

/-!
# Finite CW assembly and the Euler characteristic

The total cell set is the product of the base cells with the finite
label set of the fibre. Thus the alternating cell sum vanishes whenever
it vanishes on the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open Set Metric Topology CWComplexes

variable {Γ U X ι : Type} [Group Γ] [TopologicalSpace U] [TopologicalSpace X]
  [MulAction Γ U] [Fintype ι] {p : U → X}
  (ρ : Γ →* Equiv.Perm ι) (hp : IsQuotientCoveringMap p Γ)

private theorem alternating [T2Space X] [CWComplex (univ : Set X)]
    [Fintype (BaseCell X)] [Fintype (Label ι)] (he : EulerCharacteristicZeroSpace X) :
    ∑ i : Index X ι, (-1 : ℤ) ^ dim i = 0 := by
  have hz : ∑ b : BaseCell X, (-1 : ℤ) ^ b.1 = 0 :=
    (cw_euler_cell_count (X := X)).zero_iff.mp he
  rw [Fintype.sum_prod_type, Finset.sum_comm]
  simp [dim, pow_add, ← Finset.sum_mul, hz]

include hp

private theorem compact_of_cells [CWComplex (univ : Set X)]
    [Finite (Index X ι)] : CompactSpace (Bundle ρ U) := by
  have h : (⋃ i : Index X ι, param ρ hp i '' closedBall 0 1) = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨i, x, hx, rfl⟩ := param_onto ρ hp z
    exact mem_iUnion.mpr ⟨i, x, ball_subset_closedBall hx, rfl⟩
  constructor
  rw [← h]
  exact isCompact_iUnion fun i ↦
    (isCompact_closedBall _ _).image_of_continuousOn (param_cont ρ hp i)

/-- A permutation torus bundle over a compact CW complex of Euler number
zero is again a compact CW complex of Euler number zero. -/
theorem assemble [CWComplexSpace X] [CompactSpace X] (he : EulerCharacteristicZeroSpace X) :
    CWComplexSpace (Bundle ρ U) ∧ CompactSpace (Bundle ρ U) ∧
      EulerCharacteristicZeroSpace (Bundle ρ U) := by
  have := CWComplexSpace.t2 (X := X)
  let cw := Classical.choice (CWComplexSpace.cw (X := X))
  have : Finite (BaseCell X) := CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  have := finite_label ι
  let := Fintype.ofFinite (BaseCell X)
  let := Fintype.ofFinite (Label ι)
  have := bundle_t2 ρ hp
  obtain ⟨hc, hz⟩ := CWTwisted.assemble_zero (dim (X := X) (ι := ι)) (param ρ hp)
    (param_cont ρ hp) (param_inj ρ hp) (param_same ρ hp) (param_onto ρ hp)
    (param_lower ρ hp) (alternating he)
  exact ⟨hc, compact_of_cells ρ hp, hz⟩

end TopologyByExample.TwistedTorus

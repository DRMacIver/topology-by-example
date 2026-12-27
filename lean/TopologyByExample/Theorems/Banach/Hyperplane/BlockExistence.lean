/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Hyperplane.BlockField
public import TopologyByExample.Theorems.Banach.Hyperplane.BlockTest

/-!
# Continuous block bounds for the test field

On the finitely many levels below the threshold for a given
coordinate, choose the continuous majorants to vanish identically.
Consequently all blocks have simultaneous finite support on a dense
set of parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace
open scoped OnePoint

namespace TopologyByExample.Banach.Hyperplane

open EquationField

/-- The compact parameter space of tests is second countable. -/
theorem secondCountable_tests : SecondCountableTopology TestSpace := by
  let := kernel_obstruction_metrizable
  infer_instance

/-- The spherical tests give all the data required for transfer. -/
theorem exists_obstruction : Nonempty (Obstruction TestSpace) := by
  obtain ⟨L, hn, hu, hz, hv⟩ := exists_tests
  let B (j : ℕ) := ((↑) : ℕ → OnePoint ℕ) '' {n | 2 * n + 1 ≤ j}
  let U (j : ℕ) := (fun t : TestSpace ↦ t.1) ⁻¹' (B j)ᶜ
  have ho (j) : IsClopen (B j) := by
    have hf : {n | 2 * n + 1 ≤ j}.Finite :=
      (finite_Iic j).subset (fun n h ↦ by change 2 * n + 1 ≤ j at h; exact show n ≤ j by omega)
    exact ⟨(hf.image _).isClosed, OnePoint.isOpenMap_coe _ (isOpen_discrete _)⟩
  refine obstruction_of_clopen hn hu (U := U)
    (fun j ↦ (ho j).compl.preimage continuous_fst) ?_ ?_ hv
  · intro j t ht
    obtain ⟨n, h, he⟩ := (show t.1 ∈ B j from not_not.mp ht)
    exact hz t n he.symm j h
  · have hd : DenseRange (Prod.map ((↑) : ℕ → OnePoint ℕ)
        (id : Tests × Directions ℕ → Tests × Directions ℕ)) :=
      OnePoint.denseRange_coe.prodMap denseRange_id
    refine Dense.mono ?_ hd
    rintro t ⟨⟨n, u⟩, rfl⟩
    refine ⟨2 * n + 1, fun j hj ↦ ?_⟩
    exact fun h ↦ h ⟨n, hj, rfl⟩

end TopologyByExample.Banach.Hyperplane

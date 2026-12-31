/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin030
import all TopologyByExample.Spaces.CWDihedralCells

/-!
# Counting cells indexed by an arbitrary finite type

Grouping characteristic disks by their dimension constructs a finite CW
complex. Reindexing the alternating sum gives the Euler characteristic
directly in the original indexing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FlatBundle

open Set Metric Topology CWComplexes

/-- Assemble a finite family of characteristic disks and count its cells
with signs. The maps need be continuous only on the closed unit disks. -/
theorem count {Y ι : Type} [TopologicalSpace Y] [T2Space Y] [Fintype ι]
    (d : ι → ℕ) (f : (i : ι) → (Fin (d i) → ℝ) → Y)
    (cont : ∀ i, ContinuousOn (f i) (closedBall 0 1))
    (inj : ∀ i, InjOn (f i) (ball 0 1))
    (same : ∀ i j v w, v ∈ ball 0 1 → w ∈ ball 0 1 → f i v = f j w → i = j)
    (onto : ∀ y, ∃ i v, v ∈ ball 0 1 ∧ f i v = y)
    (lower : ∀ i j v w, v ∈ sphere 0 1 → w ∈ ball 0 1 → f i v = f j w → d j < d i) :
    CWComplexSpace Y ∧ HasEuler Y (∑ i, (-1 : ℤ) ^ d i) := by
  let c := CWDihedral.assemble d f cont inj same onto lower
  let e : ι ≃ (Σ n, c.cell n) := (Equiv.sigmaFiberEquiv d).symm
  let : Fintype (Σ n, c.cell n) := Fintype.ofEquiv _ e
  have h := @cw_euler_cell_count Y _ _ c ‹Fintype (Σ n, c.cell n)›
  rw [← Equiv.sum_comp e (fun j ↦ (-1 : ℤ) ^ j.1)] at h
  exact ⟨⟨inferInstance, ⟨c⟩⟩, h⟩

end TopologyByExample.FlatBundle

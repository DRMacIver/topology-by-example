/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointModel
public import TopologyByExample.Theorems.SparseCubeProximal
public import TopologyByExample.Theorems.SparseCubeClosedCover
public import TopologyByExample.Theorems.SparseCubeKernels

/-!
# Truncations and covers of pointwise function spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.IdealPoint

namespace System

variable {D Y : Type} [TopologicalSpace Y] [AddGroup Y] [IsTopologicalAddGroup Y]
    (I : System D)

variable [T1Space Y] [FirstCountableTopology Y]

/-- Keeping any set of the difference coordinates and zeroing the rest
still gives a continuous function. -/
theorem truncates : (I.functionModel Y).Truncates := by
  intro x S
  apply (I.offset_mem _).mpr
  intro V ho hv
  have hm := (I.offset_mem (I.offset x)).mp (mem_range_self _) _ ho hv
  refine I.mono (fun d hd ↦ ?_) hm
  intro h
  by_cases he : I.point d ∈ S
  · exact hd (by rw [Set.indicator_of_mem he]; exact h)
  exact hd (by rw [Set.indicator_of_notMem he]; exact hv)

theorem proximal [PseudoMetrizableSpace Y] : ProximalSpace (I.Functions Y) :=
  (I.functionModel Y).proximal I.truncates

variable [SecondCountableTopology Y]

/-- Countable subcovers yield closed second countable kernels. -/
theorem function_kernel (hl : LindelofSpace I.bits)
    (U : I.Functions Y → Set (I.Functions Y)) (hu : ∀ x, U x ∈ 𝓝 x) :
    ∃ K : Set (I.Functions Y), IsClosed K ∧ SecondCountableTopology K ∧
      ⋃ x ∈ K, U x = Set.univ := by
  have := I.lindelof_functions hl Y
  exact (I.functionModel Y).kernel U hu

/-- A monotone open cover with dense membership over a countably closed
order must take the whole space as a value. -/
theorem function_cover (hl : LindelofSpace I.bits) {P : Type*} [Preorder P]
    (h : SparseCube.ChainBounds P) {U : P → Set (I.Functions Y)} (hm : Monotone U)
    (ho : ∀ p, IsOpen (U p)) (hd : ∀ p x, ∃ q ≥ p, x ∈ U q) :
    ∃ q, U q = Set.univ := by
  have := I.lindelof_functions hl Y
  exact SparseCube.Model.closed_cover I.truncates h hm ho hd

end System

end TopologyByExample.IdealPoint

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GenericPoints
public import Mathlib.Topology.AlexandrovDiscrete

/-!
# Generic points under weak separation axioms

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The generic point itself is isolated by the Alexandrov property. -/
theorem HasGenericPoint.isolated_of_t0_alexandrov [h : HasGenericPoint X] [T0Space X]
    [AlexandrovDiscrete X] : HasIsolatedPoint X := by
  obtain ⟨p, hp⟩ := h.out
  refine ⟨p, isOpen_iff_forall_specializes.mpr ?_⟩
  rintro x y hxy (rfl : y = p)
  exact mem_singleton_iff.mpr (hxy.antisymm (hp x)).eq

/-- Quasi-sobriety supplies a generic point in the nonempty case. -/
theorem indiscrete_of_quasiSober_preirreducible_r0 [QuasiSober X] [PreirreducibleSpace X]
    [R0Space X] : IndiscreteTopology X := by
  cases isEmpty_or_nonempty X with
  | inl h => exact .of_forall_inseparable fun x ↦ isEmptyElim x
  | inr h =>
    have := HasGenericPoint.of_quasi_sober (X := X)
    exact HasGenericPoint.indiscrete

end TopologyByExample

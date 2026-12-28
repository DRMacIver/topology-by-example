/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.UncountableDuplicate
public import TopologyByExample.Theorems.IsolatedRetractDimension
public import TopologyByExample.Theorems.TinyBundle013

/-!
# Covering dimension of a duplicate with uncountable fibres

Each covering dimension bound is equivalent to the same bound on the
original copy. Asphericity also descends along the retraction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.UncountableDuplicate

variable {X : Type*} [TopologicalSpace X]

/-- Apply the isolated complement criterion to the original copy. -/
theorem dimension_iff (n : ℕ) : CoveringDimLe (Space X) n ↔ CoveringDimLe X n := by
  let i : C(X, Space X) := ⟨root, embedding.continuous⟩
  let r : C(Space X, X) := ⟨proj, continuous_proj⟩
  refine CoveringDimLe.iff_isolated_retract i r (fun _ ↦ rfl) ?_ n
  intro p hp
  rcases cases_point p with ⟨x, rfl⟩ | ⟨d, rfl⟩
  · exact (hp (mem_range_self x)).elim
  exact (clopen_leaf d).isOpen

/-- The duplicate has dimension at most one precisely when the original does. -/
theorem dimOne_iff : DimAtMostOneSpace (Space X) ↔ DimAtMostOneSpace X :=
  ⟨fun h ↦ ⟨(dimension_iff 1).mp h.out⟩, fun h ↦ ⟨(dimension_iff 1).mpr h.out⟩⟩

/-- Finite covering dimension passes both ways. -/
theorem finiteDimensional_iff : FiniteDimensionalSpace (Space X) ↔ FiniteDimensionalSpace X :=
  ⟨fun h ↦ ⟨h.out.imp fun n ↦ (dimension_iff n).mp⟩,
    fun h ↦ ⟨h.out.imp fun n ↦ (dimension_iff n).mpr⟩⟩

/-- Asphericity passes to the original retract. -/
theorem aspherical [AsphericalSpace (Space X)] : AsphericalSpace X :=
  asphericalSpace_of_retract ⟨root, embedding.continuous⟩ ⟨proj, continuous_proj⟩ (fun _ ↦ rfl)

end TopologyByExample.UncountableDuplicate

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionEuler
public import Mathlib.Topology.Homotopy.Equiv
import TopologyByExample.Theorems.ArtinianUnitEuler
import TopologyByExample.Theorems.SingularHomologyBase

/-!
# Euler characteristic for two homotopy equivalent summands with a common addend

To vary the two homeomorphism groups independently we replace a
contractible factor in just one copy of a double. The resulting sum
has Euler characteristic zero exactly when the first copy does.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open ContinuousMap

namespace TopologyByExample.IndependentProjection

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homotopy equivalence on one summand preserves any integer Euler characteristic. -/
theorem HasEuler.replace_left {z : ℤ} {B : Type u} [TopologicalSpace B]
    (h : HasEuler (X ⊕ B) z) (e : Y ≃ₕ X) : HasEuler (Y ⊕ B) z := by
  obtain ⟨a, b, hx, hb, rfl⟩ := sum_hasEuler_iff.mp h
  exact (hx.of_equiv (homotopyEquivSingularHomologyEquiv ℚ e)).sum hb

/-- Two products with contractible factors and the same addend have the
same Euler characteristic, so the sum vanishes exactly when one copy does. -/
theorem mixed_double_iff (S B : Type u) [TopologicalSpace S] [TopologicalSpace B]
    [ContractibleSpace X] [ContractibleSpace Y] :
    EulerCharacteristicZeroSpace (((S × X) ⊕ B) ⊕ ((S × Y) ⊕ B)) ↔
      EulerCharacteristicZeroSpace ((S × X) ⊕ B) := by
  obtain ⟨e⟩ := ContractibleSpace.hequiv_unit X
  obtain ⟨f⟩ := ContractibleSpace.hequiv_unit Y
  let g := (ContinuousMap.HomotopyEquiv.refl S).prodCongr (f.trans e.symm)
  rw [← hasEuler_zero_iff, ← hasEuler_zero_iff, sum_hasEuler_iff]
  constructor
  · rintro ⟨a, b, ha, hb, hz⟩
    have := (ha.replace_left g).unique hb
    have h : a = 0 := by omega
    exact h ▸ ha
  intro h
  exact ⟨0, 0, h, h.replace_left g, zero_add 0⟩

end TopologyByExample.IndependentProjection

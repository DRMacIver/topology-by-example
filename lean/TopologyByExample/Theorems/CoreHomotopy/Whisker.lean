/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Equiv
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.AlexandrovDiscrete
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Adjoining an isolated point without changing homotopy type

Place a copy of a space at the closed end of the Sierpiński space, and
add one point at the other end, above a chosen point of the copy.
The new point is open. Projection onto the original space is a homotopy
equivalence by pointwise specialization.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreHomotopy

open TopologicalSpace
open scoped Function

variable {X : Type*} (x : X)

/-- The copy of a space and a single extra point above the chosen point. -/
abbrev Whisker := {z : X × Prop // z.2 → z.1 = x}

namespace Whisker

/-- The new point above the chosen point. -/
def tip : Whisker x := ⟨(x, True), fun _ ↦ rfl⟩

variable [TopologicalSpace X]

/-- The new point is isolated even if no point was isolated to begin with. -/
theorem isOpen_tip : IsOpen ({tip x} : Set (Whisker x)) := by
  convert isOpen_singleton_true.preimage (continuous_subtypeVal (p := fun z : X × Prop ↦
    z.2 → z.1 = x)).snd using 1
  ext z
  exact ⟨fun h ↦ (show z = tip x from h).symm ▸ (show (tip x).val.2 = True from rfl),
    fun h ↦ Subtype.ext (Prod.ext (z.property (of_eq_true h)) h)⟩

/-- The projection is a homotopy equivalence, split by the closed copy. -/
def projection : ContinuousMap.HomotopyEquiv (Whisker x) X where
  toFun := ⟨fun z ↦ z.val.1, continuous_subtypeVal.fst⟩
  invFun := ⟨fun u ↦ ⟨(u, False), False.elim⟩, (continuous_id.prodMk continuous_const).subtype_mk _⟩
  left_inv := by
    symm
    apply SpecializationContractions.homotopic_of_specializes
    intro z
    rw [subtype_specializes_iff]
    refine Specializes.prod (specializes_refl _) ?_
    change 𝓝 z.val.2 ≤ 𝓝 False
    rw [nhds_false]
    exact le_top
  right_inv := .refl _

end Whisker

end TopologyByExample.CoreHomotopy

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SumRigidSeparation
public import Mathlib.Topology.Separation.Basic

/-!
# Distinguishing a connected non-T₀ summand

A connected summand with two indistinguishable points cannot be
sent into a T₀ summand by a homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A connected non-T₀ summand and a T₀ summand are invariant under
all homeomorphisms of their sum. -/
theorem sum_invariant_of_non_t0 [PreconnectedSpace X] [T0Space Y]
    (hx : ¬T0Space X) : ∀ e : X ⊕ Y ≃ₜ X ⊕ Y, e '' range Sum.inl = range Sum.inl :=
  image_range_inl_eq_of_forall_not_isClopen fun _ hf _ ↦ hx hf.t0Space

end TopologyByExample.HomeoGroups

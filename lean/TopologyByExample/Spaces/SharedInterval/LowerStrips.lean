/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SharedFort
public import Mathlib.Topology.Order.UpperLowerSetTopology

/-!
# A descending chain with a shared interval

The original points form the natural numbers with the lower set topology.
Every original point has a private interval as well as the common one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.SharedInterval

/-- Intervals attached to the reverse chain of natural numbers. -/
abbrev Lower := Space (univ : Set (WithLowerSet ℕ))

namespace Lower

open Space

local notation "D" => (univ : Set (WithLowerSet ℕ))

/-- The least open neighbourhood of an original point. -/
def initial (x : WithLowerSet ℕ) : Set Lower := E D (Iic x)

/-- Initial segments are open. -/
theorem initial_open (x : WithLowerSet ℕ) : IsOpen (initial x) :=
  open_E D (Topology.IsLowerSet.isOpen_iff_isLowerSet.mpr (IsLowerSet.Iic x))

/-- An open set containing the original point contains its full initial segment. -/
theorem initial_min (x : WithLowerSet ℕ) {U : Set Lower} (hu : IsOpen U) (hx : old x ∈ U) :
    initial x ⊆ U :=
  (E_mono D (show Iic x ⊆ old ⁻¹' U from fun _ h ↦
    Topology.IsLowerSet.isOpen_iff_isLowerSet.mp hu.1 h hx)).trans (subset_E hu hx)

end Lower

end TopologyByExample.SharedInterval

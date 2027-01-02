/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Basic
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Constructions

/-!
# Accumulation in a countable product of two-point spaces

Multiplicity is counted on the ground set. In particular, the coding
map need not be injective.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type*}

/-- Every neighbourhood has infinitely many preimages in the set. -/
def Acc (p : X → (ℕ → Bool)) (A : Set X) (z : ℕ → Bool) : Prop :=
  ∀ V ∈ 𝓝 z, (A ∩ p ⁻¹' V).Infinite

/-- An accumulation point of a subset is one of the larger set. -/
theorem Acc.mono {p : X → (ℕ → Bool)} {A B : Set X} {z : ℕ → Bool}
    (h : Acc p A z) (hAB : A ⊆ B) : Acc p B z :=
  fun V hv ↦ (h V hv).mono (inter_subset_inter_left _ hAB)

end TopologyByExample.Alpha.Transversal.Separation

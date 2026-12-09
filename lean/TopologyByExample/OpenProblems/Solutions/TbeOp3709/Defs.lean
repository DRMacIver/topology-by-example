/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Compactness.Compact

/-!
# Vocabulary for regular countably compact spaces with only constant maps

Two properties of a topological space used in the construction of S. Bardyla and A. Osipov,
*On regular κ-bounded spaces admitting only constant continuous mappings into T₁ spaces of
pseudo-character ≤ κ* (arXiv:1912.10423, preprint), in the case `κ = ω`:

* `OmegaBounded X`: the closure of every countable set is compact;
* `TotallyCountablyNormal X`: a closed set contained in the closure of a countable set has, inside
  every open set containing it, an open neighbourhood whose closure is still inside.

`OmegaBounded X` unfolds to the formula `∀ s : Set X, s.Countable → IsCompact (closure s)` used
unnamed in `TopologyByExample.Theorems.OmegaBounded`; it is named here only for brevity.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.BardylaOsipov

/-- A space is `ω`-bounded if the closure of every countable set is compact. -/
def OmegaBounded (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ s : Set X, s.Countable → IsCompact (closure s)

/-- A space is totally countably normal if every closed set `F` lying in the closure of a
countable set has, inside every open set `U ⊇ F`, an open neighbourhood whose closure lies in
`U`. -/
def TotallyCountablyNormal (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ C : Set X, C.Countable → ∀ F : Set X, IsClosed F → F ⊆ closure C →
    ∀ U : Set X, IsOpen U → F ⊆ U → ∃ V : Set X, IsOpen V ∧ F ⊆ V ∧ closure V ⊆ U

end TopologyByExample.BardylaOsipov

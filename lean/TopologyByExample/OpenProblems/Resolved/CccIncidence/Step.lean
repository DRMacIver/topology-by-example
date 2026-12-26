/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Expansion

/-!
# The space step of the iteration

We state the hypothesis on a family of basic sets directly. The two
local conditions on the base suffice for the shrinking and isolation
arguments. Neither a code for the topology of arbitrary unions nor a
bound on the size of the base is required.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- A basic space on the first uncountable ordinal for the simultaneous
forcing of Eisworth, Nyikos and Shelah. -/
structure BasicSpace (V : Set ZFSet.{u}) [TransitiveModel V] (D : ZFSet.{u}) : Prop where
  /-- Each basic set is a set of points. -/
  subset : ∀ U ∈ D, U ⊆ aleph1In V
  /-- Intersections can be refined locally. -/
  refine : ∀ U ∈ D, ∀ W ∈ D, ∀ x ∈ U, x ∈ W → ∃ B ∈ D, x ∈ B ∧ B ⊆ U ∧ B ⊆ W
  /-- Each point has a basic neighbourhood whose closure is in a basic set. -/
  shrink : ∀ x ∈ aleph1In V, ∃ U ∈ D, x ∈ U ∧ ∃ W ∈ D,
    ∀ y ∈ aleph1In V, y ∉ W → ∃ B ∈ D, y ∈ B ∧ ∀ z ∈ B, z ∉ U
  /-- No finite subfamily covers the space. -/
  noncompact : ∀ a ∈ b3FinSubsetsIn V D, ∃ y ∈ aleph1In V, ∀ U ∈ a, y ∉ U
  /-- Sequential compactness with convergent neighbourhoods. -/
  selection : Selection V D

/-- An unbounded discrete set of points, isolated using the old base. -/
def Isolated (κ D B : ZFSet.{u}) : Prop :=
  B ⊆ κ ∧ (∀ α ∈ κ, ∃ x ∈ B, α ∈ x) ∧ ∀ x ∈ B, ∃ U ∈ D, x ∈ U ∧ ∀ y ∈ B, y ∈ U → x = y

/-- One order simultaneously adds uncountable discrete sets for all basic spaces
in a model of CH. -/
def SpaceStep (M : CTM.{u}) (Q : ForcingPoset M.carrier) : Prop :=
  CHIn M.carrier → ∀ D ∈ M.carrier, BasicSpace M.carrier D →
    ∀ G (hg : IsGeneric Q G), ∃ B ∈ (M.extend _ hg).carrier, Isolated (aleph1In M.carrier) D B

end TopologyByExample.Forcing.ENS

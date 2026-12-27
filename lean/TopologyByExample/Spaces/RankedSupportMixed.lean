/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedIdealDiagonal
public import TopologyByExample.Spaces.RankedIdealRing
public import TopologyByExample.Theorems.DowkerTransfers
public import TopologyByExample.Theorems.OmegaLindelofPowers

/-!
# Countable products of the two ranked support spaces

The countable product theorem applies to either choice of rule at
each coordinate. Regrouping the factors covers all finite powers too.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.RankedSupports

/-- At a coordinate use one bound for the support, or a finite union of
pieces with separate bounds. -/
def rule (b : Bool) := if b then RankedIdeal.Valid else Valid

/-- Both admission rules accept finite supports over earlier admitted labels. -/
theorem rich_rule (b : Bool) : Rich (rule b) := by
  cases b
  · exact rich
  exact RankedIdeal.rich

/-- Neither rule gives the D-property. -/
theorem not_d_rule (b : Bool) : ¬ VanDouwenDSpace ↥(rows (rule b)) := by
  cases b
  · exact not_vanDouwenDSpace
  exact RankedIdeal.not_vanDouwenDSpace

variable {J : Type}

/-- A possibly mixed product of the two spaces. -/
abbrev Mixed (k : J → Bool) := ∀ j, ↥(rows (rule (k j)))

namespace Mixed

variable (k : J → Bool)

/-- Use the empty support at every coordinate. -/
def origin : Mixed k := fun j ↦ ⟨_, (rich_rule (k j)).empty_mem⟩

/-- A tuple of empty supports is always present. -/
theorem nonempty : Nonempty (Mixed k) := ⟨origin k⟩

/-- Even when the admission rules vary, every countable product is Lindelöf. -/
theorem lindelof [Countable J] : LindelofSpace (Mixed k) :=
  Power.lindelof (fun j ↦ rule (k j)) fun j ↦ (rich_rule (k j)).toRules

/-- Reindexing identifies a finite power of the product with another such product. -/
theorem omega [Countable J] : CoverGames.CountableSubcover .omega (Mixed k) := by
  apply CoverGames.countableSubcover_omega_iff_lindelof_fin.mpr
  intro n
  let r (i : Fin n × J) := k i.2
  have := lindelof r
  let e : Mixed r ≃ₜ (Fin n → Mixed k) := {
    toFun := fun x i j ↦ x (i, j)
    invFun := fun y p ↦ y p.1 p.2
    left_inv := fun _ ↦ rfl
    right_inv := fun _ ↦ rfl
    continuous_toFun := continuous_pi fun i ↦ continuous_pi fun j ↦ continuous_apply (i, j)
    continuous_invFun := continuous_pi fun p ↦ (continuous_apply p.2).comp (continuous_apply p.1)
  }
  exact e.symm.isClosedEmbedding.LindelofSpace

open Classical in
/-- Fixing the other coordinates to empty supports gives a closed copy of each factor. -/
theorem factor (j : J) :
    IsClosedEmbedding (Function.update (origin k) j) :=
  Function.LeftInverse.isClosedEmbedding (f := fun x : Mixed k ↦ x j)
    (fun _ ↦ Function.update_self _ _ _) (continuous_apply j)
    (continuous_const.update j continuous_id)

/-- The closed copy of any one factor rules out the D-property. -/
theorem not_d [Nonempty J] : ¬ VanDouwenDSpace (Mixed k) := by
  obtain ⟨j⟩ := ‹Nonempty J›
  exact fun h ↦ not_d_rule (k j) (h.of_closedEmbedding (factor k j))

end Mixed

end TopologyByExample.RankedSupports

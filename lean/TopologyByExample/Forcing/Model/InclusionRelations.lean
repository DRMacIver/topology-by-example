/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Inclusion as a relation on a set

For a set `S`, the relation `inclusionOn S` consists of the pairs of members of `S` of which the
first is contained in the second, and `strictInclusionOn S` of those whose members are also
different. Both relations belong to each transitive model which contains `S`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S x y : ZFSet.{u}}

/-- The pairs of members of `S` of which the first is contained in the second. -/
def inclusionOn (S : ZFSet.{u}) : ZFSet.{u} := ZFSet.pairSep (fun x y ↦ x ⊆ y) S S

theorem pair_mem_inclusionOn : ZFSet.pair x y ∈ inclusionOn S ↔ x ∈ S ∧ y ∈ S ∧ x ⊆ y :=
  pair_mem_pairSep

theorem inclusionOn_mem (hS : S ∈ V) : inclusionOn S ∈ V :=
  TransitiveModel.pairSep_mem (by zfdef) hS hS

/-- The pairs of members of `S` of which the first is strictly contained in the second. -/
def strictInclusionOn (S : ZFSet.{u}) : ZFSet.{u} := ZFSet.pairSep (fun x y ↦ x ⊆ y ∧ x ≠ y) S S

theorem pair_mem_strictInclusionOn :
    ZFSet.pair x y ∈ strictInclusionOn S ↔ x ∈ S ∧ y ∈ S ∧ x ⊆ y ∧ x ≠ y :=
  pair_mem_pairSep

theorem strictInclusionOn_mem (hS : S ∈ V) : strictInclusionOn S ∈ V :=
  TransitiveModel.pairSep_mem (by zfdef) hS hS

end TopologyByExample.Forcing

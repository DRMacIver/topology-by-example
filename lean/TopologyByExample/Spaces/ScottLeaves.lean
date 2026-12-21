/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScottBasis
public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.PrivateCompactOpen
import TopologyByExample.Theorems.PrivateLimits
import TopologyByExample.Theorems.PrivateHomotopy
import TopologyByExample.Theorems.RightOrderTopologies

/-!
# Private leaves on the integer Scott chain

The original chain has linearly ordered ultrafilter limits and a generic
greatest point. The private extension inherits directed limits and the
homotopy type of the chain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Topology.WithUpper

namespace TopologyByExample.ScottLeaves

open PrivateExtension

/-- Tails with a least point and singleton leaves suffice to test inverse evaluation. -/
theorem compactOpen : CompactOpenHomeoGroup (PrivateExtension IntegerScott) := by
  have := IntegerScott.locallyCompact
  exact compactOpen_of_principal_basis IntegerScott.principal_basis

/-- Of two ultrafilter limits on the chain, the larger specialises to both.
Directedness of limits passes to the private extension. -/
theorem coherent : CoherentSpace (PrivateExtension IntegerScott) := by
  refine coherentSpace_of_directed_limits (PrivateExtension.directed_limits ?_)
  intro f x y hx hy
  rcases le_total x y with h | h
  · exact ⟨y, hy, IsUpper.specializes_iff.mpr h, specializes_rfl⟩
  exact ⟨x, hx, specializes_rfl, IsUpper.specializes_iff.mpr h⟩

private theorem top_spec (x : IntegerScott) : toUpper (⊤ : WithTop ℤ) ⤳ x :=
  IsUpper.specializes_iff.mpr (show ofUpper x ≤ (⊤ : WithTop ℤ) from le_top)

/-- A continuous real-valued function takes the same value at each leaf,
its original point and the top of the chain. -/
theorem strong : StronglyConnectedSpace (PrivateExtension IntegerScott) := by
  constructor
  intro f
  have same (z : PrivateExtension IntegerScott) : f z = f (base (toUpper (⊤ : WithTop ℤ))) := by
    have hz : z ⤳ base (proj z) :=
      specializes_iff_forall_open.mpr fun _ ho h ↦ expand_subset ho h
    have ht := (top_spec (proj z)).map embedding.continuous
    exact (hz.map f.continuous).eq.trans (ht.map f.continuous).eq.symm
  exact fun z w ↦ (same z).trans (same w).symm

/-- The chain contracts to the greatest point, and the private extension
is homotopy equivalent to the chain. -/
theorem contractible : ContractibleSpace (PrivateExtension IntegerScott) := by
  have : ContractibleSpace IntegerScott :=
    SpecializationContractions.contractible_of_extremum _ (Or.inr top_spec)
  exact PrivateExtension.contractible_iff.mpr this

end TopologyByExample.ScottLeaves

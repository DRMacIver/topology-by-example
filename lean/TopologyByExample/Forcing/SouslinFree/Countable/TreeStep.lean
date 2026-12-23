/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinFree.Countable.Requirements
public import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Forcing with a Souslin tree is row preserving

A Souslin tree adds no sets of natural numbers, so its nodes settle every table.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RowHitting

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S : ZFSet.{u}}

/-- Forcing with a Souslin tree is row preserving. -/
theorem rowPreserving_souslinTree (hS : S ∈ V) (hT : IsBinarySouslinTreeIn V S) :
    RowPreserving V (b3SouslinTreePoset S hS hT) := by
  refine rowPreserving_of_settles
    (isProperIn_of_hasCCC _ (b3SouslinTreePoset_hasCCC S hS hT)) fun D hD x hx ↦ ?_
  have hle (s t : ZFSet.{u}) := b3SouslinTreePoset_le_iff hS hT (s := s) (t := t)
  have hP : Definable2 V (fun i x ↦ ∃ a ∈ S, a ⊆ x ∧ ZFSet.pair a i ∈ D) :=
    DefinablePred.bex_const trans hS ((PureDelta0.subset 0 2).toDefinablePred.and
      (Delta0Pred.pair_mem_const trans nonempty hD 0 1).toDefinable)
  obtain ⟨y, hy, hxy, h⟩ := hT.exists_settling hS omega_mem isCountableIn_omega hP
    (fun _ _ _ _ _ _ hyz ⟨a, ha, hay, h⟩ ↦ ⟨a, ha, fun _ hz ↦ hyz (hay hz), h⟩) hx
  refine ⟨y, (hle _ _).mpr ⟨hy, hx, hxy⟩, fun i hi ↦ ?_⟩
  rcases h i hi with ⟨a, ha, hay, h⟩ | h
  · exact .inl ⟨a, ha, (hle _ _).mpr ⟨hy, ha, hay⟩, h⟩
  exact .inr fun a ha hay had ↦ h a ha ((hle _ _).mp hay).2.2 ⟨a, ha, fun _ h ↦ h, had⟩

end TopologyByExample.Forcing.RowHitting

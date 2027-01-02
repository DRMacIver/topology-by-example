/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.InModel
public import TopologyByExample.Forcing.Internal.Basic
public import TopologyByExample.Forcing.FormulaMeta.Derive

/-!
# The subspace topology as a uniform term

The term used in statements about all subspaces is also the topology
field of the bundled subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

/-- Restrict each open set to the new carrier. -/
def subspaceOpens (M : Set ZFSet.{u}) [TransitiveZF M] (τ Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun W ↦ ∃ U ∈ τ, W = U ∩ Y) (powersetIn M Y)

derive_zf subspaceOpens

/-- Every subspace topology belongs to the model. -/
theorem subspaceOpens_mem {M : Set ZFSet.{u}} [TransitiveZF M] {τ Y : ZFSet.{u}}
    (ht : τ ∈ M) (hy : Y ∈ M) : subspaceOpens M τ Y ∈ M := by in_model

/-- The members of the topology are exactly the traces. -/
theorem mem_subspaceOpens {M : Set ZFSet.{u}} [TransitiveZF M] {τ Y V : ZFSet.{u}}
    (ht : τ ∈ M) (hy : Y ∈ M) : V ∈ subspaceOpens M τ Y ↔ ∃ U ∈ τ, V = U ∩ Y := by
  refine ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨?_, h⟩⟩
  obtain ⟨U, hu, rfl⟩ := h
  exact (mem_powersetIn hy).mpr
    ⟨inter_mem (trans ht hu) hy, fun _ hx ↦ (ZFSet.mem_inter.mp hx).2⟩

end TopologyByExample.Forcing.Internal

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CpBoolExamples
public import TopologyByExample.Spaces.PolSpace
public import TopologyByExample.Theorems.KnasterQuotient

/-!
# Two base spaces of graphs and quotient fans

The graphs over a space and the quotient fans labelled by a space need a base space with at least
two points. We record this for Pol's space and for the Boolean functions on the Cantor set. The
quotient fan over a nonempty space is nonempty.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

instance Pol.nontrivial : Nontrivial Pol.Space := by
  refine ⟨⟨fun _ ↦ Ordinal.ToType.mk ⟨0, Ordinal.omega_pos 1⟩⟩,
    ⟨fun _ ↦ Ordinal.ToType.mk ⟨1, Ordinal.one_lt_omega0.trans_le (Ordinal.omega0_le_omega 1)⟩⟩,
    fun h ↦ ?_⟩
  have := congrFun (congrArg Pol.Space.coord h) 0
  simp at this

instance nontrivial_cpBoolCantor : Nontrivial (PointwiseFunctionSpace (ℕ → Bool) Bool) :=
  ⟨⟨fun _ ↦ false, continuous_const⟩, ⟨fun _ ↦ true, continuous_const⟩, fun h ↦ by
    simpa using congrArg (fun f ↦ f.toContinuousMap fun _ ↦ false) h⟩

instance KnasterQuotient.nonempty_space {X : Type*} [Nonempty X] : Nonempty (Space X) :=
  .map (fun x ↦ Collapse.mk (fibre X) (x, KnasterDowkerBouquet.kBase)) inferInstance

end TopologyByExample

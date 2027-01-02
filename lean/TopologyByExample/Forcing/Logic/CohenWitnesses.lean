/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.CohenRow
public import TopologyByExample.Forcing.Logic.RowWitnesses

/-!
# Counterexamples to J and Hp together

Use the ordinary name for ω. The two carriers and their topologies
are obtained at one condition with that same name for ω. No maximal
principle or choice of representatives is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula


open MembershipModel MembershipModel.Topology Internal

namespace BinaryCohen

theorem counterexamples (p : Condition) :
    order.DenseBelow p fun q => ∃ X τ Y σ,
      J.Counterexample.forcing system.model q omega X τ ∧
      Hp.Counterexample.forcing system.model q omega Y σ := by
  have hw : Naturals.forcing system.model p omega := ground.omega (system.extensional p)
  have h := (row p).showRowAt hw ((system.closed.zermelo p).canFind_of_no_F (by decide))
  apply h.map
  intro q _ seen
  obtain ⟨X, τ, hx⟩ := seen.no .J
  obtain ⟨Y, σ, hy⟩ := seen.no .Hp
  exact ⟨X, τ, Y, σ, hx, hy⟩

end BinaryCohen

end TopologyByExample.Forcing

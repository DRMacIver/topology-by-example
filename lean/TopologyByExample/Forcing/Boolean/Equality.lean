/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Poset.Basic

/-!
# Equality of coded orders

Both criteria give equality of the whole forcing data, so that the same
generic can be used under either description.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q : ForcingPoset M}

theorem ext_fields (hp : P.P = Q.P) (hl : P.le = Q.le) (ho : P.one = Q.one) : P = Q := by
  cases P
  cases Q
  exact ForcingPoset.mk.injEq .. |>.mpr ⟨hp, hl, ho⟩

theorem ext_le (hp : P.P = Q.P) (ho : P.one = Q.one)
    (he : ∀ x y, P.Le x y ↔ Q.Le x y) : P = Q := by
  refine ext_fields hp ?_ ho
  ext z
  constructor
  · intro hz
    obtain ⟨x, _, y, _, rfl⟩ := ZFSet.mem_prod.mp (P.le_subset hz)
    exact (he x y).mp hz
  · intro hz
    obtain ⟨x, _, y, _, rfl⟩ := ZFSet.mem_prod.mp (Q.le_subset hz)
    exact (he x y).mpr hz

end ForcingPoset

end TopologyByExample.Forcing

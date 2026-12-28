/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Pure

/-!
# Common lower bounds in a relation

Two members of a set `W` meet in a relation `R` on `W` if they have a common lower bound in `W`.
This is compatibility of conditions, stated for a poset which is given by its underlying set and its
order relation. It is a bounded formula.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- Two conditions have a common lower bound for the relation `R` on `W`. -/
@[expose] def Meets (W R κ ζ : ZFSet.{u}) : Prop :=
  ∃ ρ ∈ W, ZFSet.pair ρ κ ∈ R ∧ ZFSet.pair ρ ζ ∈ R

/-- The existence of a common lower bound is a bounded formula. -/
theorem pureDelta0_meets (W R κ ζ : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Meets (ρ W) (ρ R) (ρ κ) (ρ ζ)) :=
  PureDelta0.bex W ((PureDelta0.pair_mem 0 (κ + 1) (R + 1)).and
    (PureDelta0.pair_mem 0 (ζ + 1) (R + 1)))

end TopologyByExample.Forcing

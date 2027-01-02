/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MengerDiagonal
public import TopologyByExample.Forcing.Principles.Miller
public import TopologyByExample.Forcing.SmallSplitting.Dominating
public import TopologyByExample.Forcing.SmallSplitting.Reaping
import TopologyByExample.Forcing.Internal.Reals.ReapingBounds
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Constraints on Menger productivity

When the dominating number is at most ℵ₂, productivity requires the small reaping
family in the first Miller principle. At any continuum, it rules out equality of
the reaping number and the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Mp

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A bound on the continuum is also a bound on the dominating number. -/
theorem dominating_of_bound (hc : HasInjectionIn M (powersetIn M ZFSet.omega) (aleph2In M)) :
    DominatingNumberLeAleph2In M :=
  DominatingLe.of_injection (hasInjectionIn_trans omegaFunsIn_mem (powersetIn_mem omega_mem)
    aleph2In_mem rnd_hasInjectionIn_omegaFunsIn_powerset hc)

/-- Productivity and a dominating family of size at most ℵ₂ give a reaping
family of size at most ℵ₁ in the same model. -/
theorem reaping_of_dominating (h : Mp M) (hd : DominatingNumberLeAleph2In M) :
    MillerReapingIn M := by
  by_contra hr
  refine not_of_dominatingLeReaping (fun B hB hb ↦ ?_) h
  exact (show DominatingLe M (aleph2In M) from hd).mono aleph2In_mem hB
    (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hB aleph1In_mem fun hs ↦ hr ⟨B, hB, hs, hb⟩)

/-- At continuum at most ℵ₂ the absence of a reaping family of size ℵ₁ suffices
for the failure of Menger productivity. -/
theorem not_of_not_reaping (hr : ¬ MillerReapingIn M)
    (hc : HasInjectionIn M (powersetIn M ZFSet.omega) (aleph2In M)) : ¬ Mp M :=
  fun h ↦ hr (reaping_of_dominating h (dominating_of_bound hc))

/-- At continuum ℵ₂, productivity requires Miller reaping. -/
theorem reaping (h : Mp M) (hc : ContinuumEqAleph2In M) : MillerReapingIn M :=
  reaping_of_dominating h (dominating_of_bound hc.2)

/-- When the reaping number is the continuum, productivity fails. -/
theorem not_of_reapingNumberEqContinuumIn (hr : ReapingNumberEqContinuumIn M) : ¬ Mp M := by
  apply not_of_dominatingLeReaping
  intro B hB hb
  have hi := (hr B hB hb.1).resolve_right hb.no_splitter
  exact .of_injection (hasInjectionIn_trans omegaFunsIn_mem (powersetIn_mem omega_mem)
    hB rnd_hasInjectionIn_omegaFunsIn_powerset hi)

assert_standard_axioms reaping_of_dominating
assert_standard_axioms not_of_reapingNumberEqContinuumIn

end TopologyByExample.Forcing.Internal.Mp

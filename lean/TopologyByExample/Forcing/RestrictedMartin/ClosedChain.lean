/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Boolean.Lift
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Preservation.ClosedCCC

/-!
# Countably closed forcing keeps posets of the ground model ccc

The forms of `ClosedBelow.bound` and `IsCountablyClosedIn.lift_hasCCC` used for restricted
Martin's axiom.

* `IsCountablyClosedIn.exists_lower_bound`: decreasing sequences of countable length have lower
  bounds.
* `IsCountablyClosedIn.hasCCC_lift`: a ccc poset of the ground model is ccc in the extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
The consolidation of countable closure was written by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing

section Bound

variable {M : Set ZFSet.{u}} [TransitiveModel M] {Q : ForcingPoset M} {δ c q₀ : ZFSet.{u}}

/-- A decreasing sequence of conditions indexed by a countable ordinal, below a condition `q₀`,
has a lower bound below `q₀`. -/
theorem IsCountablyClosedIn.exists_lower_bound (hQ : IsCountablyClosedIn M Q) (hδ : δ ∈ aleph1In M)
    (hc : c ∈ M) (hcf : ZFSet.IsFunc δ Q.P c) (hq₀ : q₀ ∈ Q.P)
    (h0 : ∀ η ∈ δ, Q.Le (apply c η) q₀)
    (hd : ∀ ζ ∈ δ, ∀ η ∈ ζ, Q.Le (apply c ζ) (apply c η)) :
    ∃ q, Q.Le q q₀ ∧ ∀ η ∈ δ, Q.Le q (apply c η) := by
  obtain ⟨q, -, hq, hb⟩ := hQ.closedBelow.bound hδ hq₀ hc hcf ⟨h0, hd⟩
  exact ⟨q, hq, hb⟩

end Bound

/-- **Countably closed forcing keeps ccc posets of the ground model ccc.** -/
theorem IsCountablyClosedIn.hasCCC_lift {M : CTM.{u}} {Q : ForcingPoset M.carrier}
    (hQ : IsCountablyClosedIn M.carrier Q) {H : Set ZFSet.{u}} (hH : IsGeneric Q H)
    {P : ForcingPoset M.carrier} (hP : HasCCC M.carrier P) :
    HasCCC (M.extend Q hH).carrier (P.lift (subset_genericExtension Q hH.one_mem)) :=
  hQ.lift_hasCCC hP hH

end TopologyByExample.Forcing

/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.DiscreteFree
public import TopologyByExample.Forcing.Internal.Compacta.Jones
public import TopologyByExample.Forcing.Combinatorics.AxiomsCardinal

/-!
# The strict power gap implies property J

If a compact Hausdorff space fails countable tightness, it contains a free
sequence of length ω₁. In a separable completely normal space this would
inject the power set of ω₁ into the power set of ω.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A free sequence in a separable completely normal space codes every set of
countable ordinals by a real in the model. -/
theorem FreeSequence.power {S : Space M} (p : FreeSequence S)
    (hs : Separable M S.carrier S.opens) (hn : CompletelyNormal M S.carrier S.opens) :
    PowerAleph1EqContinuumIn M := by
  obtain ⟨D, hd, hcnt, ha⟩ := hs
  exact p.isolatedFamily.small_power hn (S.part hd) hcnt fun _ _ x hx _ ↦ ha x hx

/-- Internal form of the implication from X to J. -/
theorem J_of_large_power (hp : ¬ PowerAleph1EqContinuumIn M) : J M := by
  refine ForSpaces.iff_forall.mpr fun S hc hh hs hn ↦ ?_
  by_contra ht
  obtain ⟨p⟩ := freeSequence_of_not_countablyTight (S := S) hc hh ht
  exact hp (p.power hs hn)

end TopologyByExample.Forcing.Internal

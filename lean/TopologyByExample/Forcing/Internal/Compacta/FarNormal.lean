/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.SeparatedFree
public import TopologyByExample.Forcing.Combinatorics.AxiomsCardinal
public import TopologyByExample.Forcing.Internal.Compacta.Jones

/-!
# Complete normality and free sequences of pairs

Record a chosen half of a separation by the set of integer rows it contains.
A cut belongs to the chosen set exactly when some point realizing it is in
the closure of these rows. Thus the power set of the first uncountable ordinal
injects into the reals of the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M}
    {d : S.Sequence}

/-- Every set of cuts is coded by a set of integers in a completely normal space. -/
theorem FreePairs.power (p : FreePairs d) (hc : Compact M S.carrier S.opens)
    (hn : CompletelyNormal M S.carrier S.opens) : PowerAleph1EqContinuumIn M := by
  refine (p.isolatedFamily hc).small_power hn d.range d.countable_range ?_
  intro η hη x _ h
  change RealizesCut M S.opens d.graph p.left p.right η x at h
  have hs := ((mem_powersetIn omega_mem).mp (apply_mem_codomain p.right_func hη)).2
  exact ((h η hη).1 subset_rfl).adherent fun _ h ↦ d.mem_range (hs h)

/-- The internal free-sequence principle and a strict power gap suffice for B. -/
theorem B_of_freeSequences_of_large_power (hs : SplittingFarHasFreeSequenceIn M)
    (hp : ¬ PowerAleph1EqContinuumIn M) : B M := by
  refine ForSpaces.iff_forall.mpr fun S hc hh hn ↦ Space.seqCompact_iff.mpr fun d ↦ ?_
  by_contra h
  obtain ⟨p⟩ := d.freePairs hs hc hh h
  exact hp (p.power hc hn)

end TopologyByExample.Forcing.Internal

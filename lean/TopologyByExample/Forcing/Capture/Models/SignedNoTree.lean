/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Stages.AllCuts
public import TopologyByExample.Forcing.Capture.Signs.Stages.ConeStep
public import TopologyByExample.Forcing.Capture.Signs.Stages.FanStep
public import TopologyByExample.Forcing.Capture.Signs.Stages.TreeStep

/-!
# A Q-set, a small splitting number and no Souslin tree

The iteration which codes the subsets of a set of reals and handles trees one at a time
can use different ultrafilters at the nodes of its fans. A matrix of signs from the ground
model then splits every infinite set of the final model, so the splitting number is `ℵ₁`.

## Main results

* `CaptureWide.ColumnSetup.splitCuts`: the signs split at every cut of the iteration.
* `UniverseProfile.realised_signed_qset_noTree`: some countable transitive model has
  `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and `2 ^ ℵ₁ = 𝔠`, an uncountable Q-set, an uncountable strong
  measure zero set and no Souslin tree. The construction makes `𝔠 = ℵ₂`, which the
  statement does not include.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel Elementary CaptureFrame CaptureSmall CaptureIteration CaptureTraces
open CapturePatterns CaptureIteration.Plan GuidedIter

variable {M : CTM.{u}}

/-- The signs chosen in the ground model split every infinite set at every cut of the iteration. -/
theorem ColumnSetup.splitCuts (c : ColumnSetup M) :
    SplitCuts M c.requirement (rows M) c.input c.X c.signs :=
  splitCuts_of_steps c (signedKind c)
    (fun h hw he hin hi' hsub hi ↦ .orElse (fan_solves h hw he hin hi' hsub hi)
      (.orElse (cone_solves h hw he hin hi' hsub hi) (tree_solves h he hin hi' hsub hi)))
    fun hj _ s he _ hi J ↦ exists_named_signed (hj := hj) s he hi J

end TopologyByExample.Forcing.CaptureWide

namespace TopologyByExample.Forcing.UniverseProfile
open TransitiveModel CaptureWide

/-- Over any ground with diamond and small power at the first uncountable ordinal, two
forcing steps give the Q-set profile with small splitting number and no Souslin tree. -/
theorem history_signed_qset_noTree {M : CTM.{u}} (hd : DiamondIn M.carrier)
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier)) :
    ∃ N : CTM.{u}, (withQSet true true true false true false false true).Holds N.carrier ∧
      Nonempty (CTM.History M N) := by
  obtain ⟨c⟩ := ColumnSetup.prepare hd hp
  exact c.history c.splitCuts

/-- The Q-set profile with small splitting number, large bounding number and no Souslin tree. -/
theorem realised_signed_qset_noTree :
    (withQSet true true true false true false false true).Realised.{u} := by
  obtain ⟨M, -, hg, -, hd⟩ := exists_ctm_constructible.{u}
  obtain ⟨N, h, -⟩ := history_signed_qset_noTree hd
    (hg _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)
  exact ⟨N, h⟩

end TopologyByExample.Forcing.UniverseProfile

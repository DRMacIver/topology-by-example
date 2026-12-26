/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.InaccessibleSyntax
public import TopologyByExample.OpenProblems.Resolved.InaccessibleFaithful
public import TopologyByExample.Axioms.Independence.PFA

/-!
# Consistently, Scheepers's cardinal `𝔧` is a different cardinal

Relative to a supercompact cardinal it is consistent that the least cellularity of a compact
extremally disconnected space on which the first player has no winning strategy in `G₁(𝒦, 𝒟)` is
neither the covering number of the meagre ideal nor the uniformity of the strong measure zero
ideal. In the extension of a model with a supercompact cardinal `κ` by `κ` Cohen reals, the
continuum `κ` is a regular limit cardinal equal to the covering number of the meagre ideal, and
then the cardinal is larger than the continuum.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.InaccessibleContinuum

open Forcing

/-- It is consistent relative to a supercompact cardinal that the continuum is a regular limit
cardinal and small families of functions on the natural numbers have a common match. -/
@[expose] noncomputable def regularLimitContinuumConsistent :
    ConsistentRelativeToSupercompact RegularLimitContinuum where
  sentence := exists_sentence.choose
  isSentence := exists_sentence.choose_spec.1
  faithful := (exists_sentence.choose_spec.2 Set.univ).trans faithful
  model M _ h := by
    obtain ⟨N, hN⟩ := exists_model M h
    exact ⟨N, (exists_sentence.choose_spec.2 N.carrier).mpr hN⟩

/-- If the continuum is a regular limit cardinal and small families of functions have a common
match, then Scheepers's cardinal is neither the covering number of the meagre ideal nor the
uniformity of the strong measure zero ideal. -/
theorem op1752_not_of_regularLimitContinuum (h : RegularLimitContinuum) :
    ¬ Opit2Ch01To17.ScheepersCardinalJEqualsCovMeagreOrUnifSmz :=
  ScheepersDenseGame.not_op1752 (inaccessibleCovering h)

end TopologyByExample.OpenProblems.Resolved.InaccessibleContinuum

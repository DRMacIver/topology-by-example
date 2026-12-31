/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerCompactSelection
public import TopologyByExample.Theorems.EventualIdeal
import Mathlib.Tactic.TypeStar

/-!
# Relative compact exhaustions by the P-ideal dichotomy and grouping

Under reaping and grouping the k-Rothberger selection principle gives
eventual selections. Thus the compact-finite subsets of a compactly
coherent space form a P-ideal, to which we can apply the dichotomy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.SelectionPrinciples

namespace TopologyByExample.CoverGames

universe u

/-- Reaping and grouping together with the P-ideal dichotomy on all types in a universe. -/
@[expose] def ReapingGroupingDichotomy : Prop :=
  MillerReaping ∧ MillerGrouping ∧ ∀ X : Type u, PIdealDichotomy X

variable {X : Type*} [TopologicalSpace X] [CompactlyCoherentSpace X]

/-- Reaping, grouping and the P-ideal dichotomy suffice for a Markov
winning strategy in the Menger game of a compactly coherent k-Rothberger space. -/
theorem markov_of_reaping_grouping_dichotomy (hr : MillerReaping) (hg : MillerGrouping)
    (pid : PIdealDichotomy X) (h : Wins .compact .one .sequence X) :
    Wins .point .fin .current X := by
  have : SigmaRelative X := (EventualCompactSelection.of_reaping_grouping hr hg h).sigmaRelative pid
  exact markov_of_sigmaRelative

/-- A compactly coherent k-Rothberger space is Markov Menger under the joint principle. -/
theorem ReapingGroupingDichotomy.markov {Y : Type u} [TopologicalSpace Y]
    [CompactlyCoherentSpace Y] (hd : ReapingGroupingDichotomy.{u})
    (h : Wins .compact .one .sequence Y) : Wins .point .fin .current Y :=
  markov_of_reaping_grouping_dichotomy hd.1 hd.2.1 (hd.2.2 Y) h

end TopologyByExample.CoverGames

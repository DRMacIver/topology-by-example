/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerCompactSelection
import TopologyByExample.Theorems.CoverPairs
import Mathlib.Tactic.TypeStar

/-!
# Star-finite refinements under the Miller principles

Under the Miller principles, the k-Rothberger property gives the eventual
compact selections used in the star-finite refinement argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CoverGames

open SelectionPrinciples TopologicalSpace

variable {X : Type*} [TopologicalSpace X] [CountablyParacompactSpace X]

/-- Eventual compact selections suffice for the star-finite refinement
argument, since they also give the required Lindelöf property. -/
theorem EventualCompactSelection.stronglyParacompact (h : EventualCompactSelection X)
    (ht : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X) : StronglyParacompactSpace X := by
  have : LindelofSpace X := menger_lindelof h.kMenger.point_finite
  exact stronglyParacompact_of_eventual_selections h ht

/-- Under the Miller principles, k-Rothberger gives star-finite refinements in
a countably paracompact compactly coherent space. -/
theorem stronglyParacompact_of_kOne_miller [CompactlyCoherentSpace X] (hm : MillerPrinciples)
    (h : Wins .compact .one .sequence X) : StronglyParacompactSpace X :=
  (EventualCompactSelection.of_miller hm h).stronglyParacompact (.inl inferInstance)

/-- The same conclusion holds under pseudoradiality. -/
theorem stronglyParacompact_of_pseudoradial_miller [RadialMore.Pseudo X] (hm : MillerPrinciples)
    (h : Wins .compact .one .sequence X) : StronglyParacompactSpace X :=
  (EventualCompactSelection.of_miller hm h).stronglyParacompact (.inr inferInstance)

end TopologyByExample.CoverGames

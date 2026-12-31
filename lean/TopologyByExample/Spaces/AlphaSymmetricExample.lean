/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSymmetricTest
public import TopologyByExample.Theorems.AlphaSymmetricSeparation
public import TopologyByExample.Spaces.PairAlphaSlice
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The labelled limit line

Attach a line of common limits to the countable space of a labelled almost-disjoint family.
The resulting symmetrizable Fréchet–Urysohn space is sober, has a countable network and
satisfies α₄ but fails α₃.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Alpha

/-- The only possible limit of an infinite set in the labelled space. -/
def Slice.origin : Slice.Point := (0 : ℕ)

/-- Failure of α₃ in the labelled space occurs at the origin. -/
theorem Slice.not_three_atOrigin : ¬AtPoint .three Slice.origin := by
  intro h
  apply Slice.not_three
  constructor
  intro x s hs hd
  by_cases hx : x = Slice.origin
  · subst x
    exact h s hs hd
  have ho : IsOpen {x} := fun hx' ↦ (hx (Eq.symm hx')).elim
  exact ((hs 0).2.1 (((hs 0).2.2 _ (ho.mem_nhds rfl)).of_sdiff (finite_singleton x))).elim

/-- Any set bearing label one gives a nontrivial converging set. -/
theorem Slice.infinite_origin : ∃ A : Set Slice.Point, A.Infinite ∧ Converges Slice.origin A := by
  have h := Slice.pair (m := 0) (n := 1) zero_ne_one
  obtain ⟨A, ha⟩ := h.many.nonempty
  exact ⟨A, h.infinite A ha, (Slice.converges_iff A).mpr (h.orthogonal A ha)⟩

namespace LabelledLine

/-- The space of a labelled family with a line of common limits. -/
abbrev Point := LimitLine Slice.origin

/-- The α₄ selection at zero in the labelled space suffices. -/
theorem four : Space .four Point := LimitLine.space_iff.mpr (Slice.four.out _)

/-- The same discrete traces still obstruct α₃. -/
theorem not_three : ¬Space .three Point := fun h ↦ Slice.not_three_atOrigin (LimitLine.atPoint h)

/-- The dense labelling yields symmetric balls. -/
theorem symmetrizable : Develop.Symmetrizable Point := LimitLine.symmetrizable

/-- The countable isolated part and the ordinary line supply a countable network. -/
theorem countableNetwork : CountableNetwork Point := LimitLine.countableNetwork

/-- Each closure point is reached by a sequence on one of the two sides. -/
theorem frechet : FrechetUrysohnSpace Point := LimitLine.frechet

/-- The line has a countable compact covering, and only countably many points lie outside. -/
theorem sigmaCompact : SigmaCompactSpace Point := LimitLine.sigmaCompact

/-- All irreducible sets are singletons. -/
theorem sober : SoberSpace Point := LimitLine.sober

/-- Deleting the countable isolated part and the rational points leaves the irrationals. -/
theorem countableDispersion : HasCountableDispersionSet Point := LimitLine.countableDispersion

/-- The line has a nonconstant path. -/
theorem not_totallyPathDisconnected : ¬TotallyPathDisconnectedSpace Point :=
  LimitLine.not_totallyPathDisconnected

/-- Adding countably many points preserves the cardinality of the line. -/
theorem cardinality : Cardinal.mk Point = Cardinal.continuum := LimitLine.cardinality

/-- The countable set of isolated points is dense. -/
theorem denseIsolated : DenseIsolatedPoints Point := by
  obtain ⟨_, hi, ha⟩ := Slice.infinite_origin
  exact LimitLine.denseIsolated hi ha

/-- The countable discrete copy of the labelled space is dense. -/
theorem separable : SeparableSpace Point := by
  obtain ⟨_, hi, ha⟩ := Slice.infinite_origin
  exact ⟨_, countable_range _, LimitLine.dense_pt hi ha⟩

/-- An infinite label gives a sequence of common limits. -/
theorem not_unique : ¬UniqueSequentialLimitsSpace Point := by
  obtain ⟨_, hi, ha⟩ := Slice.infinite_origin
  exact LimitLine.not_unique hi ha

/-- The two compact convergent sequences intersect in an infinite discrete set. -/
theorem not_coherent : ¬CoherentSpace Point := by
  obtain ⟨_, hi, ha⟩ := Slice.infinite_origin
  exact LimitLine.not_coherent hi ha

end LabelledLine

end TopologyByExample.Alpha

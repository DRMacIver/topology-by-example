/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DelayedRowsMatching
public import TopologyByExample.Spaces.DiamondRowsConsequences

/-!
# Countable powers of the delayed row space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.DelayedRows

open Tsaban DiamondRows

namespace Construction

/-- A choice of a run with support requests and delayed tests under CH. -/
def ofCH (h : Cardinal.continuum.{0} = ℵ₁) : Construction :=
  Classical.choice (exists_of_ch h)

variable (C : Construction)

/-- Its row set satisfies the matching hypothesis for countable powers. -/
def matched : MatchedRun := ⟨C.toRun, C.eventual.matching⟩

/-- Countable powers are hereditarily Lindelöf. -/
theorem power (J : Type) [Countable J] : HereditarilyLindelofSpace (J → C.Space) :=
  C.matched.power J

/-- The label assignment on the factor has no closed discrete kernel. -/
theorem not_vanDouwenDSpace : ¬ VanDouwenDSpace C.Space :=
  C.matched.not_vanDouwenDSpace

/-- Each nonempty power contains a closed copy of the non-D factor. -/
theorem not_d (J : Type) [Nonempty J] : ¬ VanDouwenDSpace (J → C.Space) :=
  C.matched.not_d J

/-- The countable powers are submetrizable. -/
theorem submetrizable (J : Type) [Countable J] : SubmetrizableSpace (J → C.Space) :=
  Matching.submetrizable C.matched.hasMatching J

/-- Every nonempty countable power has cardinality ℵ₁. -/
theorem cardinal (J : Type) [Nonempty J] [Countable J] : #(J → C.Space) = ℵ₁ := by
  rcases finite_or_infinite J with h | h
  · exact C.matched.card_finite J
  · exact (C.matched.card_infinite J).trans C.toRun.schedule.ch

/-- The two cardinalities agree by the requests in the schedule. -/
theorem continuum (J : Type) [Nonempty J] [Countable J] : #(J → C.Space) = 𝔠 :=
  (C.cardinal J).trans C.toRun.schedule.ch.symm

/-- Countable powers have disjoint clopen refinements of open covers. -/
theorem ultraparacompact (J : Type) [Countable J] : UltraparacompactSpace (J → C.Space) := by
  have := C.power J
  have := C.matched.zero J
  exact ultra_of_zero_lindelof

end Construction

end TopologyByExample.DelayedRows

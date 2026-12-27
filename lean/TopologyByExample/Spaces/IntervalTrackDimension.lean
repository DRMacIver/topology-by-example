/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IntervalTracks
public import TopologyByExample.Spaces.LinkedTracksDimension
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Analysis.Real.Cardinality

/-!
# Dimension and cardinality of linked interval tracks

The branch has only one nonisolated point. The general two-colour
bound and the decomposition into four discrete pieces apply.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter unitInterval Cardinal

namespace TopologyByExample.IntervalTracks

open SingleUltrafilter

/-- A refinement of order at most two. -/
theorem dimAtMostOne : DimAtMostOneSpace Space :=
  LinkedTracks.dimAtMostOne family (point (hyperfilter ℕ)) isOpen_singleton_of_ne

/-- Separate the roots, links and two kinds of vertices. -/
theorem countableDimensional : CountableDimensionalSpace Space :=
  LinkedTracks.countableDimensional family (point (hyperfilter ℕ)) isOpen_singleton_of_ne

/-- There are at most continuum many tracks and points. -/
theorem cardinality : #Space ≤ 𝔠 := by
  refine LinkedTracks.cardinality family aleph0_le_continuum mk_unitInterval.le ?_
    (mk_le_aleph0.trans aleph0_le_continuum)
  refine (mk_le_of_injective (show Function.Injective (fun f : Track ↦ (f : Branch → I))
    from fun _ _ h ↦ DFunLike.coe_injective h)).trans ?_
  rw [mk_arrow, lift_id, lift_id, mk_unitInterval]
  exact (power_le_power_left continuum_ne_zero mk_le_aleph0).trans_eq continuum_power_aleph0

end TopologyByExample.IntervalTracks

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarAnalytic
public import TopologyByExample.Spaces.CanjarCDH
public import TopologyByExample.Spaces.CanjarFast
public import TopologyByExample.Spaces.CanjarInfinite
public import TopologyByExample.Spaces.CanjarMenger
public import TopologyByExample.Spaces.CanjarPolarized
public import TopologyByExample.Spaces.CanjarProperties
public import TopologyByExample.Spaces.CanjarSingleton
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# Free ultrafilter powers with different covering properties

The continuum hypothesis supplies both a Menger ultrafilter and a rapid
P-point. The iterated cofinite filter supplies non-P-points in ZFC.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open ReznichenkoUltrafilter CoverGames Cardinal CardinalCharacteristics

/-- An ultrafilter on the natural numbers containing the cofinite filter. -/
abbrev Free := {p : Ultrafilter ℕ // p.toFilter ≤ cofinite}

/-- The continuum hypothesis suffices for a free Menger ultrafilter. -/
theorem menger_of_ch (h : continuum.{0} = ℵ₁) :
    ∃ p : Ultrafilter ℕ, p.toFilter ≤ cofinite ∧ Wins .point .fin .sequence (Space p) :=
  exists_menger (bounding_dominating_eq_of_ch h).2

/-- A free Menger ultrafilter under CH. -/
noncomputable def slow (h : continuum.{0} = ℵ₁) : Free :=
  ⟨(menger_of_ch h).choose, (menger_of_ch h).choose_spec.1⟩

theorem slow_menger (h : continuum.{0} = ℵ₁) :
    Wins .point .fin .sequence (Space (slow h).val) :=
  (menger_of_ch h).choose_spec.2

/-- A rapid free P-point under CH. -/
noncomputable def fast (h : continuum.{0} = ℵ₁) : Free :=
  ⟨(rapid_of_ch h).choose, (rapid_of_ch h).choose_spec.1⟩

theorem fast_rapid (h : continuum.{0} = ℵ₁) : Rapid (fast h).val :=
  (rapid_of_ch h).choose_spec.2.1

theorem fast_ppoint (h : continuum.{0} = ℵ₁) : PPoint (fast h).val :=
  (rapid_of_ch h).choose_spec.2.2

/-- An ultrafilter containing the iterated cofinite filter. -/
noncomputable def grid : Free :=
  ⟨exists_rowLarge.choose, exists_rowLarge.choose_spec.free⟩

theorem grid_large : RowLarge grid.val := exists_rowLarge.choose_spec

/-- Failure of Menger selection persists in every nonempty power by projection. -/
theorem not_menger_power {p : Ultrafilter ℕ} {J : Type} [Nonempty J]
    (h : ¬ Wins .point .fin .sequence (Space p)) :
    ¬ Wins .point .fin .sequence (Power p J) :=
  fun he ↦ h (of_power he)

/-- Non-P-points fail countable dense homogeneity in each nonempty countable power. -/
theorem not_cdh {p : Ultrafilter ℕ} {J : Type} [Countable J] [Nonempty J]
    (hp : p.toFilter ≤ cofinite) (h : ¬ PPoint p) :
    ¬ CountableDenseHomogeneousSpace (Power p J) :=
  fun he ↦ h ((cdh_iff hp).mp he)

end TopologyByExample.Canjar

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CompactNumberMaps
public import TopologyByExample.Cardinals.CoverDegreeMaps

/-!
# Coordinate retractions for the covering invariants

A point of one factor supplies a continuous section of the projection onto
the other. In a nonzero power there is always a diagonal section, even for
an empty base space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology

namespace TopologyByExample.Cardinals

open CoverGames

universe u

variable (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]

/-- Project onto the first factor and use the section determined by a point of the second. -/
theorem kLindelofDegree_le_prod_left [Nonempty Y] :
    kLindelofDegree X ≤ kLindelofDegree (X × Y) := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact kLindelofDegree_le_of_section continuous_fst
    (continuous_id.prodMk (continuous_const (y := y))) fun _ ↦ rfl

/-- Project onto the second factor and use the section determined by a point of the first. -/
theorem kLindelofDegree_le_prod_right [Nonempty X] :
    kLindelofDegree Y ≤ kLindelofDegree (X × Y) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact kLindelofDegree_le_of_section continuous_snd
    ((continuous_const (y := x)).prodMk continuous_id) fun _ ↦ rfl

/-- One nonempty factor suffices for the opposite ω-Lindelöf degree lower bound. -/
theorem omegaLindelofDegree_le_prod_left [Nonempty Y] :
    omegaLindelofDegree X ≤ omegaLindelofDegree (X × Y) :=
  omegaLindelofDegree_le_of_continuous_surjective continuous_fst Prod.fst_surjective

/-- The second projection is onto when the first factor is nonempty. -/
theorem omegaLindelofDegree_le_prod_right [Nonempty X] :
    omegaLindelofDegree Y ≤ omegaLindelofDegree (X × Y) :=
  omegaLindelofDegree_le_of_continuous_surjective continuous_snd Prod.snd_surjective

/-- The compact covering number of either projection is bounded by that of the domain. -/
theorem compactCoveringNumber_le_prod_left [Nonempty Y] :
    compactCoveringNumber X ≤ compactCoveringNumber (X × Y) :=
  compactCoveringNumber_le_of_continuous_surjective continuous_fst Prod.fst_surjective

/-- The second projection and the compact covering number. -/
theorem compactCoveringNumber_le_prod_right [Nonempty X] :
    compactCoveringNumber Y ≤ compactCoveringNumber (X × Y) :=
  compactCoveringNumber_le_of_continuous_surjective continuous_snd Prod.snd_surjective

/-- The section with fixed second coordinate lifts compact sets. -/
theorem compactCofinality_le_prod_left [Nonempty Y] :
    compactCofinality X ≤ compactCofinality (X × Y) := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact compactCofinality_le_of_section continuous_fst
    (continuous_id.prodMk (continuous_const (y := y))) fun _ ↦ rfl

/-- The section with fixed first coordinate lifts compact sets. -/
theorem compactCofinality_le_prod_right [Nonempty X] :
    compactCofinality Y ≤ compactCofinality (X × Y) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact compactCofinality_le_of_section continuous_snd
    ((continuous_const (y := x)).prodMk continuous_id) fun _ ↦ rfl

variable (I : Type) [Nonempty I]

/-- Any coordinate projection gives a bound for the compact covering number. -/
theorem compactCoveringNumber_le_power :
    compactCoveringNumber X ≤ compactCoveringNumber (I → X) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  exact compactCoveringNumber_le_of_continuous_surjective (continuous_apply i)
    fun x ↦ ⟨fun _ ↦ x, rfl⟩

/-- The diagonal section bounds compact cofinality. -/
theorem compactCofinality_le_power :
    compactCofinality X ≤ compactCofinality (I → X) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  exact compactCofinality_le_of_section (continuous_apply i)
    (g := fun x _ ↦ x) (continuous_pi fun _ ↦ continuous_id) fun _ ↦ rfl

/-- Any coordinate projection gives the ω-Lindelöf lower bound. -/
theorem omegaLindelofDegree_le_power :
    omegaLindelofDegree X ≤ omegaLindelofDegree (I → X) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  exact omegaLindelofDegree_le_of_continuous_surjective (continuous_apply i)
    fun x ↦ ⟨fun _ ↦ x, rfl⟩

/-- The diagonal section gives the k-Lindelöf lower bound. -/
theorem kLindelofDegree_le_power :
    kLindelofDegree X ≤ kLindelofDegree (I → X) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  exact kLindelofDegree_le_of_section (continuous_apply i)
    (g := fun x _ ↦ x) (continuous_pi fun _ ↦ continuous_id) fun _ ↦ rfl

end TopologyByExample.Cardinals

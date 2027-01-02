/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Colours
public import TopologyByExample.Theorems.BorelGaps.Complexity
public import TopologyByExample.Theorems.BorelGaps.Direct.Mixed
public import TopologyByExample.Theorems.BorelGaps.Direct.Separation
public import TopologyByExample.Theorems.BorelGaps.Pieces.Obstruction

/-!
# The classification of analytic mutual orthogonals

The common refinement argument first gives countable separation, then
excludes the closed obstruction to a direct sum decomposition. On a
countable ground set this characterises the families generated from
finite-set ideals by orthogonals, sums and changes of labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

open MeasureTheory Control

variable {X : Type} {I : Set (Set X)}

/-- The two-sided statement on continuous presentations. -/
theorem generated_of_codes [Countable X] {J : Bool → Set (Set X)}
    (ho : ∀ i, orth (J i) = J (!i))
    (hp : ∀ i, ∃ f : (ℕ → ℕ) → Set X, range f = J i ∧ ∀ x : X, IsClopen {a | x ∈ f a}) :
    Generated (J false) := by
  obtain ⟨p, hd⟩ := (Direct.countablySeparated_of_codes ho hp).exists_colours
  have he := colour_exact ho hd
  have hc := colour_cover (p := p) ho
  by_contra h
  obtain ⟨F, hf, hn, ha, hm⟩ := exists_closed_dense_colours_of_not_generated ho he hc h
  exact mixed_false ho he hd hp F hf hn hm (fun _ _ hz ↦ hz) (fun z hz ↦ hc z (ha hz))

/-- A bipolar family on a countable ground set is generated if it
and its orthogonal are both analytic. -/
theorem Bipolar.generated [Countable X] (h : Bipolar I)
    (ha : AnalyticSet (incidence I)) (hb : AnalyticSet (incidence (orth I))) : Generated I := by
  let J (i : Bool) := if i then orth I else I
  have ho : ∀ i, orth (J i) = J (!i) := by
    intro i
    cases i
    · rfl
    exact h
  apply generated_of_codes ho
  intro i
  cases i
  · exact presented_of_analytic ⟨∅, h.finite_mem finite_empty⟩ ha
  exact presented_of_analytic ⟨∅, (bipolar_orth I).finite_mem finite_empty⟩ hb

/-- Continuous presentations give countably many separators even
before restricting to countable ground sets. -/
theorem Bipolar.separated_of_analytic (h : Bipolar I)
    (ha : AnalyticSet (incidence I)) (hb : AnalyticSet (incidence (orth I))) :
    CountablySeparated I (orth I) := by
  let J (i : Bool) := if i then orth I else I
  have ho : ∀ i, orth (J i) = J (!i) := by
    intro i
    cases i
    · rfl
    exact h
  apply Direct.countablySeparated_of_codes ho
  intro i
  cases i
  · exact presented_of_analytic ⟨∅, h.finite_mem finite_empty⟩ ha
  exact presented_of_analytic ⟨∅, (bipolar_orth I).finite_mem finite_empty⟩ hb

/-- The Borel bound for both sides, stated measurably. -/
theorem Generated.borel [Countable X] (h : Generated I) :
    MeasurableSet (incidence I) ∧ MeasurableSet (incidence (orth I)) := by
  have hm {A : Set (X → Bool)} (ha : FSigmaDelta A) : MeasurableSet A := by
    obtain ⟨C, hc, rfl⟩ := ha.closed_representation
    exact MeasurableSet.iInter fun i ↦ MeasurableSet.iUnion fun j ↦ (hc i j).measurableSet
  exact ⟨hm h.bounds.1, hm h.bounds.2⟩

/-- Analyticity of both sides characterises the generated class among
families equal to their double orthogonals. -/
theorem generated_iff_analytic [Countable X] :
    Generated I ↔ Bipolar I ∧ AnalyticSet (incidence I) ∧ AnalyticSet (incidence (orth I)) := by
  have : PolishSpace (X → Bool) := {}
  exact ⟨fun h ↦ ⟨h.bipolar, h.borel.1.analyticSet, h.borel.2.analyticSet⟩,
    fun h ↦ h.1.generated h.2.1 h.2.2⟩

/-- The Borel version of the classification, also allowing finite ground sets. -/
theorem generated_iff_borel [Countable X] :
    Generated I ↔ Bipolar I ∧ MeasurableSet (incidence I) ∧
      MeasurableSet (incidence (orth I)) := by
  have : PolishSpace (X → Bool) := {}
  exact ⟨fun h ↦ ⟨h.bipolar, h.borel⟩,
    fun h ↦ h.1.generated h.2.1.analyticSet h.2.2.analyticSet⟩

end TopologyByExample.Alpha.Transversal.Separation

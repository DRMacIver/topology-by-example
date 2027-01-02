/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Optimal.Simultaneous
public import TopologyByExample.Theorems.Transversal.Optimal.Diagram
public import TopologyByExample.Theorems.Transversal.Hitting.Obstruction
public import TopologyByExample.Theorems.Transversal.Profile.Ten
public import TopologyByExample.Forcing.RowBounds.Joint
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Different row ideals and different joint spectra at the same cardinals

Both models have the same Cichoń diagram. In one, even a particular
tall Fσ ideal cannot be a cofinite row ideal. In the other, every
nested triple is optimally realisable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Forcing RowBounds RowGraphs

namespace Triple

/-- The fixed tall Fσ ideal can be realised as all three entries. -/
theorem UniversalOptimal.blocks (h : UniversalOptimal) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X),
      Ground x ∧ Optimal x occupancy occupancy occupancy := by
  have hw := occupancy_weakLaw
  exact h _ _ _ ⟨hw, hw, hw, Set.Subset.rfl, Set.Subset.rfl⟩

theorem not_universal_of_traces (h : SetTheory.CohenRowTraces.Hypothesis) :
    ¬ UniversalOptimal := by
  intro hu
  obtain ⟨X, _, x, -, ho⟩ := hu.blocks
  obtain ⟨s, hs, -, he, -⟩ := ho.displays
  exact (occupancy_no_rows h).2 X x s hs he

end Triple

namespace Transversal.Profile

open Triple

/-- Optimality for every triple supplies even the first gap. -/
theorem eleven_of_optimal (h : UniversalOptimal) :
    spectrum = allowed ∧ spectrum.card = 11 := by
  obtain ⟨X, _, _, -, hh, hn⟩ := h.first_gap
  have hc := eleven_iff.mpr fun he ↦ hn (he X hh)
  exact ⟨spectrum_eq_eleven hc, hc⟩

/-- Ten and eleven joint profiles at the same values throughout Cichoń's
diagram. Even display of the fixed block ideal differs between the two
cases. The consistency certificates concern the two hypotheses. -/
theorem same_diagram :
    (Nonempty (ConsistentWithZFC (SetTheory.CohenRowTraces.Hypothesis ∧
        meagreUniformityNumber = ℵ₁)) ∧
      ((SetTheory.CohenRowTraces.Hypothesis ∧ meagreUniformityNumber = ℵ₁) →
        Diagram ∧ ¬ UniversalOptimal ∧ spectrum = ten ∧ spectrum.card = 10 ∧
        ∀ (X : Type) [TopologicalSpace X] (x : X) (s : ℕ → Set X), Rows x s →
          rowIdeal .cofinite x s ≠ occupancy)) ∧
    (Nonempty (ConsistentWithZFC (RowBounds.Hypothesis ∧ meagreUniformityNumber = ℵ₁ ∧
        ℵ₁ < meagreCoveringNumber)) ∧
      ((RowBounds.Hypothesis ∧ meagreUniformityNumber = ℵ₁ ∧ ℵ₁ < meagreCoveringNumber) →
        Diagram ∧ UniversalOptimal ∧ spectrum = allowed ∧ spectrum.card = 11 ∧
        ∃ (X : Type) (_ : TopologicalSpace X) (x : X),
          Ground x ∧ Optimal x occupancy occupancy occupancy)) := by
  refine ⟨⟨negative_certificate, ?_⟩, ⟨with_category, ?_⟩⟩
  · rintro ⟨h, hu⟩
    obtain ⟨he, hn⟩ := ten_cohen h
    exact ⟨diagram h.continuum hu h.2.2, not_universal_of_traces h, he, hn,
      (occupancy_no_rows h).2⟩
  rintro ⟨h, hu, hv⟩
  have hh := universal_of_bounds h
  obtain ⟨he, hn⟩ := eleven_of_optimal hh
  exact ⟨diagram h.continuum_eq hu hv, hh, he, hn, hh.blocks⟩

assert_standard_axioms same_diagram

end Transversal.Profile

end TopologyByExample.Alpha

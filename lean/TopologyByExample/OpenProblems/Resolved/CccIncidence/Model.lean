/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Presentation
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Iteration
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Joint
import TopologyByExample.Forcing.LargePower.Ground

/-!
# A joint model of the incidence principle

Apply the countable support schedule and reflection theorem to the
uniform space forcing. The resulting principle combines the power gap,
large splitting number, the column dichotomy and discrete sets for the
specified incidence tables. This follows the iteration of Eisworth,
Nyikos and Shelah in *Gently killing S-spaces* with the expanded tests
used in the space step.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

/-- The model also has bounding number above ℵ₁. -/
theorem incidence_model_with_bounding : ∃ M : CTM.{u}, IncidenceTable.Holds M.carrier ∧
    ¬ BoundingNumberEqAleph1In M.carrier := by
  obtain ⟨M, hc, _, hp⟩ := exists_ctm_ch_large_power.{u}
  obtain ⟨D⟩ := Columns.ideal_presentation.{u}
  obtain ⟨E⟩ := space_presentation.{u}
  obtain ⟨S, A, hs, G, hg, h₂, hpow, hb, hsplit, _, h₁, h₃⟩ :=
    scheduled_model M hc hp D E (fun _ _ h ↦ h.1) (fun _ _ h ↦ h.1)
  have ht := Columns.dichotomy_of_limits hg hc hs fun α ha hl ↦ (h₁ α ha hl).2.2
  have hi := IncidenceTable.discrete_final hg hc hs
    (fun α ha hl ↦ (h₁ α ha hl).2.1) (fun α ha hl hz ↦ (h₃ α ha hl hz).2)
  exact ⟨M.extend _ hg, ⟨⟨hpow, hsplit, ht⟩, h₂, hi⟩, hb⟩

/-- A countable transitive model satisfying all the assertions together. -/
theorem incidence_model : ∃ M : CTM.{u}, IncidenceTable.Holds M.carrier := by
  obtain ⟨M, h, _⟩ := incidence_model_with_bounding.{u}
  exact ⟨M, h⟩

/-- Joint consistency of all the assertions, including the incidence principle. -/
def incidenceConsistent : ConsistentWithZFC IncidenceTable.Principle := by
  have hs := IncidenceTable.principle_sentence.choose_spec
  refine ⟨_, hs.1, hs.2.1, ?_⟩
  obtain ⟨M, hm⟩ := incidence_model.{0}
  exact ⟨M, (hs.2.2 M.carrier).mpr hm⟩

end TopologyByExample.Forcing.ENS

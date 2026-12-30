/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompactDimension
public import TopologyByExample.Theorems.AlphaCompactCoherence
public import TopologyByExample.Theorems.AlphaCompactParacompact

/-!
# The third α-property and Fréchet selection from compact tests

On hereditarily Lindelöf or hereditarily paracompact spaces, and spaces
with a σ-locally finite network, capturing limits by compact sets gives
both conclusions. We record the finite-dimensional and coherent sources
of such compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- Three covering conditions ensure both selections. -/
theorem CapturesLimits.selection (h : CapturesLimits X)
    (hc : HereditarilyLindelofSpace X ∨ HereditarilyParacompactSpace X ∨
      SigmaLocallyFiniteNetwork X) : Space .three X ∧ FrechetUrysohnSpace X := by
  rcases hc with hl | hp | hn
  · have hh : ∀ K : Set X, IsCompact K → ∀ S ⊆ K, IsLindelof S :=
      fun _ _ _ _ ↦ hl.isLindelof _
    exact ⟨h.three hh, h.frechet hh⟩
  · exact ⟨h.three_of_paracompact, h.frechet_of_paracompact⟩
  exact ⟨h.three CapturesLimits.lindelof_of_network, h.frechet CapturesLimits.lindelof_of_network⟩

/-- Finite covering dimension bounds the possible limits up to indistinguishability. -/
theorem selection_of_finite_dimension [LocallyCompactSpace X] [R0Space X]
    [FiniteDimensionalSpace X] (hc : HereditarilyLindelofSpace X ∨
      HereditarilyParacompactSpace X ∨ SigmaLocallyFiniteNetwork X) :
    Space .three X ∧ FrechetUrysohnSpace X :=
  CapturesLimits.of_dimension.selection hc

/-- Under coherence and well-filteredness it suffices to separate the
generic points of each singleton closure by countably many open sets. -/
theorem selection_of_coherent [LocallyCompactSpace X] [CoherentSpace X] [WellFilteredSpace X]
    (hg : TDSpace X ∨ CountableDimensionalSpace X ∨ HasCountableDispersionSet X)
    (hc : HereditarilyLindelofSpace X ∨ HereditarilyParacompactSpace X ∨
      SigmaLocallyFiniteNetwork X) : Space .three X ∧ FrechetUrysohnSpace X := by
  have h : GenericGDelta X := by
    rcases hg with _ | _ | _
    · exact GenericGDelta.of_td
    · exact GenericGDelta.of_dimension
    exact GenericGDelta.of_dispersion
  exact (CapturesLimits.of_coherent h).selection hc

end TopologyByExample.Alpha

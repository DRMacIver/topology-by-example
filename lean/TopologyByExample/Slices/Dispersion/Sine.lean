/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.SineLoops
public import TopologyByExample.Slices.Dispersion.Choices
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Slices.Dispersion.TailCover
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.LeafBundle002

/-!
# Independent semilocal and dispersion choices

Attach the closed sine curve last, after the Sierpiński hub. Its two
contractible path components obstruct semilocal contractibility at their
common limit points and preserve finite generation of total homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.Pilot

open CWComplexes LocalHomotopy PilotBridge PolishSpaces SatW1SineCurve

private abbrev S := ClosedTopologistsSineCurve

private theorem no_semi : ¬SemiContractible S := by
  intro h
  apply closedSineCurve_not_openPathComponents
  rw [paths_iff]
  intro x
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  obtain ⟨s, hs, _, ⟨H⟩⟩ := h y
  exact mem_of_superset hs fun z hz ↦ Joined.trans hy
    ⟨(H.evalAt ⟨y, mem_of_mem_nhds hs⟩).trans (H.evalAt ⟨z, hz⟩).symm⟩

private theorem sine_dimension : CountableDimensionalSpace S := by
  have := realLine_embeddableInRealLine
  have : CountableDimensionalSpace ℝ := embeddableInRealLine_countableDimensional
  have : CountableDimensionalSpace (ℝ × ℝ) := prod_countableDimensional
  exact countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal

private theorem sine_weight : WeightAtMostContinuum S :=
  ⟨_, isBasis_countableBasis _, (le_aleph0_iff_set_countable.mpr
    (countable_countableBasis _)).trans aleph0_le_continuum⟩

variable {a b z p D m s c w F : Prop}

/-- Every bridge in the countable dispersion family can end in a sine curve.
This sets the semilocal sign to false independently of all other choices. -/
theorem sineRows (hc : c → s) :
    ∃ (X : Type) (_ : TopologicalSpace X), BridgeRow X a b z p True False s c w F True := by
  have u : Supply a b z p True True s c w F := combine id hc (chooseWeight w)
  obtain ⟨Z, top, hZ⟩ := u
  obtain ⟨z₀, hz₀⟩ := hZ.point
  let q : Unit × Prop := ((), False)
  have hq : IsClosed {q} := PilotSierpinski.closed_bottom isClosed_singleton
  have hj : Factor (Space z₀ q) a b z p True True s c w F := by
    simpa only [and_true] using hZ.bridge hub hz₀ hq
  obtain ⟨ha, hb, hz, hp, hd, _, hs, hc', hw, hsc, hag, hf, ⟨x, hx⟩⟩ := hj
  let y := ClosedTopologistsSineCurve.origin
  have hy : IsClosed {y} := isClosed_singleton
  exact ⟨Space x y, inferInstance, alphaOne_iff.symm.trans
      ((alpha_iff hx hy).trans ((and_iff_left alphaOne_of_firstCountable).trans ha)),
    (baire_iff hx hy).trans ((and_iff_left (inferInstance : BaireSpace S)).trans hb),
    (countableDimensional_iff hx hy).trans ((and_iff_left sine_dimension).trans hz),
    (pi_iff hx hy).trans ((and_iff_left CountablePiWeight.of_second).trans hp),
    (finitelyGeneratedHomology_iff x y).mpr
      ⟨acyclic_finitelyGeneratedHomology, closedSineCurve_finitelyGeneratedHomologySpace⟩,
    (hasCountableDispersionSet_iff hx hy).trans
      ((and_iff_left closedSineCurve_hasCountableDispersionSet).trans hd),
    fun h ↦ PilotSierpinski.not_locallyArcConnectedSpace
      ((local_iff hz₀ hq).mp ((local_iff hx hy).mp h).1).2,
    iff_false_intro fun h ↦ no_semi ((semiContractible_iff hx hy).mp h).2,
    (strong_iff hx hy).trans ((and_iff_left strong_of_paracompact).trans hs),
    (subpara_iff hx hy).trans ((and_iff_left subparacompact_compact).trans hc'),
    PilotSine.torsionFree x,
    (trivialFirstHomology_iff x y).mpr
      ⟨acyclic_trivialFirstHomology, closedSineCurve_trivialFirstHomologySpace⟩,
    (weight_iff hx hy).trans ((and_iff_left sine_weight).trans hw),
    fun h ↦ PilotSierpinski.not_arcConnectedSpace
      ((arc_iff hz₀ hq).mp ((arc_iff hx hy).mp h).1).2,
    (fixedPointProperty_iff x y).trans ((and_iff_left closedSineCurve_fixedPointProperty).trans hf),
    iff_true_intro ((hasCutPoint_iff hx hy).mpr ⟨inferInstance, inferInstance⟩)⟩

/-- The only remaining restriction among the variable signs here is c implying s. -/
theorem flexibleRows (hc : c → s) :
    ∃ (X : Type) (_ : TopologicalSpace X), BridgeRow X a b z p D m s c w F True := by
  by_cases hd : D → m
  · exact connectedRows hd hc
  obtain ⟨hd', hm⟩ := not_imp.mp hd
  simpa only [hd', hm] using sineRows (a := a) (b := b) (z := z) (p := p) (w := w) (F := F) hc

end TopologyByExample.Pilot

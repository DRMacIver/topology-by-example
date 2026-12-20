/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import TopologyByExample.Theorems.IncidenceRealisation
import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03

/-!
# Convergence on the Boolean ultrafilter incidence space

Translations act sharply transitively on the countable Boolean model
with no extra points. Every compact set is finite, so every convergent
sequence is eventually constant. Sequentiality would force discreteness.
A well-ordered local base would give first countability by countable
tightness, and a countable weak base would imply sequentiality directly.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems

open FrontierMined HomeoGroups RadialMore Spaces.Incidence

private abbrev B := boolean.W (Fin 0)

private theorem open_boolean : OpenOrbitsSpace B := by
  have := (boolean.actionW (Fin 0)).sharp
  have : HomogeneousSpace B := uniquelyHomogeneous_homogeneous
  exact homogeneous_openOrbits

private theorem torsion_boolean : TorsionHomeomorphismGroup B :=
  (boolean.actionW (Fin 0)).periodic boolean_torsion

private theorem nonseq_boolean : ¬SequentialSpace B := by
  intro h
  have : AnticompactSpace B := ⟨fun _ hk ↦ boolean.compactW _ hk⟩
  have : SequentiallyDiscreteSpace B := AnticompactSpace.sequentiallyDiscreteSpace
  have : DiscreteTopology B := by
    apply discreteTopology_iff_forall_isClosed.mpr
    intro A
    refine isSeqClosed_iff_isClosed.mp fun u x hu hlim ↦ ?_
    obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto u x hlim).exists
    exact hn ▸ hu n
  exact boolean.notT2W (Fin 0) inferInstance

/-- A homogeneous space with a torsion homeomorphism group need not be well-based. -/
public theorem op11312 : RankedTriple0235 := by
  refine ⟨B, inferInstance, open_boolean, torsion_boolean, fun h ↦ nonseq_boolean ?_⟩
  have : CountablyTightSpace B := ⟨fun A _ hx ↦ ⟨A, Set.Subset.rfl, A.to_countable, hx⟩⟩
  have : FirstCountableTopology B := tight
  infer_instance

/-- The same example fails the Fréchet–Urysohn property. -/
public theorem op11443 : RankedTriple0760 :=
  ⟨B, inferInstance, fun _ ↦ nonseq_boolean inferInstance, open_boolean, torsion_boolean⟩

/-- The same example fails weak first countability. -/
public theorem op11361 : RankedTriple0491 :=
  ⟨B, inferInstance, open_boolean, torsion_boolean, fun _ ↦ nonseq_boolean sequential⟩

end TopologyByExample.OpenProblems

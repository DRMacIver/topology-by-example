/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.SharpGraphs.QuadraticGraphs
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Uniquely homogeneous metrizable spaces: further combinations of properties

The uniquely homogeneous graphs over the rational numbers and over the field with three elements
realise some further combinations of properties of the homeomorphism group. In a uniquely
homogeneous space there is only one orbit, so the orbits are open and finite in number.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as an adapter to the library by Claude (Anthropic's AI model) working
under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.UniqueConsequences

open SharpGraphs HomeoGroups FrontierMined

/-- **TBE-OP-11534**: some homogeneous metrizable space that is not bihomogeneous has a
homeomorphism group that is not topological in the compact-open topology. -/
theorem op11534 : HomeomorphismObstructionRowMUA11534 :=
  ⟨QuadraticGraph F₃ Unit ℕ Empty, inferInstance, inferInstance,
    QuadraticGraph.not_compactOpen F₃ Unit ℕ Empty, uniquelyHomogeneous_homogeneous,
    QuadraticGraph.not_bihomogeneous Unit ℕ Empty F₃.two_ne_zero, inferInstance⟩

/-- **TBE-OP-11535**: some metrizable space with open orbits has an abelian homeomorphism group
that is not torsion. -/
theorem op11535 : HomeomorphismObstructionRowMUA11535 :=
  have := uniquelyHomogeneous_homogeneous (X := QuadraticGraph FQ Unit Unit Empty)
  ⟨QuadraticGraph FQ Unit Unit Empty, inferInstance, inferInstance,
    QuadraticGraph.abelian FQ Unit Unit Empty, QuadraticGraph.not_torsion FQ Unit Unit Empty,
    homogeneous_openOrbits, inferInstance⟩

/-- **TBE-OP-11520**: some metrizable space with finitely many orbits has an abelian homeomorphism
group that is not torsion. -/
theorem op11520 : HomeomorphismObstructionRowMUA11520 :=
  have := uniquelyHomogeneous_homogeneous (X := QuadraticGraph FQ Unit Unit Empty)
  ⟨QuadraticGraph FQ Unit Unit Empty, inferInstance, inferInstance,
    QuadraticGraph.abelian FQ Unit Unit Empty, QuadraticGraph.not_torsion FQ Unit Unit Empty,
    homogeneous_finitelyManyOrbits, inferInstance⟩

/-- **TBE-OP-11544**: some connected metrizable countable dense homogeneous space with finitely
many orbits is not bihomogeneous and has a topological homeomorphism group. -/
theorem op11544 : HomeomorphismObstructionRowMUA11544 :=
  have := uniquelyHomogeneous_homogeneous (X := QuadraticGraph F₃ ℕ Unit Empty)
  ⟨QuadraticGraph F₃ ℕ Unit Empty, inferInstance, inferInstance,
    QuadraticGraph.compactOpen F₃ ℕ Unit Empty,
    QuadraticGraph.not_bihomogeneous ℕ Unit Empty F₃.two_ne_zero,
    homogeneous_finitelyManyOrbits,
    cdh_of_not_separable (QuadraticGraph.not_separableSpace F₃ ℕ Unit Empty),
    QuadraticGraph.preconnectedSpace F₃ ℕ Unit Empty, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.UniqueConsequences

/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.SharpGraphs.JoinedGraph

/-!
# Two uniquely homogeneous graphs joined at infinity

We join a uniquely homogeneous graph of exponent two and one of exponent three at a new point. The
result is a connected metrizable space with three orbits: the two graphs and the new point, which
is not isolated. The homeomorphism group is the product of the two homeomorphism groups. So it is
an uncountable abelian group of exponent six.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.JoinedGraphs

open SharpGraphs FrontierMined

/-- There is a connected metrizable space with finitely many orbits, not all of them open, and with
an uncountable abelian torsion homeomorphism group. -/
theorem exists_space : ∃ (X : Type) (_ : MetricSpace X), PreconnectedSpace X ∧
    AbelianHomeomorphismGroup X ∧ TorsionHomeomorphismGroup X ∧ ¬CountableHomeomorphismGroup X ∧
    FinitelyManyOrbitsSpace X ∧ ¬HomogeneousSpace X ∧ ¬OpenOrbitsSpace X := by
  exact ⟨JoinedGraph, inferInstance, JoinedGraph.preconnectedSpace, JoinedGraph.abelian,
    JoinedGraph.torsion, JoinedGraph.not_countableHomeo, JoinedGraph.finitelyManyOrbits,
    JoinedGraph.not_homogeneous, JoinedGraph.not_openOrbits⟩

/-- **TBE-OP-11515**: some connected Hausdorff space has finitely many, but at least two, orbits,
and its homeomorphism group is abelian and uncountable. -/
theorem op11515 : HomeomorphismObstructionRowMUA11515 := by
  obtain ⟨X, _, hX, ha, ht, hc, hf, hh, ho⟩ := exists_space
  exact ⟨X, inferInstance, inferInstance, hc, ha, hh, hf, inferInstance, hX⟩

/-- **TBE-OP-11516**: some connected Hausdorff space has finitely many, but at least two, orbits,
and its homeomorphism group is torsion and uncountable. -/
theorem op11516 : HomeomorphismObstructionRowMUA11516 := by
  obtain ⟨X, _, hX, ha, ht, hc, hf, hh, ho⟩ := exists_space
  exact ⟨X, inferInstance, inferInstance, hc, ht, hh, hf, inferInstance, hX⟩

/-- **TBE-OP-11519**: some metrizable space has finitely many orbits, which are not all open, and
its homeomorphism group is torsion. -/
theorem op11519 : HomeomorphismObstructionRowMUA11519 := by
  obtain ⟨X, _, hX, ha, ht, hc, hf, hh, ho⟩ := exists_space
  exact ⟨X, inferInstance, inferInstance, ht, hf, ho, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.JoinedGraphs

/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
public import TopologyByExample.Theorems.HomeomorphismPieces.OnePointHomeomorphisms
import TopologyByExample.Spaces.SharpGraphs.OnePointGraph

/-!
# One-point compactifications of uniquely homogeneous graphs

There is a connected separable metrizable uniquely homogeneous space `X` whose homeomorphism group
is Boolean and not a topological group in the compact-open topology. More precisely, there are
homeomorphisms `s i` and `t i` of order two that converge to the identity, while `s i (t i o)` does
not converge to `o` for some point `o`. So the results on one-point compactifications apply. The
one-point compactification of `X` is a compact connected T₁ space, the homeomorphisms of `X` extend
uniquely to it, and they fix the point at infinity.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.OnePointGraphs

open SharpGraphs FrontierMined OnePointGraph

/-- There is a connected separable metrizable uniquely homogeneous space with an abelian torsion
homeomorphism group in which composition is discontinuous. -/
theorem exists_space : ∃ (X : Type) (_ : TopologicalSpace X), UniquelyHomogeneousSpace X ∧
    MetrizableSpace X ∧ SeparableSpace X ∧ PreconnectedSpace X ∧ Uncountable X ∧
    NoncompactSpace X ∧ AbelianHomeomorphismGroup X ∧ TorsionHomeomorphismGroup X ∧
    ¬CountableHomeomorphismGroup X ∧ OnePointHomeomorphisms.Discontinuous X :=
  ⟨BooleanGraph, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, inferInstance, QuadraticGraph.abelian _ _ _ _,
    QuadraticGraph.torsion _ _ _ ⟨2, two_pos, F₂.two_eq_zero⟩,
    QuadraticGraph.not_countableHomeo _ _ _ _, BooleanGraph.discontinuous⟩

/-- **TBE-OP-11518**: some compact connected T₁ space with finitely many orbits is not uniquely
homogeneous, and its homeomorphism group is torsion but not topological. -/
theorem op11518 : HomeomorphismObstructionRowMUA11518 :=
  ⟨OnePointGraph, inferInstance, inferInstance, torsion, not_compactOpen,
    fun h ↦ not_homogeneous ⟨fun x y ↦ (h.out x y).exists⟩, finitelyManyOrbits, inferInstance,
    inferInstance, inferInstance⟩

/-- **TBE-OP-11531**: some compact connected T₁ space has the fixed point property for
homeomorphisms, and its homeomorphism group is torsion but not topological. -/
theorem op11531 : HomeomorphismObstructionRowMUA11531 :=
  ⟨OnePointGraph, inferInstance, inferInstance, torsion, not_compactOpen, fixedPoint,
    inferInstance, inferInstance, inferInstance⟩

/-- **TBE-OP-11543**: some compact T₁ space has finitely many orbits, which are not all open, is
not countable dense homogeneous, and its homeomorphism group is abelian but not topological. -/
theorem op11543 : HomeomorphismObstructionRowMUA11543 :=
  ⟨OnePointGraph, inferInstance, inferInstance, abelian, not_compactOpen, finitelyManyOrbits,
    not_openOrbits, not_cdh, inferInstance, inferInstance⟩

/-- **TBE-OP-11547**: some compact connected T₁ space has the fixed point property for
homeomorphisms, and its homeomorphism group is abelian but not topological. -/
theorem op11547 : HomeomorphismObstructionRowMUA11547 :=
  ⟨OnePointGraph, inferInstance, inferInstance, abelian, not_compactOpen, fixedPoint,
    inferInstance, inferInstance, inferInstance⟩

/-- **TBE-OP-11551**: some compact connected T₁ space with finitely many orbits is not
homogeneous, and its homeomorphism group is abelian but not topological. -/
theorem op11551 : HomeomorphismObstructionRowMUA11551 :=
  ⟨OnePointGraph, inferInstance, inferInstance, abelian, not_compactOpen, not_homogeneous,
    finitelyManyOrbits, inferInstance, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.OnePointGraphs

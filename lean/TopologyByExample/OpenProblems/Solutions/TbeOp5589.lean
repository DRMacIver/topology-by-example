/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.Operators.Product
public import TopologyByExample.OpenProblems.Solutions.CompactOpenPermutations

/-!
# Homeomorphisms of a discrete sum of Sierpiński spaces

The projection of a compact subset to the discrete index space is finite. A homeomorphism
preserves the Sierpiński coordinate because the true point of each summand is isolated and
the false point is not. The index coordinate is locally constant under evaluation.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5589

section
variable {I : Type} [TopologicalSpace I] [DiscreteTopology I]
private theorem finite_compact {K : Set (I × Prop)} (hK : IsCompact K) : K.Finite := by
  have hfin := (hK.image continuous_fst).finite_of_discrete
  exact (hfin.prod (finite_univ (α := Prop))).subset fun z hz ↦ ⟨mem_image_of_mem _ hz, trivial⟩

/-- The compact-open homeomorphism group of a discrete sum of copies of Sierpiński space is
 a topological group. -/
theorem compact_open (I : Type) [TopologicalSpace I] [DiscreteTopology I] :
    CompactOpenHomeoGroup (I × Prop) :=
  CompactOpenPermutations.of_scattered (fun hK _ _ ↦ Or.inl (finite_compact hK))

end

/-- The Hjalmar Ekdal space has a topological compact-open homeomorphism group. -/
theorem proved : FrontierMined.PartialMatchCountableSumSierpinskiHasCompactOpenHomeoGroup :=
  compact_open ℕ

end TopologyByExample.OpenProblems.Solutions.TbeOp5589

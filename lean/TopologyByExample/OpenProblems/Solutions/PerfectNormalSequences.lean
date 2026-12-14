/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PointClosureGDelta
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08

/-!
# Sequences in perfectly normal spaces: two catalogue statements

Both statements below ask for a perfectly normal space, with no T₁ assumption, in which sequences
fail to do what they do when points are Gδ. Neither exists, because in a perfectly normal space the
closure of every point is a Gδ set, which is all the classical arguments need
(`TopologyByExample.RadialSpace.frechetUrysohnSpace_of_perfectlyNormalSpace` and
`TopologyByExample.hasNontrivialConvergentSequence_of_not_anticompactSpace`).

* `op10489`: there is no perfectly normal radial space that is not sequential.
* `op10679`: there is no perfectly normal space with an infinite compact subset and no nontrivial
  convergent sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormalSequences

open FrontierMined

/-- TBE-OP-10489 is false: a perfectly normal radial space is Fréchet–Urysohn, hence
sequential. -/
theorem op10489 : ¬Curated100Frontier10489 := by
  rintro ⟨X, _, _, _, hseq⟩
  have := RadialSpace.frechetUrysohnSpace_of_perfectlyNormalSpace (X := X)
  exact hseq inferInstance

/-- TBE-OP-10679 is false: a perfectly normal space with an infinite compact subset has a
nontrivial convergent sequence. -/
theorem op10679 : ¬Curated100Frontier10679 := by
  rintro ⟨X, _, _, hac, hseq⟩
  exact hseq (hasNontrivialConvergentSequence_of_not_anticompactSpace hac)

end TopologyByExample.OpenProblems.Solutions.PerfectNormalSequences

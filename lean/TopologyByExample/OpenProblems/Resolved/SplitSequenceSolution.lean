/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceDiscrete
public import TopologyByExample.Spaces.SplitSequenceCantor
public import TopologyByExample.Spaces.SplitSequenceTest
public import TopologyByExample.OpenProblems.Resolved.TransversalFanAdapter
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# Two more cases of van Douwen's embedding question

The discrete and the Cantor versions give the metacompact and locally
compact cases, respectively, of the compact trace obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.SplitSequenceSolution

open SplitSequences CompactTraceAdapter PearlTopologyProceedings2 PsiPartitions Cardinal

/-- The negative consistency direction of TBE-OP-4117. -/
theorem op4117 (h : SmallLambdaLargeD) :
    ¬ RudinE4MetacompactMooreWeightCEmbedsSeparableMoore := by
  intro hr
  let M := Data.discrete ℝ
  have : Develop.Developable (Data.Tags ℝ) := Develop.metric
  obtain ⟨Y, _, e, hm, hs, he⟩ := hr M.Space (moore M.moore)
    (Data.discrete_separate ℝ).metacompact (weight (Data.discrete_weight mk_real.le))
  exact no_embedding (M.tests (Function.Embedding.refl ℝ)) h e hm hs he

/-- The negative consistency direction of TBE-OP-3842. -/
theorem op3842 (h : SmallLambdaLargeD) :
    ¬ RudinE4LocallyCompactMooreWeightCEmbedsSeparableMoore := by
  intro hr
  let M := Data.cantor mk_real.le
  have := Data.bits_developable
  obtain ⟨Y, _, e, hm, hs, he⟩ := hr M.Space (moore M.moore)
    (Data.cantor_local mk_real.le) (weight (Data.cantor_weight mk_real.le))
  exact no_embedding (M.tests (Function.Embedding.refl ℝ)) h e hm hs he

end TopologyByExample.OpenProblems.Resolved.SplitSequenceSolution

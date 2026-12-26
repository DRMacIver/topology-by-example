/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Recode
public import TopologyByExample.Forcing.Boolean.GuidedIter.StageZeroEmbed

/-!
# Finite powers of the vertex forcing as first cuts

The vertex construction already supplies an injection of all finite
tuples of perfect trees into the first uncountable ordinal. Its finite
powers therefore admit presentations by wide guide letters. The maps
forgetting extra vertices lift through these presentations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.GuidedIter

open TransitiveModel CaptureVertices CaptureIteration.Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] (c : Construction V) (n k : ℕ)

/-- The existing codes for finite tuples bound each power of the vertex order. -/
theorem power_small : HasInjectionIn V (c.forest.power n).P (aleph1In V) := by
  refine hasInjectionIn_trans (c.forest.power n).P_mem (finSeqs_mem_of_mem sacksP_mem)
    aleph1In_mem (hasInjectionIn_of_subset (c.forest.power n).P_mem ?_)
    ⟨c.plan.code, c.plan.code_mem, c.plan.inj⟩
  exact fun _ hp ↦ mem_finSeqs.mpr
    ⟨_, zfNat_mem_omega _, enlarge (c.forest.mem_power.mp hp) c.forest.sub⟩

/-- A presentation covering all conditions in a finite power. -/
def vertexSeed : Seed (c.forest.power n) true :=
  (Seed.of_small (P := c.forest.power n) (wide := true) (power_small c n)).choose

theorem vertexSeed_covers : (vertexSeed c n).Covers (c.forest.power n).P :=
  (Seed.of_small (P := c.forest.power n) (wide := true) (power_small c n)).choose_spec

variable {C : CaptureIteration.Plan V true} (h : ∅ ∈ C.κ)

include h in
/-- The first-cut presentation of the vertex power. -/
theorem vertexCut : C.Iter ((vertexSeed c n).book C) (insert ∅ ∅) :=
  (vertexSeed c n).iter h

/-- The projection to tuples, with dense range. -/
def vertexEmbedding : CompleteEmbedding (vertexCut c n h).poset (c.forest.power n) :=
  (vertexSeed c n).embedding (vertexCut c n h) ((vertexSeed c n).first C)

theorem vertexEmbedding_dense : (vertexEmbedding c n h).Dense :=
  (vertexSeed c n).embedding_dense _ _

/-- The complete embedding corresponding to dropping the last `k` vertices. -/
def dropVertices : CompleteEmbedding (vertexCut c n h).poset (vertexCut c (n + k) h).poset :=
  (vertexSeed c n).recode _ ((vertexSeed c n).first C) (vertexSeed c (n + k)) _
    ((vertexSeed c (n + k)).first C) (vertexSeed_covers c (n + k)) (dropRightEmbed c n k)

/-- On the first cut the square with the actual tuple projections commutes. -/
theorem dropVertices_comm :
    (vertexEmbedding c (n + k) h).comp (dropVertices c n k h) =
      (dropRightEmbed c n k).comp (vertexEmbedding c n h) :=
  (vertexSeed c n).recode_comm _ _ (vertexSeed c (n + k)) _ _ _ _

end TopologyByExample.Forcing.GuidedIter

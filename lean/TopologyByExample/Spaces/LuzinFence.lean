/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FenceSeparation
public import TopologyByExample.Spaces.ThickFence
public import TopologyByExample.Spaces.FenceTransfers
public import TopologyByExample.Spaces.LuzinRecursion
import TopologyByExample.Theorems.ArtinianProductClosed
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Spaces.PsiExamples
import TopologyByExample.Operators.DenseSetProducts

/-!
# A thick fence over a Ψ-space

A closed copy of the Ψ-space prevents collectionwise Hausdorffness,
even though the whole space is pseudonormal, locally compact and has
only constant real-valued continuous functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LuzinFence

/-- Attach the thick fences over the Ψ-space of the chosen Luzin family. -/
abbrev Space := FenceApex.Over LuzinTraces.Space ThickFence.base

open FenceApex.Point

instance : Nontrivial Space :=
  ⟨apex, old (LuzinTraces.exampleFamily.data.pt 0, ThickFence.tip), by simp⟩

/-- Minimal lifts of basic rectangles are compact and open. -/
theorem compactOpenBasis : PrespectralSpace Space := by
  have : PrespectralSpace LuzinTraces.Space := LuzinTraces.exampleFamily.data.compactOpenBasis
  infer_instance

/-- Each compact neighbourhood in the product needs at most one more point. -/
theorem locallyCompact : LocallyCompactSpace Space := by
  have : T2Space LuzinTraces.Space := LuzinTraces.exampleFamily.data.t2Space
  infer_instance

/-- The natural points and the edges give a countable dense subset with the apex. -/
theorem separable : SeparableSpace Space := by
  have : SeparableSpace LuzinTraces.Space := LuzinTraces.exampleFamily.data.separableSpace
  infer_instance

/-- Away from the apex, every nonempty open set meets an isolated
natural point at an isolated edge. -/
theorem denseIsolatedPoints : DenseIsolatedPoints Space := by
  apply FenceApex.denseIsolatedPoints
  apply DenseIsolatedPoints.prod
  · exact LuzinTraces.exampleFamily.data.dense.mono
      (fun x ↦ LuzinTraces.exampleFamily.data.isolated x)
  apply ThickFence.dense_edges.mono
  rintro _ ⟨n, rfl⟩
  exact ThickFence.isOpen_edge n

/-- Countable closed sets lie in the closed copy of the original space. -/
theorem pseudonormal : PseudonormalSpace Space := by
  have : PseudonormalSpace LuzinTraces.Space := LuzinTraces.exampleFamily.pseudonormal
  have : ZeroDimensionalSpace LuzinTraces.Space :=
    LuzinTraces.exampleFamily.data.zeroDimensionalSpace
  exact FenceApex.pseudonormal_over ThickFence.isClosed_tip ThickFence.only_tip
    (fun _ ↦ ThickFence.shrink) (ThickFence.isOpen_tail 1) trivial (Nat.not_succ_le_zero _)

/-- The closed rim is the same Ψ-space as before attaching the fences. -/
theorem closed_rim :
    IsClosedEmbedding (fun x : LuzinTraces.Space ↦ (old (x, ThickFence.tip) : Space)) :=
  FenceApex.isClosedEmbedding_rim ThickFence.isClosed_tip

/-- The tips on the rim form a closed discrete set without a disjoint expansion. -/
theorem not_collectionwiseHausdorff : ¬ CollectionwiseHausdorffSpace Space := by
  intro h
  exact LuzinTraces.exampleFamily.not_collectionwiseHausdorff
    (CollectionwiseHausdorffSpace.of_closedEmbedding closed_rim)

end TopologyByExample.LuzinFence

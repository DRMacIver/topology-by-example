/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.Solutions.TbeOp4000.BernsteinCandidate
public import TopologyByExample.OpenProblems.Solutions.TbeOp4000.Geometry

/-!
# TBE-OP-4000: a nonseparating planar set whose continuous bijections are homeomorphisms

We prove `HoustonAndNadlerContinua.LelekNonseparatingPlanarContinuousBijectionHomeo`, answering
the question attributed to Lelek (Houston Problem Book, Problem 40, part 1): there is a set
`X ⊆ ℝ²` with connected complement, neither compact nor open, such that every continuous bijection
from `X` onto a subset of `ℝ²` is a homeomorphism.

`X` is a Bernstein-type set built by transfinite recursion (`exists_rigid_candidate`): it meets
both coordinates of a pair in every compact relation that cannot be avoided by fewer than
continuum many points, and its complement meets every compact set of size continuum, so the
complement is dense and connected. A continuous injection of `X` into the plane extends
continuously over a `G_δ` superset; uncountable fibres and an uncountable set of collisions
would contain Cantor sets met by `X`, so after deleting countably many points the extension is
injective on a co-countable subset of the plane. Such an injection is an embedding
(`isEmbedding_of_cocountable`): otherwise an argument with small circles and radial paths
avoiding the deleted points would almost embed the complete graph on five vertices in the plane,
which a winding-number parity count excludes (`KFive`).

The answer uses a non-locally-compact set; the locally compact variant (part 2 of the problem) is
not addressed. The printed problem was not read. No published source recording this answer was
found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Function Topology
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

/-- A planar Bernstein set with connected complement, neither open nor compact, has only
homeomorphic continuous bijections onto planar subspaces. -/
theorem proved : LelekNonseparatingPlanarContinuousBijectionHomeo := by
  obtain ⟨X, hconn, hcompact, hopen, h⟩ := exists_rigid_candidate
  refine ⟨X, hconn, hcompact, hopen, fun Y f hf hbij => ?_⟩
  obtain ⟨S, g, hS, hsub, hg, hginj, heq⟩ := h (Subtype.val ∘ f)
    (continuous_subtypeVal.comp hf) (Subtype.val_injective.comp hbij.1)
  have hgf := (isEmbedding_of_cocountable hS g hg hginj).comp (IsEmbedding.inclusion hsub)
  have hcomp : IsEmbedding (Subtype.val ∘ f) := (funext heq) ▸ hgf
  have he : IsEmbedding f := (IsEmbedding.of_comp hf continuous_subtypeVal hcomp)
  let e := ((Equiv.ofBijective f hbij).toHomeomorphOfIsInducing he.isInducing)
  exact ⟨e, fun _ => rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4000

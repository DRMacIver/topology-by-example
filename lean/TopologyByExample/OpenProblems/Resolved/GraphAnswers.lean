/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RigidGraph

/-!
# Symmetrizable spaces with abelian torsion homeomorphism groups

The space of the comparability graph between two copies of the least ordinal of cardinality `𝔠` is
symmetrizable, its points are not `G_δ` sets, and its homeomorphisms are commuting involutions.
This answers problems TBE-OP-11446 and TBE-OP-11464.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.GraphLines

/-- There is a symmetrizable space with points that are not `G_δ` sets, all homeomorphisms of which
are involutions. -/
theorem op11446 : FrontierMined.RankedTriple0768 :=
  ⟨Pt Adj, inferInstance, fun h ↦ not_isGδ mk_vertex (Classical.arbitrary _) (h _),
    symmetrizable mk_vertex, torsion mk_vertex adj_symm adj_irrefl rigid⟩

/-- There is a symmetrizable space without a `G_δ`-diagonal that has an abelian homeomorphism
group. -/
theorem op11464 : FrontierMined.RankedTriple0848 := by
  refine ⟨Pt Adj, inferInstance, abelian mk_vertex adj_symm adj_irrefl rigid, fun h ↦ ?_,
    symmetrizable mk_vertex⟩
  let p : Pt Adj := Classical.arbitrary _
  refine not_isGδ mk_vertex p ?_
  have h1 := h.preimage (f := fun x : Pt Adj ↦ (p, x)) (by fun_prop)
  convert h1 using 1
  ext x
  exact ⟨fun h ↦ h.symm, fun h ↦ h.symm⟩

end TopologyByExample.OpenProblems.Resolved.GraphLines

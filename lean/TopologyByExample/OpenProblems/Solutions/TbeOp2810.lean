/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Solutions.TbeOp2810.Embedding
public import TopologyByExample.OpenProblems.Solutions.TbeOp2810.LeftSeparated

/-!
# TBE-OP-2810: the Bohr topology of an abelian group is left-separated

We prove `ArhangelskiiTkachenkoGroups2.InfiniteAbelianBohrLeftSeparated`, the project's
formalization of Open Problem 9.9.4 of Arhangel'skii and Tkachenko, *Topological Groups and
Related Structures* (2008), as worded in the project's catalogue: for every infinite abelian
group `G`, the Bohr space `G#` (the initial topology of all homomorphisms `G → Circle`) is
left-separated, that is, carries a well-order whose initial segments are closed. Left-separated
is meant in this standard sense, with no requirement on the order type of the well-order. The
hypothesis that `G` is infinite is not used.

Take an injective homomorphism `h : G →* (G → Circle)` whose values have finite support and lie
in a fixed countable subset of the circle (`TbeOp2810.Embedding.exists_embedding`). Each
coordinate `x ↦ h x i` is a homomorphism to the circle, hence continuous for the Bohr topology,
so the left-separation criterion `TbeOp2810.LeftSeparated.isLeftSeparated_of_finite_support`
applies.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. The 2008 book was not consulted, so the answer is for the question as worded
in the catalogue; no published source recording this answer was found. The argument is short and
may well be known. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.OpenProblems.Solutions.TbeOp2810.Embedding
open TopologyByExample.OpenProblems.Solutions.TbeOp2810.LeftSeparated

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2810

/-- For every infinite abelian group `G`, the Bohr space `G#` is left-separated (the formalized
statement of Arhangel'skii–Tkachenko, Open Problem 9.9.4). -/
theorem proved : InfiniteAbelianBohrLeftSeparated := by
  intro G _ _
  let _ : TopologicalSpace G := bohrTopology G
  obtain ⟨h, D, hD, hinj, hfin, hval⟩ := exists_embedding G
  refine isLeftSeparated_of_finite_support (fun x i => h x i) hinj D hD hfin hval fun i => ?_
  exact continuous_iInf_dom (continuous_induced_dom (t := inferInstance)
    (f := ((Pi.evalMonoidHom (fun _ : G => Circle) i).comp h : G → Circle)))

end TopologyByExample.OpenProblems.Solutions.TbeOp2810

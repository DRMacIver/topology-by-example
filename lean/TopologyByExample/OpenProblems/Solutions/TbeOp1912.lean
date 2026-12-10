/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Solutions.TbeOp1912.Construction

/-!
# The join of two sequential group topologies need not be sequential

We refute `At161JoinSequentialGroupTopologiesSequential`: the join of two Hausdorff sequential
group topologies on a group need not be sequential. This Prop is the catalogue's reading of
A. V. Arhangel'skii and M. G. Tkachenko, *Topological Groups and Related Structures* (2008),
Open Problem 1.6.1 (sequential case), p. 61, whose text was not read here; the match of the Prop
to the book's wording is unverified.

A negative answer to this Prop is given by T. Banakh, "Topologies on groups determined by sequences:
answers to several questions of I. Protasov and E. Zelenyuk", Mat. Stud. 15 (2001), 145–150 (read in
its arXiv version, arXiv:1011.4554). His Theorem 6 gives, on a countable abelian group, a group
topology determined by a T-sequence (a countable `k_ω` group topology, which is sequential) and a
metrizable group topology whose supremum is non-discrete with no nontrivial convergent sequences,
hence not sequential; his Remark 5 states that the suprema of his Theorem 5 are not sequential. Here
we use a related witness: the box topology on the direct sum of countably many Cantor groups, joined
with the topology making each summand discrete (see `Solutions.TbeOp1912.Construction`). The idea of
such a join was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem and was checked by the agents and by Lean; the box-topology form and the sequentiality proof
are the agents' own. Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1912

/-- The join of two Hausdorff sequential group topologies need not be sequential: the box
topology and the summandwise-discrete topology on the direct sum of countably many Cantor groups
are a counterexample. -/
theorem disproved :
    ¬ ArhangelskiiTkachenkoGroups1.At161JoinSequentialGroupTopologiesSequential := by
  intro H
  have hjoin : ArhangelskiiTkachenkoGroups1.joinTopology t₁ t₂ = t₁ ⊓ t₂ :=
    generateFrom_union_isOpen t₁ t₂
  have h₁ : @IsTopologicalGroup (Multiplicative Mat) t₁ _ := by
    let := t₁
    have := isTopologicalAddGroup_t₁
    exact (inferInstance : IsTopologicalGroup (Multiplicative Mat))
  have h₂ : @IsTopologicalGroup (Multiplicative Mat) t₂ _ := by
    let := t₂
    have := isTopologicalAddGroup_t₂
    exact (inferInstance : IsTopologicalGroup (Multiplicative Mat))
  have := H (Multiplicative Mat) t₁ t₂ h₁ t2Space_t₁ sequentialSpace_t₁ h₂ t2Space_t₂
    sequentialSpace_t₂
  have h' : @SequentialSpace Mat (ArhangelskiiTkachenkoGroups1.joinTopology t₁ t₂) := this
  rw [hjoin] at h'
  exact not_sequentialSpace_inf h'

end TopologyByExample.OpenProblems.Solutions.TbeOp1912

/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2435.Construction
public import TopologyByExample.OpenProblems.RecentProgress3Part1

/-!
# An infinite totally minimal group without nontrivial convergent sequences

Problem TBE-OP-2435 (Dikranjan and Megrelishvili, Question 9.1(iii) in *Recent Progress in
General Topology III*) asks whether every infinite totally minimal Hausdorff topological group
contains a nontrivial convergent sequence. The answer is no, by Theorem 1.4 of D. Shakhmatov,
*Convergent sequences in minimal groups* (arXiv:0901.0175, 2009): for every uncountable regular
cardinal `κ` there is a totally minimal group topology on the free group of rank `κ` in which
every subset of size less than `κ` is discrete.

We formalize the case `κ = ω₁`. Shakhmatov's group is the subgroup `Γ` (`gamma`) of
`Equiv.Perm X` built in `TbeOp2435.Construction`, with the topology of pointwise convergence.

* `Γ` is dense, so it is totally minimal (`isTotallyMinimalGroup_of_dense`). Shakhmatov cites
  Dierolf and Schwanengel (1977) for the minimality of dense subgroups of symmetric groups and
  for their lack of closed normal subgroups; we did not read that paper and prove both facts by
  our own argument in `TbeOp2435.Dense` and `TbeOp2435.Normal`, from the library's version of
  Gaughan's theorem (`PermTopology.Symmetric`).
* Every countable subset of `Γ` lies in a subgroup `Γ γ` on which `g ↦ g (γ, 1)` is injective,
  so an injective sequence cannot converge (`not_hasNontrivialConvergentSequence_gamma`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/
@[expose] public section

open Set Filter Topology Equiv Equiv.Perm

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2435

attribute [local instance] pointwiseTopology isTopologicalGroup_pointwiseTopology
  t2Space_pointwiseTopology

/-- Shakhmatov's group `Γ` has no injective convergent sequence. -/
theorem not_hasNontrivialConvergentSequence_gamma : ¬ HasNontrivialConvergentSequence gamma := by
  rintro ⟨u, x, hinj, hlim⟩
  obtain ⟨γ, hγ⟩ := exists_le_rangeLe
    (D := insert (x : Perm X) (range fun n => (u n : Perm X))) ((countable_range _).insert _)
    (by
      rintro _ (rfl | ⟨n, rfl⟩)
      · exact x.property
      · exact (u n).property)
  have hU : {g : gamma | (g : Perm X) ⟨γ, 1⟩ = (x : Perm X) ⟨γ, 1⟩} ∈ 𝓝 x :=
    IsOpen.mem_nhds ((isOpen_pointwiseTopology_setOf_apply_eq _ _).preimage
      continuous_subtypeVal) rfl
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hlim hU)
  have h1 : ∀ n ≥ N, u n = x := fun n hn => Subtype.ext
    (eq_of_apply_base_eq (hγ (mem_insert_of_mem _ ⟨n, rfl⟩)) (hγ (mem_insert _ _)) (hN n hn))
  have := hinj ((h1 N le_rfl).trans (h1 (N + 1) (Nat.le_succ N)).symm)
  omega

/-- Shakhmatov's group `Γ` is totally minimal. -/
theorem isTotallyMinimalGroup_gamma : IsTotallyMinimalGroup gamma :=
  isTotallyMinimalGroup_of_dense isPointwiseDense_gamma

/-- **TBE-OP-2435** fails: Shakhmatov's group `Γ` is an infinite totally minimal Hausdorff
topological group with no nontrivial convergent sequence. -/
theorem disproved : ¬ RecentProgress3Part1.InfiniteTotallyMinimalGroupHasConvSeq := fun h =>
  not_hasNontrivialConvergentSequence_gamma
    (h gamma infinite_gamma isTotallyMinimalGroup_gamma)

end TopologyByExample.OpenProblems.Solutions.TbeOp2435

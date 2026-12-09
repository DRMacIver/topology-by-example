/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.Solutions.TbeOp3311.Core
public import Mathlib.Data.Finsupp.Encodable

/-!
# Homeomorphic discrete abelian groups need not have homeomorphic Bohr topologies

Problem TBE-OP-3311 (Comfort, Trigos-Arrieta) asks whether two locally compact abelian groups
that are homeomorphic must have homeomorphic Bohr topologies. The answer is no, by a theorem of
Kunen: the countably infinite Boolean group `V₂ = ⊕_ℕ ℤ/2` and the group `V₃ = ⊕_ℕ ℤ/3`, both
discrete, are homeomorphic (each is a countably infinite discrete space), but there is not even
a continuous injection from the Bohr topology of `V₂` into that of `V₃`.

The Bohr topology of a discrete module over `ZMod p` is the initial topology of its linear
functionals to `ZMod p` (`TopologyByExample.Bohr.bohr_eq_linTop`). Kunen's argument applies a
normal form theorem for sequences of vectors, indexed by finite increasing tuples, to the values
of a continuous map on sums of four basis vectors, and a Ramsey-type case analysis shows that two
of these values coincide.

The theorem is due to K. Kunen (Bohr topologies and partition theorems for vector spaces,
Topology Appl. 90 (1998)); it answers van Douwen's question whether abelian groups of the same
cardinality have homeomorphic Bohr topologies (Comfort's Question 3F.3), of which the present
question (Question 3F.4) is the extension to locally compact abelian groups. Independently,
D. Dikranjan and S. Watson obtained non-homeomorphic Bohr topologies for groups of very large
uncountable cardinality.

The proof here follows Kunen's, with these departures:
* Kunen's normal form theorem (his Theorem 3.4) is proved with a Ramsey ultrafilter, and the
  set-theoretic hypothesis is then removed by an absoluteness argument. Here an arbitrary
  nonprincipal ultrafilter is used: membership of the infinite set in the ultrafilter is replaced
  by *conditions* (an ultrafilter set for each finite set of indices), and an infinite set all of
  whose finite subsets satisfy the condition is extracted by an explicit recursion.
* Kunen's Lemmas 3.5 and 3.7 are combined into one statement.
* Kunen's Theorem 4.1 is proved only for `k = 4`, `p = 2`, `q = 3`, in the weaker form that the
  map vanishes at some tuple, which is all that the non-homeomorphism needs; for systems of arity
  at least two, Kunen's Lemma 4.3 is replaced by its special case for `4`-tuples, with the
  required permutation patterns found by a finite check carried out by kernel computation.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3311

open TopologyByExample.Bohr

/-- **TBE-OP-3311 is disproved.** Homeomorphic locally compact abelian groups need not have
homeomorphic Bohr topologies: `⊕_ℕ ℤ/2` and `⊕_ℕ ℤ/3`, discrete, are a counterexample. -/
theorem disproved :
    ¬ TopologicalGroups.ComfortTrigosLcaHomeomorphicImpliesBohrHomeomorphic := by
  intro h
  let t2 : TopologicalSpace (Multiplicative (ℕ →₀ ZMod 2)) := ⊥
  let t3 : TopologicalSpace (Multiplicative (ℕ →₀ ZMod 3)) := ⊥
  have : DiscreteTopology (Multiplicative (ℕ →₀ ZMod 2)) := ⟨rfl⟩
  have : DiscreteTopology (Multiplicative (ℕ →₀ ZMod 3)) := ⟨rfl⟩
  have : Infinite (ℕ →₀ ZMod 2) := Finsupp.infinite_of_left
  have : Infinite (ℕ →₀ ZMod 3) := Finsupp.infinite_of_left
  have e : Multiplicative (ℕ →₀ ZMod 2) ≃ Multiplicative (ℕ →₀ ZMod 3) :=
    (Cardinal.eq.1 ((Cardinal.mk_eq_aleph0 (ℕ →₀ ZMod 2)).trans
      (Cardinal.mk_eq_aleph0 (ℕ →₀ ZMod 3)).symm)).some
  have hb := h _ _ isTopologicalGroup_of_discreteTopology inferInstance inferInstance
    isTopologicalGroup_of_discreteTopology inferInstance inferInstance
    ⟨e.toHomeomorphOfDiscrete⟩
  rw [bohr_eq_linTop (p := 2), bohr_eq_linTop (p := 3)] at hb
  exact not_nonempty_homeomorph hb

end TopologyByExample.OpenProblems.Solutions.TbeOp3311

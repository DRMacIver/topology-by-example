/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ClopenRefinement
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.OmegaResolvable
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.SparseTwin013

/-!
# Dense sets and covering properties of the clopen refinement

The free labels yield many disjoint dense sets. The finite supports also give
a countable closed discrete cover, and the singleton supports alone give a
closed discrete subspace as large as the entire space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ClopenRefinement

section Infinite

variable (A : Type) [Infinite A]

/-- Every nowhere dense subset is closed. -/
theorem nodec : NodecSpace (Point A) := (separators A).closed_of_nowhereDense

/-- The bounded ranks form a countable cover by closed discrete subspaces. -/
theorem sigmaClosedDiscrete : SigmaClosedDiscreteSpace (Point A) := by
  refine ⟨rankLE A, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x.support.card, Nat.le_refl _⟩,
    fun n ↦ ⟨rankLE_closed (fun m ↦ test_open A m true) n, ?_⟩⟩
  exact NodecSpace.iff_discrete.mp (nodec A) _
    ((extensions A).rank_nowhereDense (fun m ↦ test_open A m true) n)

/-- The singletons form a closed discrete subspace of full cardinality. -/
theorem large_closed_discrete :
    ∃ D : Set (Point A), IsClosed D ∧ IsDiscrete D ∧ #D = #(Point A) := by
  obtain ⟨hc, hd⟩ := singletons (fun m ↦ test_open A m true)
  refine ⟨_, hc, hd, ?_⟩
  rw [mk_range_eq _ single_injective, mk_mark, mk_point]

/-- There are as many pairwise disjoint dense subsets as there are labels. -/
theorem dense_partition :
    ∃ D : A → Set (Point A), (∀ u, Dense (D u)) ∧
      Pairwise (fun i j ↦ Disjoint (D i) (D j)) ∧ (⋃ u, D u) = Set.univ := by
  refine ⟨fun u ↦ {x | label x = u}, (extensions A).dense_label, fun i j h ↦ ?_,
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨label x, rfl⟩⟩
  exact disjoint_left.mpr fun _ hi hj ↦ h (Eq.trans (Eq.symm hi) hj)

/-- A countable subfamily of the dense partition witnesses ω-resolvability. -/
theorem omegaResolvable : OmegaResolvableSpace (Point A) := by
  obtain ⟨D, hd, hp, _⟩ := dense_partition A
  let f := Infinite.natEmbedding A
  exact ⟨fun n ↦ D (f n), fun _ ↦ hd _, fun _ _ h ↦ hp (f.injective.ne h)⟩

end Infinite

section Uncountable

variable (A : Type) [Uncountable A]

/-- Countable subsets are nowhere dense, hence closed. -/
theorem countableSetsClosed : CountableSetsClosed (Point A) :=
  ⟨fun S hs ↦ nodec A S ((extensions A).countable_nowhereDense
    (fun m ↦ test_open A m true) hs)⟩

/-- No countable subset can be dense. -/
theorem not_separable : ¬ SeparableSpace (Point A) := by
  intro h
  obtain ⟨D, hd, hD⟩ := exists_countable_dense (Point A)
  have he : interior (closure D) = ∅ :=
    (extensions A).countable_nowhereDense (fun m ↦ test_open A m true) hd
  rw [hD.closure_eq, interior_univ] at he
  exact Set.univ_nonempty.ne_empty he

/-- The closed discrete singleton supports witness uncountable extent. -/
theorem not_countableExtent :
    ¬ ∀ S : Set (Point A), ¬ S.Countable → ∃ x, AccPt x (𝓟 S) := by
  intro h
  obtain ⟨D, hc, hd, he⟩ := large_closed_discrete A
  have ht := mk_le_aleph0_iff.mpr (countableExtent_iff.mp h D hc hd).to_subtype
  rw [he, mk_point] at ht
  exact not_countable (mk_le_aleph0_iff.mp ht)

/-- Under the countable chain condition, paracompactness would give countable extent. -/
theorem not_paracompact : ¬ ParacompactSpace (Point A) := by
  intro h
  have := lindelofSpace_of_paracompactSpace_of_ccc (ccc A)
  exact not_countableExtent A countableExtent_of_lindelofSpace

/-- A disjoint open refinement for every cover is impossible. -/
theorem not_ultraparacompact : ¬ UltraparacompactSpace (Point A) := by
  intro h
  have : StronglyParacompactSpace (Point A) := strong_of_ultra
  exact not_paracompact A paracompact_of_strong

end Uncountable

end TopologyByExample.ClopenRefinement

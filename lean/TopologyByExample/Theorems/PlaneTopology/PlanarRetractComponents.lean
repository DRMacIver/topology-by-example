/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TauCetiPlane.Topology.ConnectedComponents
import TauCetiPlane.Topology.Frontier

/-!
# Counting components of the complement of a frontier

For a closed set the complement of its boundary consists of its
interior and its complement. A component of this union stays entirely
on one side of the boundary. Thus it has finitely many components if
and only if both sides do.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {A B K : Set X}

/-- Finiteness of the quotient by components is equivalent to finiteness
of the family of ambient component sets. -/
theorem finite_image_connectedComponentIn_iff (A : Set X) :
    (connectedComponentIn A '' A).Finite ↔ Finite (ConnectedComponents A) := by
  have he : connectedComponentIn A '' A = range (ConnectedComponents.carrierIn (s := A)) := by
    ext S
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨_, ConnectedComponents.carrierIn_mk (⟨x, hx⟩ : A)⟩
    · rintro ⟨i, rfl⟩
      obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe i
      exact ⟨x, x.property, (ConnectedComponents.carrierIn_mk x).symm⟩
  rw [he]
  exact finite_range_iff ConnectedComponents.carrierIn_injective

/-- A union of two subspaces with finitely many components has
finitely many components. -/
theorem finite_connectedComponents_union (A B : Set X)
    [Finite (ConnectedComponents A)] [Finite (ConnectedComponents B)] :
    Finite (ConnectedComponents ↥(A ∪ B)) := by
  have hi := continuous_inclusion (show A ⊆ A ∪ B from subset_union_left)
  have hj := continuous_inclusion (show B ⊆ A ∪ B from subset_union_right)
  apply Finite.of_finite_univ
  refine ((finite_range hi.connectedComponentsMap).union
    (finite_range hj.connectedComponentsMap)).subset ?_
  intro c _
  obtain ⟨⟨x, hx⟩, rfl⟩ := ConnectedComponents.surjective_coe c
  rcases hx with h | h
  · exact Or.inl ⟨_, hi.connectedComponentsMap_mk ⟨x, h⟩⟩
  · exact Or.inr ⟨_, hj.connectedComponentsMap_mk ⟨x, h⟩⟩

/-- When the frontier of a subset of the complement lies in the original
set, distinct components of the subset remain distinct in the complement. -/
theorem finite_connectedComponents_of_frontier_subset
    (hd : A ⊆ Kᶜ) (hf : frontier A ⊆ K) [Finite (ConnectedComponents ↥(Kᶜ))] :
    Finite (ConnectedComponents A) := by
  have hi := continuous_inclusion hd
  refine Finite.of_injective hi.connectedComponentsMap ?_
  intro i j he
  obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe i
  obtain ⟨y, rfl⟩ := ConnectedComponents.surjective_coe j
  rw [hi.connectedComponentsMap_mk, hi.connectedComponentsMap_mk] at he
  have hxy : x.val ∈ connectedComponentIn Kᶜ y.val :=
    ConnectedComponents.mk_eq_mk_iff_mem_connectedComponentIn.mp he
  have hy := mem_connectedComponentIn (hd y.property)
  have hs : Disjoint (connectedComponentIn Kᶜ y.val) (frontier A) :=
    disjoint_left.mpr fun _ hz h ↦ connectedComponentIn_subset _ _ hz (hf h)
  have hsub : connectedComponentIn Kᶜ y.val ⊆ A :=
    ((isPreconnected_connectedComponentIn.subset_interior_or_subset_compl_closure hs).resolve_right
      (fun h ↦ h hy (subset_closure y.property))).trans interior_subset
  exact ConnectedComponents.mk_eq_mk_iff_mem_connectedComponentIn.mpr
    (isPreconnected_connectedComponentIn.subset_connectedComponentIn hy hsub hxy)

/-- For a closed set the complement of the frontier has finitely many
components precisely when the interior and complement both do. -/
theorem finite_connectedComponents_compl_frontier_iff (hk : IsClosed K) :
    Finite (ConnectedComponents ↥((frontier K)ᶜ)) ↔
      Finite (ConnectedComponents ↥(Kᶜ)) ∧ Finite (ConnectedComponents (interior K)) := by
  constructor
  · intro _
    exact ⟨finite_connectedComponents_of_frontier_subset (K := frontier K)
      (compl_subset_compl.mpr hk.frontier_subset) (by rw [frontier_compl]),
      finite_connectedComponents_of_frontier_subset (K := frontier K)
        (fun _ hx hf ↦ hf.2 hx) frontier_interior_subset⟩
  · rintro ⟨_, _⟩
    rw [frontier, hk.closure_eq, Set.compl_sdiff]
    exact finite_connectedComponents_union _ _

end TopologyByExample

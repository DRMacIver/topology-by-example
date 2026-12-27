/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.DiagonalDegree
public import TopologyByExample.Cardinals.NetworkConstructions
public import TopologyByExample.Cardinals.Inequalities
import Mathlib.Tactic.TypeStar

/-!
# Covering the deleted square

A family of tests for distinct points whose failures are closed can be
thinned using the Lindelöf degree of the deleted square. This degree is
itself bounded by network weight, since networks restrict to subspaces
and are preserved by squares.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The Lindelöf degree of the deleted square is at most the network weight. -/
theorem deletedSquare_le_networkWeight (X : Type u) [TopologicalSpace X] :
    lindelofDegree (↥((diagonal X)ᶜ)) ≤ networkWeight X := by
  refine (lindelofDegree_le_networkWeight _).trans
    ((networkWeight_le_of_isInducing IsInducing.subtypeVal).trans ?_)
  simpa only [max_self] using networkWeight_prod_le X X

/-- Select a small family of open tests covering all pairs of distinct points. -/
theorem deletedSquare_select {ι : Type u} (V : ι → Set (X × X))
    (ho : ∀ i, IsOpen (V i)) (hc : ∀ p ∉ diagonal X, ∃ i, p ∈ V i) :
    ∃ S : Set ι, #S ≤ lindelofDegree (↥((diagonal X)ᶜ)) ∧
      ∀ p ∉ diagonal X, ∃ i ∈ S, p ∈ V i := by
  let U (i : ι) := (Subtype.val : (↥((diagonal X)ᶜ)) → X × X) ⁻¹' V i
  have he : ⋃ i, U i = univ :=
    eq_univ_of_forall fun p ↦ mem_iUnion.mpr (hc p.val p.property)
  obtain ⟨S, hs, hd⟩ := exists_indexed_subcover_of_lindelofDegree_le le_rfl
    (fun i ↦ (ho i).preimage continuous_subtypeVal) he
  refine ⟨S, lift_le.mp hs, fun p hp ↦ ?_⟩
  obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp (hd.symm.subset (mem_univ (⟨p, hp⟩ : (↥((diagonal X)ᶜ)))))
  exact ⟨i, hi, hu⟩

/-- A Urysohn space admits enough neighbourhoods of the diagonal with
closures excluding prescribed pairs. A subcover controls the number required. -/
theorem regularDiagonalDegree_le_deletedSquare (X : Type u) [TopologicalSpace X] [T25Space X] :
    regularDiagonalDegree X ≤ lindelofDegree (↥((diagonal X)ᶜ)) := by
  let I := {U : Set (X × X) // IsOpen U ∧ diagonal X ⊆ U}
  let V (i : I) := (closure i.val)ᶜ
  have hc : ∀ p ∉ diagonal X, ∃ i, p ∈ V i := by
    intro p hp
    obtain ⟨U, ho, hu, hn⟩ := exists_diagonal_nhds hp
    exact ⟨⟨U, ho, hu⟩, hn⟩
  obtain ⟨S, hs, he⟩ := deletedSquare_select V (fun _ ↦ isClosed_closure.isOpen_compl) hc
  refine (regularDiagonalDegree_le_iff (aleph0_le_lindelofDegree _)).mpr
    ⟨Subtype.val '' S, ?_, Subset.antisymm ?_ ?_, mk_image_le.trans hs⟩
  · rintro _ ⟨i, _, rfl⟩
    exact i.property
  · intro p hp
    by_contra hn
    obtain ⟨i, hi, hu⟩ := he p hn
    exact hu (mem_iInter₂.mp hp _ (mem_image_of_mem _ hi))
  · intro p hp
    refine mem_iInter₂.mpr ?_
    rintro _ ⟨i, _, rfl⟩
    exact subset_closure (i.property.2 hp)

/-- In Urysohn spaces the regular diagonal degree is bounded by network weight. -/
theorem regularDiagonalDegree_le_networkWeight (X : Type u) [TopologicalSpace X] [T25Space X] :
    regularDiagonalDegree X ≤ networkWeight X :=
  (regularDiagonalDegree_le_deletedSquare X).trans (deletedSquare_le_networkWeight X)

end TopologyByExample.Cardinals

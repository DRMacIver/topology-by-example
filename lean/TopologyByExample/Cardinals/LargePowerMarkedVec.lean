/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerMarkedBounds
public import TopologyByExample.Cardinals.LargePowerMarkedCompact
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Lindelöf spaces of prescribed high density

Restricting the allowed marks to any subset of a binary cube gives a closed
subspace. The support itself may be restricted to a closed set in the cube.
A Fort summand gives the desired lower bounds for cellularity and character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Cardinals.MarkedCube

variable {I : Type} {B A : Set (I → Bool)}

/-- A forbidden mark can be witnessed by a single test. A support meeting the
open complement of B can be detected by a single finite projection. -/
theorem isClosed_carrier (hB : IsClosed B) (A : Set (I → Bool)) :
    IsClosed (carrier B A) := by
  classical
  refine isOpen_compl_iff.mp (isOpen_iff.mpr fun p hp ↦ ?_)
  change ¬ ((↑p.support : Set (I → Bool)) ⊆ B ∧ (↑p.marks : Set (I → Bool)) ⊆ A) at hp
  by_cases h : (↑p.support : Set (I → Bool)) ⊆ B
  · obtain ⟨x, hx, hxa⟩ := not_subset.mp (fun k ↦ hp ⟨h, k⟩)
    refine ⟨∅, {x}, fun q hq hmem ↦ hxa (hmem.2 ?_)⟩
    exact (hq.2 x (Finset.mem_singleton_self _)).mp hx
  obtain ⟨x, hx, hxb⟩ := not_subset.mp h
  obtain ⟨t, V, hv, hs⟩ := isOpen_pi_iff.mp hB.isOpen_compl x hxb
  refine ⟨t, ∅, fun q hq hmem ↦ ?_⟩
  have hm : restrict t x ∈ trace t q.support := by
    rw [← hq.1]
    exact Finset.mem_image_of_mem _ hx
  obtain ⟨y, hy, he⟩ := Finset.mem_image.mp hm
  have hn : y ∈ Bᶜ := hs fun i hi ↦ by
    rw [show y i = x i from congrFun he ⟨i, hi⟩]
    exact (hv i hi).2
  exact hn (hmem.1 hy)

/-- The Classic Six for marked pairs over any Lindelöf carrier, with a Fort
summand bringing both cellularity and character up to the width of the cube. -/
theorem vec [Infinite I] (hIA : #I ≤ #A) (hAB : A ⊆ B)
    (hL : LindelofSpace (carrier B A)) :
    classicSixVec (carrier B A ⊕ FortCard #I) = ![#I, #A, #A, ℵ₀, #I, #B] := by
  have hI := aleph0_le_mk I
  have hIB := hIA.trans (mk_le_mk_of_subset hAB)
  have : Infinite B := aleph0_le_mk_iff.mp (hI.trans hIB)
  have hw := weight_le B A hIA
  have hd := le_density hAB
  have hD := le_antisymm ((density_le_weight _).trans hw) hd
  have hW := le_antisymm hw (hd.trans (density_le_weight _))
  ext i
  fin_cases i <;> simp [classicSixVec, cellularity_sum, density_sum, weight_sum, lindelofDegree_sum,
    character_sum, card_sum, FortCard.cellularity_eq hI, FortCard.density_eq hI,
    FortCard.weight_eq hI, FortCard.lindelofDegree_eq, FortCard.character_eq hI,
    FortCard.card_eq hI, max_eq_right (cellularity_le B A), hD, hW,
    lindelofDegree_eq_aleph0_iff.mpr hL, max_eq_right (character_le B A), card_eq B A,
    max_eq_left hIA, max_eq_left hIB]

/-- For every intermediate cardinal we can restrict the marks to exactly that
many vertices, prescribing both density and weight. -/
theorem exists_vec_of_le {κ μ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (hκμ : κ ≤ μ) (hμ : μ ≤ 2 ^ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![κ, μ, μ, ℵ₀, κ, 2 ^ κ] := by
  have : Infinite κ.out := aleph0_le_mk_iff.mp (hκ.trans_eq (mk_out κ).symm)
  have hm : #(κ.out → Bool) = 2 ^ κ := by rw [mk_arrow, lift_id, lift_id, mk_bool, mk_out]
  obtain ⟨A, hA⟩ := le_mk_iff_exists_set.mp (hμ.trans_eq hm.symm)
  have hi : #κ.out ≤ #A := by rw [mk_out, hA]; exact hκμ
  have : LindelofSpace (Point κ.out) := lindelofDegree_eq_aleph0_iff.mp (lindelof_eq κ.out)
  have hl := isLindelof_iff_lindelofSpace.mp (isClosed_carrier isClosed_univ A).isLindelof
  have hv := vec hi (subset_univ A) hl
  have : Infinite (FortCard #κ.out) := FortCard.infinite (aleph0_le_mk _)
  refine ⟨carrier univ A ⊕ FortCard #κ.out, inferInstance, inferInstance, inferInstance, ?_⟩
  rw [hv, mk_univ, hm, hA, mk_out]

/-- A Lindelöf Hausdorff space with character and cellularity κ and maximal
possible size, density and weight at this character. -/
theorem exists_vec {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![κ, 2 ^ κ, 2 ^ κ, ℵ₀, κ, 2 ^ κ] :=
  exists_vec_of_le hκ (Cardinal.cantor κ).le le_rfl

assert_standard_axioms vec
assert_standard_axioms exists_vec_of_le
assert_standard_axioms exists_vec

end TopologyByExample.Cardinals.MarkedCube

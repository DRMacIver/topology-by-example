/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeModel
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Open sets containing all points supported on a countable set

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

namespace Model

variable {X D Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [Zero Y]
    (M : Model X D Y)

/-- Points vanishing outside S. -/
def part (S : Set D) := {x : X | support (M.f x) ⊆ S}

/-- On a countable set of coordinates the remaining product has a countable base. -/
theorem part_second [SecondCountableTopology Y] {S : Set D} (hs : S.Countable) :
    SecondCountableTopology (M.part S) := by
  classical
  have := hs.to_subtype
  let f (x : M.part S) (d : S) := M.f x.val d.val
  let g (y : S → Y) (d : D) := if hd : d ∈ S then y ⟨d, hd⟩ else 0
  have hg : Continuous g := by
    refine continuous_pi fun d ↦ ?_
    by_cases hd : d ∈ S
    · simp only [g, dite_eq_left hd]
      exact continuous_apply _
    simp only [g, dite_eq_right hd]
    exact continuous_const
  have he : g ∘ f = M.f ∘ Subtype.val := by
    funext x d
    by_cases hd : d ∈ S
    · simp [g, f, hd]
    simp only [comp_apply, g, dite_eq_right hd]
    exact Eq.symm (by_contra fun h ↦ hd (x.property h))
  have hi : IsEmbedding f := IsEmbedding.of_comp
    (continuous_pi fun d ↦ (M.eval d.val).comp continuous_subtypeVal) hg
    (he.symm ▸ M.embedding.comp IsEmbedding.subtypeVal)
  exact hi.secondCountableTopology

/-- An open cylinder around x whose tested coordinates determine membership
in a given open set. -/
theorem finite_tests {U : Set X} (ho : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ (W : Set X) (F : Finset D), IsOpen W ∧ x ∈ W ∧
      ∀ z ∈ W, ∀ y, EqOn (M.f y) (M.f z) (↑F) → y ∈ U := by
  obtain ⟨V, hv, rfl⟩ := M.embedding.isInducing.isOpen_iff.mp ho
  obtain ⟨F, N, hn, hs⟩ := isOpen_pi_iff.mp hv (M.f x) hx
  refine ⟨⋂ d ∈ F, (fun z ↦ M.f z d) ⁻¹' N d, F,
    isOpen_biInter_finset fun d hd ↦ (hn d hd).1.preimage (M.eval d),
    mem_iInter₂.mpr fun d hd ↦ (hn d hd).2, fun z hz y hy ↦ hs ?_⟩
  intro d hd
  rw [hy hd]
  exact mem_iInter₂.mp hz d hd

/-- Countably many cylinders suffice around the restricted space. -/
theorem fewer_tests [SecondCountableTopology Y] {S : Set D} (hs : S.Countable)
    {U : Set X} (ho : IsOpen U) (hu : M.part S ⊆ U) :
    ∃ T : Set D, T.Countable ∧
      ∀ z ∈ M.part S, ∀ y, EqOn (M.f y) (M.f z) T → y ∈ U := by
  have := M.part_second hs
  choose W F hw hz hf using fun x : M.part S ↦ M.finite_tests ho (hu x.property)
  let V (x : M.part S) := (Subtype.val : M.part S → X) ⁻¹' W x
  obtain ⟨C, hc, hcov⟩ := isLindelof_univ.elim_countable_subcover V
    (fun x ↦ (hw x).preimage continuous_subtypeVal)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hz x⟩)
  refine ⟨⋃ x ∈ C, ↑(F x), hc.biUnion fun x _ ↦ (F x).finite_toSet.countable,
    fun z h y he ↦ ?_⟩
  obtain ⟨x, hx, hh⟩ := mem_iUnion₂.mp (hcov (mem_univ (⟨z, h⟩ : M.part S)))
  exact hf x z hh y (he.mono (subset_iUnion₂_of_subset x hx subset_rfl))

end Model

end TopologyByExample.SparseCube

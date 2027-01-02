/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Parameters
public import TopologyByExample.Theorems.AlphaBranch.Branch
import all TopologyByExample.Theorems.GammaSelection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Spaces.PsiBranches

/-!
# Closed membership and indexed γ-selection

A space satisfies indexed open γ-selection exactly when every
orthogonal topology parametrized with closed membership sets has
α₂, equivalently α₄. In particular every continuous image in Cantor
space gives a branch compactification with α₂.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Orthogonal

open SelectionPrinciples

variable {X : Type*} [TopologicalSpace X] {S : Set X}

/-- The uniform α₄ test with closed membership sets is indexed
γ-selection on the parameter space. -/
theorem four_closed_iff :
    OnFamilies .four (fun U : Set S ↦ IsClosed U) ↔ IsEventualSelectionSet S := by
  constructor
  · intro h G ho he
    let V (i k) := ((Subtype.val : S → X) ⁻¹' G i k)ᶜ
    have hv (i k) : IsClosed (V i k) := ((ho i k).preimage continuous_subtypeVal).isClosed_compl
    have h' (x : S) (i) : ∀ᶠ k in atTop, x ∉ V i k :=
      (he x x.property i).mono fun _ hx ↦ not_not.mpr hx
    obtain ⟨g, hg⟩ := h.diagonal
      (fun _ h n ↦ (finite_Iic n).isClosed_biUnion fun i _ ↦ h i) V hv h'
    exact ⟨g, fun x hx ↦ (hg ⟨x, hx⟩).mono fun _ hi ↦ not_not.mp hi⟩
  intro h
  apply (two_iff_four (fun _ h n ↦ (finite_Iic n).isClosed_biUnion fun i _ ↦ h i)).mp
  refine two_of_diagonal fun V hv he ↦ ?_
  choose G ho hg using fun i k ↦ isOpen_induced_iff.mp (hv i k).isOpen_compl
  have h' (x : X) (hx : x ∈ S) (i) : ∀ᶠ k in atTop, x ∈ G i k :=
    (he ⟨x, hx⟩ i).mono fun k hk ↦ (hg i k).symm.subset hk
  obtain ⟨g, hg'⟩ := h G ho h'
  refine ⟨g, fun x ↦ (hg' x x.property).mono fun i hi ↦ ?_⟩
  exact (hg i _).subset (show x ∈ (Subtype.val : S → X) ⁻¹' G i (g i) from hi)

/-- Uniform α₂ gives the same exact test for closed memberships. -/
theorem two_closed_iff :
    OnFamilies .two (fun U : Set S ↦ IsClosed U) ↔ IsEventualSelectionSet S :=
  (two_iff_four (fun _ h n ↦ (finite_Iic n).isClosed_biUnion fun i _ ↦ h i)).trans
    four_closed_iff

end TopologyByExample.Alpha.Orthogonal

namespace TopologyByExample.Alpha.Branch

open Orthogonal PsiPartitions Ellentuck SelectionPrinciples

variable {T : Set Bits}

/-- Membership of any fixed node in a branch is clopen in the label. -/
theorem clopen_trace (m : ℕ) : IsClopen {x : T | m ∈ (branches T).trace x} := by
  let k := (FullTree.repr m).2
  have he : {x : T | m ∈ (branches T).trace x} =
      {x | prefixCode x.val k ∈ ({m} : Set ℕ)} := by
    ext x
    change m ∈ range (prefixCode x.val) ↔ prefixCode x.val k = m
    refine ⟨?_, fun h ↦ ⟨k, h⟩⟩
    rintro ⟨i, hi⟩
    have hk : k = i := by
      unfold k
      rw [← hi, FullTree.repr_length]
    rwa [hk]
  rw [he]
  exact ⟨isOpen_compl_iff.mp (branches.isOpen_codes ({m}ᶜ) k), branches.isOpen_codes _ _⟩

/-- Indexed γ-selection yields α₂ on the compactified branches of
every continuous image of the labels. -/
theorem two_image {X : Type*} [TopologicalSpace X] {S : Set X}
    (h : IsEventualSelectionSet S) {g : S → Bits} (hg : Continuous g) :
    Space .two (branches (range g)).compactum := by
  let A := branches (range g)
  have ht := two_closed_iff.mpr h (A.trace ∘ rangeFactorization g)
    fun m ↦ (clopen_trace m).isClosed.preimage hg.rangeFactorization
  rw [range_comp, rangeFactorization_surjective.range_eq, image_univ] at ht
  exact (Psi.space_iff_selects A.almostDisjoint (converges_iff _)).mpr (space_iff_zero.mp ht)

end TopologyByExample.Alpha.Branch

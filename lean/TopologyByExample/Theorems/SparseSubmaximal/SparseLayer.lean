/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmaximalExtent
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.Connectedness

/-!
# Refinements and monotone normality from the non-isolated points

Two conditions suffice to obtain a disjoint open refinement in
every subspace. Either the non-isolated points are countable in a
zero-dimensional space, or they have disjoint open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SubmaximalSpace

variable {X : Type*} [TopologicalSpace X]

/-- Outside a countable set of non-isolated points the traces
of open singletons cover any remainder of a refinement. -/
theorem ultra_subspace_of_countable [ZeroDimensionalSpace X]
    (h : {x : X | ¬ IsOpen ({x} : Set X)}.Countable) (S : Set X) :
    UltraparacompactSpace S := by
  have : ZeroDimensionalSpace S := zeroDimensionalSpace_of_isInducing .subtypeVal
  have hc := h.preimage (f := fun x : S ↦ x.val) Subtype.val_injective
  refine ultra_of_lindelof_part hc.isLindelof ?_
  intro x hx
  have ho : IsOpen ({x.val} : Set X) := by_contra hx
  have he : Subtype.val ⁻¹' ({x.val} : Set X) = ({x} : Set S) := by
    ext y
    exact Subtype.ext_iff.symm
  rw [← he]
  exact ho.preimage continuous_subtypeVal

/-- Countable extent suffices for hereditary paracompactness in
a zero-dimensional submaximal space. -/
theorem hereditary_of_countable_extent [ZeroDimensionalSpace X] (h : SubmaximalSpace X)
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : HereditarilyParacompactSpace X := by
  refine ⟨fun S ↦ ?_⟩
  have := ultra_subspace_of_countable (h.countable_nonisolated he) S
  have : StronglyParacompactSpace S := strong_of_ultra
  exact paracompact_of_strong

/-- With dense isolated points, a collectionwise Hausdorff
submaximal space separates all non-isolated points at once. -/
theorem disjoint_at_nonisolated [CollectionwiseHausdorffSpace X] (h : SubmaximalSpace X)
    (hd : DenseIsolatedPoints X) :
    ∃ U : X → Set X, (∀ x, IsOpen (U x)) ∧ (∀ x, x ∈ U x) ∧
      ∀ x y, ¬ IsOpen ({x} : Set X) → ¬ IsOpen ({y} : Set X) → x ≠ y → Disjoint (U x) (U y) := by
  classical
  let D := {x : X | IsOpen ({x} : Set X)}ᶜ
  obtain ⟨V,ho,hx,hp⟩ := CollectionwiseHausdorffSpace.expand D
    (h _ hd).isClosed_compl (h.discrete_compl hd)
  let U (x : X) := if hm : x ∈ D then V ⟨x,hm⟩ else univ
  refine ⟨U,fun x ↦ ?_,fun x ↦ ?_,fun x y hx hy hn ↦ ?_⟩
  · by_cases hm : x ∈ D
    · simpa [U,hm] using ho ⟨x,hm⟩
    simp [U,hm]
  · by_cases hm : x ∈ D
    · simpa [U,hm] using hx ⟨x,hm⟩
    simp [U,hm]
  rw [show U x = V ⟨x,hx⟩ from dite_eq_left hx,show U y = V ⟨y,hy⟩ from dite_eq_left hy]
  exact hp fun he ↦ hn (congrArg Subtype.val he)

/-- The disjoint expansion controls the monotone normality
operator at non-isolated points. Use singletons elsewhere. -/
theorem monotone_normal [T1Space X] [CollectionwiseHausdorffSpace X] (h : SubmaximalSpace X)
    (hd : DenseIsolatedPoints X) : MonotonicallyNormalSpace X := by
  classical
  obtain ⟨U,ho,hx,hp⟩ := h.disjoint_at_nonisolated hd
  let W (x : X) (A : Set X) := if IsOpen ({x} : Set X) then {x} else U x ∩ A
  have sub (x : X) (A : Set X) (ha : x ∈ A) : W x A ⊆ A := by
    unfold W
    split
    · exact singleton_subset_iff.mpr ha
    exact inter_subset_right
  refine { operator := ⟨W,?_,?_⟩ }
  · intro x A ha hm
    unfold W
    split
    · exact ⟨by assumption,mem_singleton _⟩
    exact ⟨(ho x).inter ha,hx x,hm⟩
  rintro x A _ ha y B _ hb ⟨z,hz,hw⟩
  by_cases he : IsOpen ({x} : Set X)
  · have hz' : z = x := by simpa [W,he] using hz
    exact Or.inl (hz' ▸ sub y B hb hw)
  by_cases he' : IsOpen ({y} : Set X)
  · have hz' : z = y := by simpa [W,he'] using hw
    exact Or.inr (hz' ▸ sub x A ha hz)
  rcases eq_or_ne x y with rfl | hn
  · exact Or.inr ha
  rw [show W x A = _ from ite_eq_right he] at hz
  rw [show W y B = _ from ite_eq_right he'] at hw
  exact (disjoint_left.mp (hp x y he he' hn) hz.1 hw.1).elim

end TopologyByExample.SubmaximalSpace

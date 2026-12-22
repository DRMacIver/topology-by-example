/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionOpenCovers
public import TopologyByExample.Theorems.FiniteComponentRange
import TopologyByExample.Theorems.StronglyConnectedHomology

/-!
# Countable dispersion sets and path components

A closed point outside the closure of a dispersion set forms a singleton
path component. Nonclosed points outside the dispersion set necessarily
specialise into it. Adjoining a point of each path component thus gives
a countable set that controls covers when there are countably many components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter Function
open scoped unitInterval

namespace TopologyByExample.PathDispersion

variable {X : Type*} [TopologicalSpace X]

/-- A path starting at a closed point outside the closure of the dispersion
set is constant. -/
theorem eq_of_path {D : Set X} (hd : IsTotallyDisconnected Dᶜ)
    {x y : X} (hx : IsClosed ({x} : Set X)) (hout : x ∉ closure D)
    (p : Path x y) : y = x := by
  have ho : IsOpen (p ⁻¹' {x}) := by
    refine isOpen_iff_forall_mem_open.mpr fun t ht ↦ ?_
    have ht' : p t = x := ht
    have hn : p ⁻¹' (closure D)ᶜ ∈ 𝓝 t :=
      (isClosed_closure.isOpen_compl.preimage p.continuous).mem_nhds
        (show p t ∉ closure D by rwa [ht'])
    obtain ⟨V, hsub, hv, htV, hconn⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
        (locallyConnectedSpace_of_orderTopology : LocallyConnectedSpace I) t _ hn
    have hs := hd (p '' V)
      (image_subset_iff.mpr (fun _ h hz ↦ hsub h (subset_closure hz)))
      (hconn.isPreconnected.image p p.continuous.continuousOn)
    exact ⟨V, fun u hu ↦ (hs (mem_image_of_mem p hu) (mem_image_of_mem p htV)).trans ht', hv, htV⟩
  have he := (show IsClopen (p ⁻¹' {x}) from ⟨hx.preimage p.continuous, ho⟩).eq_univ
    ⟨0, p.source⟩
  have ht : p 1 = x := (show (1 : I) ∈ p ⁻¹' {x} from he.symm ▸ mem_univ _)
  exact p.target.symm.trans ht

variable [HasCountableDispersionSet X]

section Countable

variable [Countable (ZerothHomotopy X)]

/-- A countable set such that every point is in its closure or specialises
to one of its members. -/
theorem exists_set :
    ∃ A : Set X, A.Countable ∧ ∀ x : X, x ∈ closure A ∨ ∃ y ∈ A, x ⤳ y := by
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  let f := surjInv (ZerothHomotopy.mk_surjective (X := X))
  refine ⟨D ∪ range f, hc.union (countable_range _), fun x ↦ ?_⟩
  by_cases hx : x ∈ closure D
  · exact Or.inl (closure_mono subset_union_left hx)
  by_cases hcl : IsClosed ({x} : Set X)
  · have he : ZerothHomotopy.mk x = ZerothHomotopy.mk (f (ZerothHomotopy.mk x)) :=
      (surjInv_eq ZerothHomotopy.mk_surjective _).symm
    obtain ⟨p⟩ : Joined x (f (ZerothHomotopy.mk x)) := Quotient.exact he
    exact Or.inl (subset_closure (Or.inr ⟨_, eq_of_path hd hcl hx p⟩))
  obtain ⟨y, hm, hne⟩ := not_subset.mp
    (mt isClosed_of_closure_subset hcl)
  exact Or.inr ⟨y, Or.inl (DispersionOpenCovers.punctured_subset hd
    (fun h ↦ hx (subset_closure h)) ⟨hm, hne⟩), specializes_iff_mem_closure.mpr hm⟩

/-- In an R₀ space the extra specialisations are already in the closure. -/
theorem separable [R0Space X] : SeparableSpace X := by
  obtain ⟨A, hc, hA⟩ := exists_set (X := X)
  refine ⟨⟨A, hc, fun x ↦ ?_⟩⟩
  rcases hA x with hx | ⟨y, hy, hxy⟩
  · exact hx
  exact closure_mono (singleton_subset_iff.mpr hy)
    (specializes_iff_mem_closure.mp hxy.symm)

/-- Countable dispersion and countably many path components imply weak Lindelöfness. -/
theorem weaklyLindelof : WeaklyLindelofSpace X := by
  obtain ⟨_, hc, hd⟩ := exists_set (X := X)
  exact DispersionOpenCovers.weaklyLindelof_of_countable hc hd

/-- A point-countable refinement gives a countable subcover. -/
theorem lindelof [MetaLindelofSpace X] : LindelofSpace X := by
  obtain ⟨_, hc, hd⟩ := exists_set (X := X)
  exact DispersionOpenCovers.lindelof_of_countable hc hd

/-- Disjoint open expansions of closed discrete sets are countable. -/
theorem countableExtent [CollectionwiseHausdorffSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  obtain ⟨_, hc, hd⟩ := exists_set (X := X)
  exact DispersionOpenCovers.countableExtent_of_countable hc hd

end Countable

section Paths

variable [PathPreconnectedSpace X]

omit [HasCountableDispersionSet X] in
private theorem single : Subsingleton (ZerothHomotopy X) := by
  constructor
  rintro ⟨x⟩ ⟨y⟩
  exact Quotient.sound (PathPreconnectedSpace.joined x y)

/-- A path-connected R₀ space with a countable dispersion set is separable. -/
theorem separable_of_path [R0Space X] : SeparableSpace X := by
  have := single (X := X)
  exact separable

/-- Weak Lindelöfness in the path-connected case. -/
theorem weaklyLindelof_of_path : WeaklyLindelofSpace X := by
  have := single (X := X)
  exact weaklyLindelof

/-- Lindelöfness in the path-connected case. -/
theorem lindelof_of_path [MetaLindelofSpace X] : LindelofSpace X := by
  have := single (X := X)
  exact lindelof

/-- Countable extent in the path-connected case. -/
theorem countableExtent_of_path [CollectionwiseHausdorffSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  have := single (X := X)
  exact countableExtent

end Paths

section Homology

variable [FinitelyGeneratedHomologySpace X]

/-- Finite generation of integral homology bounds the number of path components. -/
theorem separable_of_fg [R0Space X] : SeparableSpace X := by
  have := SatH.finite_zerothHomotopy_of_finitelyGeneratedHomology (X := X)
  exact separable

/-- Weak Lindelöfness from finitely generated integral homology. -/
theorem weaklyLindelof_of_fg : WeaklyLindelofSpace X := by
  have := SatH.finite_zerothHomotopy_of_finitelyGeneratedHomology (X := X)
  exact weaklyLindelof

/-- Lindelöfness from finitely generated integral homology. -/
theorem lindelof_of_fg [MetaLindelofSpace X] : LindelofSpace X := by
  have := SatH.finite_zerothHomotopy_of_finitelyGeneratedHomology (X := X)
  exact lindelof

/-- Countable extent from finitely generated integral homology. -/
theorem countableExtent_of_fg [CollectionwiseHausdorffSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  have := SatH.finite_zerothHomotopy_of_finitelyGeneratedHomology (X := X)
  exact countableExtent

end Homology

omit [HasCountableDispersionSet X] in
private theorem finite_of_euler [h : EulerCharacteristicZeroSpace X] :
    Finite (ZerothHomotopy X) := by
  obtain ⟨_, _, hf, _⟩ := h.out
  exact FiniteComponentRange.finite_of_finiteH0 ℚ (hf 0)

variable [EulerCharacteristicZeroSpace X]

/-- The Euler characteristic hypothesis supplies finite rank in degree zero. -/
theorem separable_of_euler [R0Space X] : SeparableSpace X := by
  have := finite_of_euler (X := X)
  exact separable

/-- Weak Lindelöfness from finite-dimensional rational homology in degree zero. -/
theorem weaklyLindelof_of_euler : WeaklyLindelofSpace X := by
  have := finite_of_euler (X := X)
  exact weaklyLindelof

/-- Lindelöfness from finite-dimensional rational homology in degree zero. -/
theorem lindelof_of_euler [MetaLindelofSpace X] : LindelofSpace X := by
  have := finite_of_euler (X := X)
  exact lindelof

/-- Countable extent from finite-dimensional rational homology in degree zero. -/
theorem countableExtent_of_euler [CollectionwiseHausdorffSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  have := finite_of_euler (X := X)
  exact countableExtent

end TopologyByExample.PathDispersion

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtremalTreeClusters
public import TopologyByExample.Theorems.CechCompleteCoordinates
public import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.ClopenRefinementObstruction

/-!
# Sequences whose disjoint parts have disjoint closures

Extremally disconnected spaces separate disjoint open sets by their closures.
In an F-space we use the same argument with cozero sets after shrinking the open
sets. In either case we work in an ambient space, allowing applications to
subspaces which need not inherit the ambient separation property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ExtremalTree

open Cardinal

universe u

variable {X : Type u} [TopologicalSpace X] {K : Set X}

private theorem separates_of_neighbourhoods {P : Set X → Prop} {x : ℕ → X} {U : ℕ → Set X}
    (hx : ∀ n, x n ∈ U n) (hd : Pairwise (fun m n ↦ Disjoint (U m) (U n)))
    (hp : ∀ S : Set ℕ, P (⋃ n ∈ S, U n))
    (hc : ∀ A B, P A → P B → Disjoint A B → Disjoint (closure A) (closure B)) :
    Separates x := by
  let W (S : Set ℕ) := ⋃ n ∈ S, U n
  have sub (S : Set ℕ) : x '' S ⊆ W S :=
    image_subset_iff.mpr fun n hn ↦ mem_iUnion₂.mpr ⟨n, hn, hx n⟩
  intro S T h
  have disj : Disjoint (W S) (W T) := by
    refine disjoint_left.mpr fun _ hS hT ↦ ?_
    obtain ⟨m, hm, hy⟩ := mem_iUnion₂.mp hS
    obtain ⟨n, hn, hz⟩ := mem_iUnion₂.mp hT
    exact disjoint_left.mp (hd (fun he ↦ disjoint_left.mp h (he ▸ hm) hn)) hy hz
  exact (hc _ _ (hp S) (hp T) disj).mono (closure_mono (sub S)) (closure_mono (sub T))

/-- A sequence witnessing the separation property in a countably compact subset of an
extremally disconnected Hausdorff space. -/
theorem sequence_of_extremallyDisconnected [T2Space X] [ExtremallyDisconnected X]
    (hk : IsCountablyCompact K) (hi : K.Infinite) :
    ∃ x : ℕ → X, (∀ n, x n ∈ K) ∧ Separates x := by
  obtain ⟨x, U, hx, ho, hu, hd⟩ := ExtremalCompactness.disjoint_opens hk hi
  exact ⟨x, hx, separates_of_neighbourhoods (P := IsOpen) hu hd
    (fun _ ↦ isOpen_biUnion fun n _ ↦ ho n)
    (fun _ _ ha hb h ↦ ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen h ha hb)⟩

private theorem closure_cozero [FSpace X] (A B : Set X)
    (ha : IsCozero A) (hb : IsCozero B) (hd : Disjoint A B) :
    Disjoint (closure A) (closure B) := by
  have repr (S : Set X) (h : IsCozero S) : ∃ f : C(X, ℝ), {x | f x ≠ 0} = S := by
    obtain ⟨f, hf, he⟩ := h
    refine ⟨⟨f, hf⟩, ?_⟩
    change (f ⁻¹' {0})ᶜ = _
    rw [he, compl_compl]
  obtain ⟨f, rfl⟩ := repr A ha
  obtain ⟨g, rfl⟩ := repr B hb
  exact FSpace.out f g hd

/-- A continuous image of the subset in a completely regular Hausdorff space supplies
the needed cozero neighbourhoods whenever the image is infinite. -/
theorem sequence_of_image [FSpace X] {Y : Type*} [TopologicalSpace Y] [T2Space Y]
    [CompletelyRegularSpace Y] {f : X → Y} (hf : Continuous f) (hk : IsCountablyCompact K)
    (hi : (f '' K).Infinite) :
    ∃ x : ℕ → X, (∀ n, x n ∈ K) ∧ Separates x := by
  obtain ⟨y, U, hy, ho, hu, hd⟩ := ExtremalCompactness.disjoint_opens (hk.image hf) hi
  choose x hx he using hy
  choose V hv hs ht using fun n ↦ exists_cozero_of_lindelof
    isCompact_singleton.isLindelof (ho n) (singleton_subset_iff.mpr (hu n))
  have hmem (n) : x n ∈ f ⁻¹' V n := hs n (he n)
  refine ⟨x, hx, separates_of_neighbourhoods hmem
    (fun i j hij ↦ ((hd hij).mono (ht i) (ht j)).preimage f) ?_ closure_cozero⟩
  intro S
  rw [← sUnion_image]
  exact isCozero_sUnion ((to_countable S).image _) (forall_mem_image.mpr fun n _ ↦
    (hv n).preimage hf)

/-- A functionally Hausdorff F-space suffices. The evaluation map into a power of
the real line is a continuous injection. -/
theorem sequence_of_fSpace [FunctionallyHausdorffSpace X] [FSpace X]
    (hk : IsCountablyCompact K) (hi : K.Infinite) :
    ∃ x : ℕ → X, (∀ n, x n ∈ K) ∧ Separates x := by
  let e (x : X) (f : C(X, ℝ)) := f x
  have hc : Continuous e := continuous_pi fun f ↦ f.continuous
  have he : Function.Injective e := by
    intro x y h
    by_contra hne
    obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp ‹_› x y hne
    exact hf (congrFun h f)
  exact sequence_of_image hc hk (hi.image he.injOn)

/-- Disjointness of closures in the ambient space passes to any subspace containing
the sequence. -/
theorem Separates.subtype {x : ℕ → X} (hx : Separates x) (h : ∀ n, x n ∈ K) :
    Separates (fun n ↦ (⟨x n, h n⟩ : K)) := by
  let a := fun n ↦ (⟨x n, h n⟩ : K)
  have sub (S : Set ℕ) : closure (a '' S) ⊆ Subtype.val ⁻¹' closure (x '' S) :=
    closure_minimal (image_subset_iff.mpr fun _ hn ↦ subset_closure (mem_image_of_mem _ hn))
      (isClosed_closure.preimage continuous_subtypeVal)
  exact fun S T hd ↦ ((hx S T hd).preimage _).mono (sub S) (sub T)

/-- Normality is only needed on the countably compact subset under consideration. -/
theorem power_le_of_subspace [NormalSpace K] {I : Type} [LinearOrder I] [WellFoundedLT I]
    (c : Coding I) (hk : IsCountablyCompact K)
    (h : ∃ x : ℕ → X, (∀ n, x n ∈ K) ∧ Separates x) : lift.{u} (2 ^ #I) ≤ #K := by
  have : CountablyCompactSpace K := isCountablyCompact_iff_countablyCompactSpace.mp hk
  obtain ⟨x, hx, hs⟩ := h
  exact power_le_of_sequence c (hs.subtype hx)

end TopologyByExample.ExtremalTree

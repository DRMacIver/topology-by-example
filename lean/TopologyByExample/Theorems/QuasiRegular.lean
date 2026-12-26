/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.ConnectednessExtremes
import Mathlib.Tactic.TypeStar

/-!
# Quasi-regularity under subspaces, sums and products

Quasi-regularity passes to both open and dense subspaces. It is preserved
by arbitrary products and reflected by their nonempty products.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.QuasiRegularSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every regular space is quasi-regular. -/
theorem of_regular [RegularSpace X] : QuasiRegularSpace X :=
  FeeblyCompactBaire.quasiRegular_of_regularSpace

/-- A dense set of isolated closed points suffices for quasi-regularity. -/
theorem of_dense_clopen (hd : Dense {x : X | IsClopen ({x} : Set X)}) : QuasiRegularSpace X := by
  intro U hu hne
  obtain ⟨x, hx, hc⟩ := hd.inter_open_nonempty _ hu hne
  have hc : IsClopen ({x} : Set X) := hc
  exact ⟨{x}, hc.isOpen, singleton_nonempty _,
    hc.isClosed.closure_eq.subset.trans (singleton_subset_iff.mpr hx)⟩

/-- In a quasi-regular space every isolated point is closed. -/
theorem isClosed_singleton (h : QuasiRegularSpace X) {x : X} (hx : IsOpen ({x} : Set X)) :
    IsClosed ({x} : Set X) := by
  obtain ⟨V, -, ⟨y, hy⟩, hs⟩ := h _ hx (singleton_nonempty _)
  have hyx : y = x := hs (subset_closure hy)
  exact isClosed_of_closure_subset
    ((closure_mono (singleton_subset_iff.mpr (hyx ▸ hy))).trans hs)

/-- Quasi-regular hyperconnected spaces are indiscrete. -/
theorem indiscrete_of_preirreducible [PreirreducibleSpace X] (h : QuasiRegularSpace X) :
    IndiscreteTopology X := by
  have key (x y : X) : x ⤳ y := specializes_iff_forall_open.mpr fun U ho hy ↦ by
    obtain ⟨V, hv, hn, hs⟩ := h U ho ⟨y, hy⟩
    exact hs (hv.dense hn x)
  exact IndiscreteTopology.of_forall_inseparable fun x y ↦
    inseparable_iff_specializes_and.mpr ⟨key x y, key y x⟩

/-- Quasi-regular ultraconnected spaces are indiscrete. -/
theorem indiscrete_of_ultraconnected [UltraconnectedSpace X] (h : QuasiRegularSpace X) :
    IndiscreteTopology X := by
  have key (x y : X) : x ⤳ y := specializes_iff_forall_open.mpr fun U ho hy ↦ by
    obtain ⟨V, -, ⟨v, hv⟩, hs⟩ := h U ho ⟨y, hy⟩
    obtain ⟨z, hxz, hvz⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x v
    have hz := hs (closure_mono (singleton_subset_iff.mpr hv) hvz)
    exact by_contra fun hx ↦
      closure_minimal (singleton_subset_iff.mpr hx) ho.isClosed_compl hxz hz
  exact IndiscreteTopology.of_forall_inseparable fun x y ↦
    inseparable_iff_specializes_and.mpr ⟨key x y, key y x⟩

/-- Open subspaces inherit quasi-regularity. -/
theorem of_openEmbedding (h : QuasiRegularSpace Y) {f : X → Y} (hf : IsOpenEmbedding f) :
    QuasiRegularSpace X := by
  intro U hu hn
  obtain ⟨V, hv, ⟨y, hy⟩, hs⟩ := h _ (hf.isOpenMap U hu) (hn.image f)
  obtain ⟨x, -, rfl⟩ := hs (subset_closure hy)
  refine ⟨_, hv.preimage hf.continuous, ⟨x, hy⟩, (hf.continuous.closure_preimage_subset V).trans ?_⟩
  exact (preimage_mono hs).trans (hf.injective.preimage_image U).subset

/-- Dense subspaces inherit quasi-regularity. -/
theorem of_denseEmbedding (h : QuasiRegularSpace Y) {f : X → Y} (hf : IsInducing f)
    (hd : DenseRange f) : QuasiRegularSpace X := by
  rintro U hu ⟨x, hx⟩
  obtain ⟨W, hw, rfl⟩ := hf.isOpen_iff.mp hu
  obtain ⟨V, hv, hn, hs⟩ := h W hw ⟨f x, hx⟩
  obtain ⟨_, hy, y, rfl⟩ := (show Dense (range f) from hd).inter_open_nonempty V hv hn
  exact ⟨_, hv.preimage hf.continuous, ⟨y, hy⟩,
    (hf.continuous.closure_preimage_subset V).trans (preimage_mono hs)⟩

/-- Homeomorphism invariance of quasi-regularity. -/
theorem invariant (e : X ≃ₜ Y) : QuasiRegularSpace X ↔ QuasiRegularSpace Y :=
  ⟨fun h ↦ h.of_openEmbedding e.symm.isOpenEmbedding,
    fun h ↦ h.of_openEmbedding e.isOpenEmbedding⟩

/-- A disjoint sum is quasi-regular exactly when both summands are. -/
theorem sum_iff : QuasiRegularSpace (X ⊕ Y) ↔ QuasiRegularSpace X ∧ QuasiRegularSpace Y := by
  refine ⟨fun h ↦ ⟨h.of_openEmbedding IsOpenEmbedding.inl, h.of_openEmbedding IsOpenEmbedding.inr⟩,
    ?_⟩
  rintro ⟨hX, hY⟩ U hu ⟨x | y, h⟩
  · obtain ⟨V, hv, hn, hs⟩ := hX _ (hu.preimage continuous_inl) ⟨x, h⟩
    exact ⟨_, isOpenMap_inl V hv, hn.image _,
      (closure_minimal (image_mono subset_closure) (isClosedMap_inl _ isClosed_closure)).trans
        (image_subset_iff.mpr hs)⟩
  · obtain ⟨V, hv, hn, hs⟩ := hY _ (hu.preimage continuous_inr) ⟨y, h⟩
    exact ⟨_, isOpenMap_inr V hv, hn.image _,
      (closure_minimal (image_mono subset_closure) (isClosedMap_inr _ isClosed_closure)).trans
        (image_subset_iff.mpr hs)⟩

/-- The product of two quasi-regular spaces is quasi-regular. -/
theorem prod (hX : QuasiRegularSpace X) (hY : QuasiRegularSpace Y) :
    QuasiRegularSpace (X × Y) := by
  rintro U hu ⟨⟨x, y⟩, h⟩
  obtain ⟨A, B, ha, hx, hb, hy, hs⟩ := mem_nhds_prod_iff'.mp (hu.mem_nhds h)
  obtain ⟨V, hv, hnv, hsv⟩ := hX A ha ⟨x, hx⟩
  obtain ⟨W, hw, hnw, hsw⟩ := hY B hb ⟨y, hy⟩
  refine ⟨_, hv.prod hw, hnv.prod hnw, ?_⟩
  rw [closure_prod_eq]
  exact (prod_mono hsv hsw).trans hs

/-- A nonempty product reflects quasi-regularity onto its first factor. -/
theorem fst [Nonempty Y] (h : QuasiRegularSpace (X × Y)) : QuasiRegularSpace X := by
  rintro U hu ⟨x, hx⟩
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨V, hv, ⟨⟨a, b⟩, hab⟩, hsv⟩ := h _ (hu.preimage continuous_fst) ⟨(x, y), hx⟩
  obtain ⟨A, B, ha, hxa, -, hyb, hs⟩ := mem_nhds_prod_iff'.mp (hv.mem_nhds hab)
  refine ⟨A, ha, ⟨a, hxa⟩, fun z hz ↦ @hsv (z, b) (closure_mono hs ?_)⟩
  rw [closure_prod_eq]
  exact ⟨hz, subset_closure hyb⟩

/-- A nonempty product is quasi-regular exactly when both factors are. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    QuasiRegularSpace (X × Y) ↔ QuasiRegularSpace X ∧ QuasiRegularSpace Y :=
  ⟨fun h ↦ ⟨h.fst, ((invariant (Homeomorph.prodComm X Y)).mp h).fst⟩,
    fun h ↦ h.1.prod h.2⟩

/-- Arbitrary products of quasi-regular spaces are quasi-regular. -/
theorem pi {ι : Type*} {A : ι → Type*} [∀ i, TopologicalSpace (A i)]
    (h : ∀ i, QuasiRegularSpace (A i)) : QuasiRegularSpace (∀ i, A i) := by
  classical
  rintro U hu ⟨x, hx⟩
  obtain ⟨s, V, hv, hs⟩ := isOpen_pi_iff.mp hu x hx
  have shrink (i : ι) : ∃ W : Set (A i), IsOpen W ∧ W.Nonempty ∧
      (i ∈ s → closure W ⊆ V i) := by
    by_cases hi : i ∈ s
    · obtain ⟨W, hw, hn, hsub⟩ := h i (V i) (hv i hi).1 ⟨x i, (hv i hi).2⟩
      exact ⟨W, hw, hn, fun _ ↦ hsub⟩
    exact ⟨univ, isOpen_univ, ⟨x i, mem_univ _⟩, fun hi' ↦ (hi hi').elim⟩
  choose W hw hn hsub using shrink
  choose y hy using hn
  exact ⟨_, isOpen_set_pi s.finite_toSet (fun i _ ↦ hw i), ⟨y, fun i _ ↦ hy i⟩,
    fun z hz ↦ hs (fun i hi ↦ hsub i hi (mem_closure_pi.mp hz i hi))⟩

/-- A countable power is quasi-regular exactly when its base is. -/
theorem power_iff : QuasiRegularSpace (ℕ → X) ↔ QuasiRegularSpace X := by
  refine ⟨?_, fun h ↦ pi fun _ ↦ h⟩
  rintro h U hu ⟨x, hx⟩
  obtain ⟨W, hw, ⟨y, hy⟩, hs⟩ := h _ (hu.preimage (continuous_apply 0)) ⟨fun _ ↦ x, hx⟩
  obtain ⟨s, V, hv, hsub⟩ := isOpen_pi_iff.mp hw y hy
  by_cases h0 : 0 ∈ s
  · refine ⟨V 0, (hv 0 h0).1, ⟨y 0, (hv 0 h0).2⟩, fun z hz ↦ ?_⟩
    have hm : Function.update y 0 z ∈ closure ((s : Set ℕ).pi V) := by
      refine mem_closure_pi.mpr fun i hi ↦ ?_
      by_cases hi0 : i = 0
      · subst i
        simpa using hz
      simpa [hi0] using subset_closure (hv i hi).2
    simpa using hs (closure_mono hsub hm)
  · refine ⟨univ, isOpen_univ, ⟨x, mem_univ _⟩, fun z _ ↦ ?_⟩
    have hm : Function.update y 0 z ∈ (s : Set ℕ).pi V := fun i hi ↦ by
      have hi0 : i ≠ 0 := fun h ↦ h0 (h ▸ hi)
      simpa [hi0] using (hv i hi).2
    simpa using hs (subset_closure (hsub hm))

end TopologyByExample.QuasiRegularSpace

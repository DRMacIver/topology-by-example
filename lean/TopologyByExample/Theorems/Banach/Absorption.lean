/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnknotControl
public import Mathlib.Topology.Compactness.SigmaCompact
import Mathlib.Topology.UniformSpace.Compact

/-!
# Compact absorption and approximation at the boundary

We use a relative form of compact absorption on compact metrizable spaces.
A countable union of compacta can be avoided by maps near the identity.
Conversely the whole space can be embedded in that union near the identity,
while fixing any prescribed compact subset of it. These conditions are
topological and suffice for a relative back-and-forth construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology Filter Uniformity

namespace TopologyByExample.Banach

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A σ-compact boundary allowing both approximation from the complement
and relative embedding into the boundary. Closeness is measured by open
neighbourhoods of the diagonal. -/
structure IsAbsorbingBoundary (B : Set X) : Prop where
  /-- The boundary has a countable compact cover. -/
  sigmaCompact : IsSigmaCompact B
  /-- The identity can be approximated by maps missing the whole boundary. -/
  avoid : ∀ U : Set (X × X), IsOpen U → (∀ x, (x, x) ∈ U) →
    ∃ f : X → X, Continuous f ∧ (∀ x, f x ∉ B) ∧ ∀ x, (f x, x) ∈ U
  /-- A relative embedding into the boundary can approximate the identity. -/
  absorb : ∀ C : Set X, IsCompact C → C ⊆ B →
    ∀ U : Set (X × X), IsOpen U → (∀ x, (x, x) ∈ U) →
    ∃ f : X → X, IsEmbedding f ∧ (∀ x, f x ∈ B) ∧ EqOn f id C ∧ ∀ x, (f x, x) ∈ U

namespace IsAbsorbingBoundary

/-- To verify the conditions on a compact metric space one can work with
a constant uniform error. -/
theorem of_metric {M : Type*} [MetricSpace M] [CompactSpace M] {B : Set M}
    (hs : IsSigmaCompact B)
    (ha : ∀ ε : ℝ, 0 < ε → ∃ f : M → M, Continuous f ∧
      (∀ x, f x ∉ B) ∧ ∀ x, dist (f x) x < ε)
    (hb : ∀ C : Set M, IsCompact C → C ⊆ B → ∀ ε : ℝ, 0 < ε →
      ∃ f : M → M, IsEmbedding f ∧ (∀ x, f x ∈ B) ∧ EqOn f id C ∧
        ∀ x, dist (f x) x < ε) : IsAbsorbingBoundary B := by
  have hu {U : Set (M × M)} (ho : IsOpen U) (hd : ∀ x, (x, x) ∈ U) : U ∈ 𝓤 M := by
    rw [compactSpace_uniformity, mem_iSup]
    exact fun x ↦ ho.mem_nhds (hd x)
  refine ⟨hs, fun U ho hd ↦ ?_, fun C hc hC U ho hd ↦ ?_⟩
  · obtain ⟨ε, hε, h⟩ := Metric.mem_uniformity_dist.mp (hu ho hd)
    obtain ⟨f, hf, hm, he⟩ := ha ε hε
    exact ⟨f, hf, hm, fun x ↦ h (he x)⟩
  · obtain ⟨ε, hε, h⟩ := Metric.mem_uniformity_dist.mp (hu ho hd)
    obtain ⟨f, hf, hm, hfix, he⟩ := hb C hc hC ε hε
    exact ⟨f, hf, hm, hfix, fun x ↦ h (he x)⟩

/-- These approximation properties are preserved by homeomorphisms. -/
theorem image {B : Set X} (h : IsAbsorbingBoundary B) (e : X ≃ₜ Y) :
    IsAbsorbingBoundary (e '' B) := by
  have hp : Continuous (fun p : X × X ↦ (e p.1, e p.2)) :=
    (e.continuous.comp continuous_fst).prodMk (e.continuous.comp continuous_snd)
  refine ⟨h.sigmaCompact.image e.continuous, fun U ho hd ↦ ?_, fun C hc hC U ho hd ↦ ?_⟩
  · obtain ⟨f, hf, hm, he⟩ := h.avoid _ (ho.preimage hp) fun x ↦ hd (e x)
    refine ⟨e ∘ f ∘ e.symm, e.continuous.comp (hf.comp e.symm.continuous),
      fun y hy ↦ hm (e.symm y) ((e.injective.mem_set_image).mp hy), fun y ↦ ?_⟩
    simpa only [mem_preimage, e.apply_symm_apply, Function.comp_apply] using he (e.symm y)
  · have hs : e.symm '' C ⊆ B := by
      rw [e.image_symm]
      exact fun x hx ↦ e.injective.mem_set_image.mp (hC hx)
    obtain ⟨f, hf, hm, hfix, he⟩ := h.absorb _ (hc.image e.symm.continuous) hs _
      (ho.preimage hp) fun x ↦ hd (e x)
    refine ⟨e ∘ f ∘ e.symm, e.isEmbedding.comp (hf.comp e.symm.isEmbedding),
      fun y ↦ mem_image_of_mem _ (hm (e.symm y)), ?_, fun y ↦ ?_⟩
    · intro y hy
      exact (congrArg e (hfix (mem_image_of_mem e.symm hy))).trans (e.apply_symm_apply y)
    · simpa only [mem_preimage, e.apply_symm_apply, Function.comp_apply] using he (e.symm y)

open Unknot

/-- Compact subsets of either part of the decomposition are Z-sets. -/
theorem isZSet {B A : Set Cube} (h : IsAbsorbingBoundary B) (ha : IsCompact A)
    (hs : A ⊆ B ∨ A ⊆ Bᶜ) : IsZSet A := by
  refine isZSet_iff.mpr ⟨ha.isClosed, fun D ε hε ↦ ?_⟩
  have ho := isOpen_close (X := Cube × Cube) continuous_fst continuous_snd D ε
  have hd (x) := Close.refl D hε x
  rcases hs with hs | hs
  · obtain ⟨f, hf, hm, he⟩ := h.avoid _ ho hd
    exact ⟨f, hf, fun x hx ↦ hm x (hs hx), he⟩
  · obtain ⟨f, hf, hm, -, he⟩ := h.absorb ∅ isCompact_empty (empty_subset _) _ ho hd
    exact ⟨f, hf.continuous, fun x hx ↦ hs hx (hm x), he⟩

end IsAbsorbingBoundary

end TopologyByExample.Banach

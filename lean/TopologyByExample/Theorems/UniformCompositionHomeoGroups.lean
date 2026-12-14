/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.UniformSpace.CompactConvergence

/-!
# Discontinuous composition from uniformly small homeomorphisms

Suppose that `X` embeds in a uniform space `Y`. A compact-open neighbourhood of the identity of
`Homeo(X)` contains every homeomorphism that is uniformly close to the identity on a suitable
compact set, measured in `Y`. If, for every compact set and every entourage, two such
homeomorphisms `g` and `f` can be found whose composite moves a fixed point `x` out of a fixed
neighbourhood, then composition is not continuous at the identity.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Uniformity

namespace TopologyByExample.HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [UniformSpace Y]

/-- If pairs of homeomorphisms uniformly close to the identity on any prescribed compact set
(measured through an inducing map into a uniform space) can always be composed to move a point
out of a fixed open neighbourhood, then `Homeo(X)` is not a topological group in the
compact-open topology. -/
theorem not_compactOpenHomeoGroup_of_uniform_composition {e : X → Y}
    (he : IsInducing e) (x : X) {W : Set X} (hW : IsOpen W) (hxW : x ∈ W)
    (H : ∀ K : Set X, IsCompact K → ∀ V ∈ 𝓤 Y, ∃ g f : X ≃ₜ X,
      (∀ k ∈ K, (e (g k), e k) ∈ V) ∧ (∀ k ∈ K, (e (f k), e k) ∈ V) ∧ f (g x) ∉ W) :
    ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hc : Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) := h.continuous_comp
  let B : Set (X ≃ₜ X) := Homeomorph.toContinuousMap ⁻¹' {φ : C(X, X) | φ x ∈ W}
  have hB : IsOpen B :=
    (hW.preimage (continuous_eval_const x)).preimage continuous_induced_dom
  have hpre := isOpen_prod_iff.mp (hB.preimage hc) (Homeomorph.refl X) (Homeomorph.refl X)
    (by simp [B, hxW])
  obtain ⟨A₁, A₂, hA₁, hA₂, h₁, h₂, hsub⟩ := hpre
  obtain ⟨O, hO, hOA⟩ := isOpen_induced_iff.mp (hA₁.inter hA₂)
  have hrefl : (Homeomorph.refl X).toContinuousMap ∈ O := by
    have : Homeomorph.refl X ∈ A₁ ∩ A₂ := ⟨h₁, h₂⟩
    rw [← hOA] at this
    exact this
  let eC : C(X, Y) := ⟨e, he.continuous⟩
  have hι := ContinuousMap.isInducing_postcomp (X := X) eC he
  have hO' : O ∈ 𝓝 (Homeomorph.refl X).toContinuousMap := hO.mem_nhds hrefl
  rw [hι.nhds_eq_comap] at hO'
  obtain ⟨P, hP, hPO⟩ := mem_comap.mp hO'
  obtain ⟨⟨K, V⟩, ⟨hK, hV⟩, hKV⟩ :=
    (nhds_basis_uniformity (ContinuousMap.hasBasis_compactConvergenceUniformity)).mem_iff.mp hP
  obtain ⟨g, f, hg, hf, hfg⟩ := H K hK V hV
  have hmem (φ : X ≃ₜ X) (hφ : ∀ k ∈ K, (e (φ k), e k) ∈ V) : φ ∈ A₁ ∩ A₂ := by
    rw [← hOA]
    apply hPO
    apply hKV
    exact hφ
  have hgf : (g, f) ∈ A₁ ×ˢ A₂ := ⟨(hmem g hg).1, (hmem f hf).2⟩
  exact hfg (hsub hgf)

variable {X : Type*} [TopologicalSpace X]

/-- If, for every finite family of compact-open conditions satisfied by the identity, two
homeomorphisms satisfying them can be composed to move a point out of a fixed open
neighbourhood, then `Homeo(X)` is not a topological group in the compact-open topology. -/
theorem not_compactOpenHomeoGroup_of_composition (x : X) {W : Set X} (hW : IsOpen W)
    (hxW : x ∈ W)
    (H : ∀ P : Set (Set X × Set X), P.Finite → (∀ p ∈ P, IsCompact p.1 ∧ IsOpen p.2 ∧ p.1 ⊆ p.2) →
      ∃ g f : X ≃ₜ X, (∀ p ∈ P, MapsTo g p.1 p.2) ∧ (∀ p ∈ P, MapsTo f p.1 p.2) ∧
        f (g x) ∉ W) :
    ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hc : Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) := h.continuous_comp
  let B : Set (X ≃ₜ X) := Homeomorph.toContinuousMap ⁻¹' {φ : C(X, X) | φ x ∈ W}
  have hB : IsOpen B :=
    (hW.preimage (continuous_eval_const x)).preimage continuous_induced_dom
  have hpre := isOpen_prod_iff.mp (hB.preimage hc) (Homeomorph.refl X) (Homeomorph.refl X)
    (by simp [B, hxW])
  obtain ⟨A₁, A₂, hA₁, hA₂, h₁, h₂, hsub⟩ := hpre
  obtain ⟨O, hO, hOA⟩ := isOpen_induced_iff.mp (hA₁.inter hA₂)
  have hrefl : (Homeomorph.refl X).toContinuousMap ∈ O := by
    have : Homeomorph.refl X ∈ A₁ ∩ A₂ := ⟨h₁, h₂⟩
    rw [← hOA] at this
    exact this
  rw [ContinuousMap.compactOpen_eq] at hO
  have hbasis := TopologicalSpace.isTopologicalBasis_of_subbasis (s := Set.image2
    (fun (K : Set X) (U : Set X) ↦ {f : C(X, X) | MapsTo f K U})
    {K | IsCompact K} {U | IsOpen U}) rfl
  obtain ⟨_, ⟨S, ⟨hSfin, hSsub⟩, rfl⟩, hreflS, hSO⟩ := hbasis.isOpen_iff.1 hO _ hrefl
  have hch : ∀ t ∈ S, ∃ p : Set X × Set X,
      IsCompact p.1 ∧ IsOpen p.2 ∧ t = {f : C(X, X) | MapsTo f p.1 p.2} := by
    intro t ht
    obtain ⟨K, hK, U, hU, rfl⟩ := hSsub ht
    exact ⟨(K, U), hK, hU, rfl⟩
  choose! φ hφ using hch
  have hP : ∀ p ∈ φ '' S, IsCompact p.1 ∧ IsOpen p.2 ∧ p.1 ⊆ p.2 := by
    rintro _ ⟨t, ht, rfl⟩
    refine ⟨(hφ t ht).1, (hφ t ht).2.1, fun y hy ↦ ?_⟩
    have hid := hreflS t ht
    rw [(hφ t ht).2.2] at hid
    exact hid hy
  obtain ⟨g, f, hg, hf, hfg⟩ := H _ (hSfin.image φ) hP
  have hmem (ψ : X ≃ₜ X) (hψ : ∀ p ∈ φ '' S, MapsTo ψ p.1 p.2) : ψ ∈ A₁ ∩ A₂ := by
    rw [← hOA]
    apply hSO
    intro t ht
    rw [(hφ t ht).2.2]
    exact hψ _ ⟨t, ht, rfl⟩
  have hgf : (g, f) ∈ A₁ ×ˢ A₂ := ⟨(hmem g hg).1, (hmem f hf).2⟩
  exact hfg (hsub hgf)

end TopologyByExample.HomeoGroups

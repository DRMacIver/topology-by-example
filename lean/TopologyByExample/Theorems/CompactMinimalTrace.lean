/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Minimal points and limiting basic-open traces in a compact subspace

A minimal point has finite witnesses to each basic open containing it. Such
witnesses also ensure that a stabilising pattern of membership in basic opens
is realised by a cluster point of the sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.SecondScott

variable {X : Type*} [TopologicalSpace X] {K : Set X} {b : ℕ → Set X}

/-- Each point of a compact T₀ subspace has a minimal point below it. -/
theorem exists_minimal_below [T0Space X] (hK : IsCompact K) {x : X} (hx : x ∈ K) :
    ∃ y ∈ K, SpecLE y x ∧ ∀ z ∈ K, SpecLE z y → z = y := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let a : K := ⟨x, hx⟩
  obtain ⟨y, hy, hc⟩ := (isClosed_closure (s := ({a} : Set K))).exists_closed_singleton
    ⟨a, subset_closure (mem_singleton a)⟩
  refine ⟨y, y.property, specLE_iff_specializes.mpr
    (IsInducing.subtypeVal.specializes_iff.mpr (specializes_iff_mem_closure.mpr hy)), ?_⟩
  intro z hz hzy
  have h : y ⤳ (⟨z, hz⟩ : K) :=
    IsInducing.subtypeVal.specializes_iff.mp (specLE_iff_specializes.mp hzy)
  exact congrArg Subtype.val (show (⟨z, hz⟩ : K) = y from
    closure_minimal Subset.rfl hc (specializes_iff_mem_closure.mp h))

/-- A cluster point realises the stabilised membership pattern if each eventual
membership has a finite cover of its complement by eventually avoided opens. -/
theorem exists_limit_trace (hK : IsCompact K) (hb : IsTopologicalBasis (range b))
    {y : ℕ → X} (hy : ∀ n, y n ∈ K)
    (hst : ∀ i, (∀ᶠ n in atTop, y n ∈ b i) ∨ (∀ᶠ n in atTop, y n ∉ b i))
    (hc : ∀ i, (∀ᶠ n in atTop, y n ∈ b i) →
      ∃ s : Finset ℕ, K \ b i ⊆ ⋃ j ∈ s, b j ∧ ∀ j ∈ s, ∀ᶠ n in atTop, y n ∉ b j) :
    ∃ z ∈ K, ∀ i, z ∈ b i ↔ ∀ᶠ n in atTop, y n ∈ b i := by
  obtain ⟨z, hz, hcl⟩ := hK.exists_mapClusterPt_of_frequently
    (show ∃ᶠ n in atTop, y n ∈ K from (Eventually.of_forall hy).frequently)
  have hf (i : ℕ) (hi : z ∈ b i) : ∃ᶠ n in atTop, y n ∈ b i :=
    mapClusterPt_iff_frequently.mp hcl _ ((hb.isOpen (mem_range_self i)).mem_nhds hi)
  refine ⟨z, hz, fun i ↦ ⟨fun hi ↦ (hst i).resolve_right (hf i hi), fun hi ↦ ?_⟩⟩
  by_contra hzi
  obtain ⟨s, hcov, hav⟩ := hc i hi
  obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp (hcov ⟨hz, hzi⟩)
  exact hf j hzj (hav j hj)

/-- The complement of a basic open containing a minimal point of a compact set
has a finite basic cover relative to the compact set avoiding that point. -/
theorem minimal_finite_cover (hK : IsCompact K) (hb : IsTopologicalBasis (range b))
    {y : X} (hmin : ∀ z ∈ K, SpecLE z y → z = y) {i : ℕ} (hi : y ∈ b i) :
    ∃ s : Finset ℕ, K \ b i ⊆ ⋃ j ∈ s, b j ∧ ∀ j ∈ s, y ∉ b j := by
  have hcov : K \ b i ⊆ ⋃ j ∈ {j | y ∉ b j}, b j := by
    rintro z ⟨hz, hzi⟩
    have hn : ¬SpecLE z y := fun h ↦ hzi ((hmin z hz h).symm ▸ hi)
    rw [specLE_iff_forall_isOpen] at hn
    push Not at hn
    obtain ⟨U, ho, hzu, hyu⟩ := hn
    obtain ⟨_, ⟨j, rfl⟩, hzj, hju⟩ := hb.exists_subset_of_mem_open hzu ho
    exact mem_iUnion₂.mpr ⟨j, fun hyj ↦ hyu (hju hyj), hzj⟩
  obtain ⟨s, hs, hfin, hsub⟩ := (hK.diff (hb.isOpen (mem_range_self i))).elim_finite_subcover_image
    (fun j _ ↦ hb.isOpen (mem_range_self j)) hcov
  exact ⟨hfin.toFinset, by simpa using hsub, fun _ hj ↦ hs (hfin.mem_toFinset.mp hj)⟩

end TopologyByExample.SecondScott

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MADSlicing
public import Mathlib.Basic.Denumerable

/-!
# Restricting and enumerating a maximal almost-disjoint family

An enumeration of an infinite subset pulls its supported family back to the
naturals. Almost disjointness makes this pullback injective on supported
members. The resulting family is again maximal, and positivity is preserved
exactly by the enumeration.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Function

namespace TopologyByExample.MADSlicing

variable {𝒜 : Set (Set ℕ)} {Y : Set ℕ} {e : ℕ → ℕ}

/-- Pull back precisely those family members meeting the enumerated set infinitely. -/
def pullbackFamily (𝒜 : Set (Set ℕ)) (Y : Set ℕ) (e : ℕ → ℕ) : Set (Set ℕ) :=
  (fun A ↦ e ⁻¹' A) '' support 𝒜 Y

/-- The image of a pulled-back intersection is the original intersection with the image. -/
theorem image_preimage_inter (A S : Set ℕ) :
    e '' ((e ⁻¹' A) ∩ S) = A ∩ e '' S := by
  ext x
  constructor
  · rintro ⟨n, ⟨hnA, hnS⟩, rfl⟩
    exact ⟨hnA, mem_image_of_mem _ hnS⟩
  · rintro ⟨hxA, n, hnS, rfl⟩
    exact ⟨n, ⟨hxA, hnS⟩, rfl⟩

/-- Infinite intersections are preserved by an injective enumeration. -/
theorem infinite_preimage_inter_iff (he : Injective e) (A S : Set ℕ) :
    ((e ⁻¹' A) ∩ S).Infinite ↔ (A ∩ e '' S).Infinite := by
  rw [← image_preimage_inter]
  exact (infinite_image_iff he.injOn).symm

/-- A supported family member pulls back to an infinite set. -/
theorem infinite_preimage_of_support (he : Injective e) (hr : range e = Y)
    {A : Set ℕ} (hA : A ∈ support 𝒜 Y) : (e ⁻¹' A).Infinite := by
  have h := (infinite_preimage_inter_iff he A univ).mpr
    (by simpa only [image_univ, hr] using hA.2)
  simpa only [inter_univ] using h

/-- Almost disjointness makes the pullback injective on supported members. -/
theorem preimage_injOn_support (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (he : Injective e) (hr : range e = Y) :
    InjOn (fun A ↦ e ⁻¹' A) (support 𝒜 Y) := by
  intro A hA B hB hab
  by_contra hn
  have hinf : (e ⁻¹' (A ∩ B)).Infinite := by
    simpa only [preimage_inter, hab, inter_self] using
      infinite_preimage_of_support he hr hB
  exact hinf ((h𝒜.finite_inter hA.1 hB.1 hn).preimage he.injOn)

/-- Pulling back a supported family preserves almost disjointness. -/
theorem almostDisjoint_pullbackFamily (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (he : Injective e) (hr : range e = Y) :
    IsAlmostDisjointFamily (pullbackFamily 𝒜 Y e) := by
  constructor
  · rintro B ⟨A, hA, rfl⟩
    exact infinite_preimage_of_support he hr hA
  · rintro B ⟨A, hA, rfl⟩ D ⟨C, hC, rfl⟩ hne
    have hAC : A ≠ C := fun h ↦ hne (congrArg (fun E ↦ e ⁻¹' E) h)
    simpa only [preimage_inter] using
      (h𝒜.finite_inter hA.1 hC.1 hAC).preimage he.injOn

/-- The support after pullback is exactly the image of the original support. -/
theorem support_pullbackFamily (he : Injective e) (hr : range e = Y) (S : Set ℕ) :
    support (pullbackFamily 𝒜 Y e) S =
      (fun A ↦ e ⁻¹' A) '' support 𝒜 (e '' S) := by
  ext B
  constructor
  · rintro ⟨⟨A, hA, rfl⟩, hAS⟩
    exact ⟨A, ⟨hA.1, (infinite_preimage_inter_iff he A S).mp hAS⟩, rfl⟩
  · rintro ⟨A, hA, rfl⟩
    have hAY : A ∈ support 𝒜 Y :=
      support_mono (hr ▸ image_subset_range e S) hA
    exact ⟨⟨A, hAY, rfl⟩, (infinite_preimage_inter_iff he A S).mpr hA.2⟩

/-- The enumerated positive sets are exactly the positive sets of the pulled-back family. -/
theorem positive_pullbackFamily_iff (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (he : Injective e) (hr : range e = Y) (S : Set ℕ) :
    Positive (pullbackFamily 𝒜 Y e) S ↔ Positive 𝒜 (e '' S) := by
  unfold Positive
  rw [support_pullbackFamily he hr]
  exact infinite_image_iff ((preimage_injOn_support h𝒜 he hr).mono
    (support_mono (hr ▸ image_subset_range e S)))

/-- Maximality survives restriction to an infinite set and its enumeration. -/
theorem maximal_pullbackFamily (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜)
    (he : Injective e) (hr : range e = Y) :
    IsMaximalAlmostDisjointFamily (pullbackFamily 𝒜 Y e) := by
  refine ⟨almostDisjoint_pullbackFamily h𝒜.toIsAlmostDisjointFamily he hr, ?_⟩
  intro S hS
  obtain ⟨A, hA, hAS⟩ := h𝒜.meets_infinite (e '' S) (hS.image he.injOn)
  have hAY : A ∈ support 𝒜 Y :=
    support_mono (hr ▸ image_subset_range e S) ⟨hA, hAS⟩
  exact ⟨e ⁻¹' A, ⟨A, hAY, rfl⟩, (infinite_preimage_inter_iff he A S).mpr hAS⟩

end TopologyByExample.MADSlicing

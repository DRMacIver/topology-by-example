/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlmostDisjointFamily
public import TopologyByExample.Theorems.MADDiagonal

/-!
# Positive sets for an almost-disjoint family

A set is positive when infinitely many family members meet it infinitely.
The definitions retain the actual sets and the existing almost-disjoint
family interface. Maximality controls the complementary finite-support case.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- Family members meeting a given set infinitely. -/
def support (𝒜 : Set (Set ℕ)) (S : Set ℕ) : Set (Set ℕ) :=
  {A | A ∈ 𝒜 ∧ (A ∩ S).Infinite}

/-- Positivity means infinitely many members have infinite intersection. -/
def Positive (𝒜 : Set (Set ℕ)) (S : Set ℕ) : Prop := (support 𝒜 S).Infinite

/-- Supported members belong to the original family. -/
theorem support_subset (𝒜 : Set (Set ℕ)) (S : Set ℕ) : support 𝒜 S ⊆ 𝒜 :=
  fun _ h ↦ h.1

/-- Enlarging the tested set preserves each infinite intersection. -/
theorem support_mono {𝒜 : Set (Set ℕ)} {S T : Set ℕ} (hST : S ⊆ T) :
    support 𝒜 S ⊆ support 𝒜 T :=
  fun _ h ↦ ⟨h.1, h.2.mono (inter_subset_inter_right _ hST)⟩

/-- Almost inclusion also preserves each supported member. -/
theorem support_mono_almost {𝒜 : Set (Set ℕ)} {S T : Set ℕ} (hST : S ⊆* T) :
    support 𝒜 S ⊆ support 𝒜 T := by
  intro A hA
  refine ⟨hA.1, AlmostSubset.infinite ?_ hA.2⟩
  exact hST.subset (by intro x hx; exact ⟨hx.1.2, fun h ↦ hx.2 ⟨hx.1.1, h⟩⟩)

/-- Positivity is upward closed under almost inclusion. -/
theorem Positive.mono_almost {𝒜 : Set (Set ℕ)} {S T : Set ℕ}
    (hS : Positive 𝒜 S) (hST : S ⊆* T) : Positive 𝒜 T :=
  hS.mono (support_mono_almost hST)

/-- The whole underlying set is positive for any infinite family of infinite sets. -/
theorem positive_univ {𝒜 : Set (Set ℕ)} (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (hInf : 𝒜.Infinite) : Positive 𝒜 univ := by
  have he : support 𝒜 univ = 𝒜 := by
    ext A
    simp only [support, mem_ofPred_eq, inter_univ]
    exact ⟨And.left, fun h ↦ ⟨h, h𝒜.infinite_members A h⟩⟩
  simpa only [Positive, he] using hInf

/-- A positive tested set is infinite. -/
theorem Positive.infinite {𝒜 : Set (Set ℕ)} {S : Set ℕ}
    (hS : Positive 𝒜 S) : S.Infinite := by
  obtain ⟨A, hA⟩ := hS.nonempty
  exact hA.2.mono inter_subset_right

/-- The supported members cover all but finitely many points for a maximal family. -/
theorem almostSubset_sUnion_support {𝒜 : Set (Set ℕ)}
    (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) (S : Set ℕ) : S ⊆* ⋃₀ support 𝒜 S := by
  by_contra h
  obtain ⟨A, hA, hAS⟩ := h𝒜.meets_infinite (S \ ⋃₀ support 𝒜 S) h
  have hmem : A ∈ support 𝒜 S :=
    ⟨hA, hAS.mono (inter_subset_inter_right _ sdiff_subset)⟩
  have he : A ∩ (S \ ⋃₀ support 𝒜 S) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    rintro x ⟨hxA, _, hx⟩
    exact hx (mem_sUnion.mpr ⟨A, hmem, hxA⟩)
  exact hAS (he ▸ finite_empty)

end TopologyByExample.MADSlicing

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MADPullback

/-!
# An actual labelled maximal almost-disjoint family

The positive restriction from the splitting argument is enumerated by the
naturals, and its family and labels are transported along that enumeration.
The resulting maximal almost-disjoint family has every label represented
infinitely often on the support of every positive set. No existence or
labelling hypothesis is added to the construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Function

namespace TopologyByExample.MADSlicing

/-- The label of the original supported member, with a default off the pulled-back family. -/
def pullbackLabel (𝒜 : Set (Set ℕ)) (Y : Set ℕ) (e : ℕ → ℕ)
    (L : Set ℕ → ℕ) (B : Set ℕ) : ℕ := by
  classical
  exact if h : B ∈ pullbackFamily 𝒜 Y e then L h.choose else 0

/-- Pullback preserves the label of each supported member of an almost-disjoint family. -/
theorem pullbackLabel_preimage {𝒜 : Set (Set ℕ)} {Y : Set ℕ} {e : ℕ → ℕ}
    (h𝒜 : IsAlmostDisjointFamily 𝒜) (he : Injective e) (hr : range e = Y)
    (L : Set ℕ → ℕ) {A : Set ℕ} (hA : A ∈ support 𝒜 Y) :
    pullbackLabel 𝒜 Y e L (e ⁻¹' A) = L A := by
  classical
  have hB : e ⁻¹' A ∈ pullbackFamily 𝒜 Y e := ⟨A, hA, rfl⟩
  rw [pullbackLabel, dite_eq_left hB]
  exact congrArg L ((preimage_injOn_support h𝒜 he hr)
    hB.choose_spec.1 hA hB.choose_spec.2)

/-- Enumerating the positive restriction turns all its capturing labels into global slices. -/
theorem exists_globally_sliced_family :
    ∃ 𝒜 : Set (Set ℕ), IsMaximalAlmostDisjointFamily 𝒜 ∧ 𝒜.Infinite ∧
      ∃ L : Set ℕ → ℕ, ∀ n, Captures 𝒜 {A | A ∈ 𝒜 ∧ L A = n} univ := by
  classical
  obtain ⟨𝒜, hInf, h𝒜⟩ := exists_infinite_maximalAlmostDisjointFamily
  obtain ⟨Y, hY, L, hc⟩ := exists_slicing h𝒜 hInf
  let : Infinite Y := hY.infinite.to_subtype
  let e₀ : ℕ ≃ Y := Classical.choice inferInstance
  let e : ℕ → ℕ := fun n ↦ (e₀ n).val
  have he : Injective e := Subtype.val_injective.comp e₀.injective
  have hr : range e = Y := by
    ext y
    constructor
    · rintro ⟨n, rfl⟩
      exact (e₀ n).property
    · intro hy
      obtain ⟨n, hn⟩ := e₀.surjective ⟨y, hy⟩
      exact ⟨n, congrArg Subtype.val hn⟩
  let ℬ := pullbackFamily 𝒜 Y e
  let K := pullbackLabel 𝒜 Y e L
  have hℬ : IsMaximalAlmostDisjointFamily ℬ := maximal_pullbackFamily h𝒜 he hr
  have hℬInf : ℬ.Infinite := by
    have hp : Positive ℬ univ := (positive_pullbackFamily_iff
      h𝒜.toIsAlmostDisjointFamily he hr univ).mpr
      (by simpa only [image_univ, hr] using hY)
    exact hp.mono (support_subset ℬ univ)
  refine ⟨ℬ, hℬ, hℬInf, K, ?_⟩
  intro n S _ hS
  have hS' : Positive 𝒜 (e '' S) :=
    (positive_pullbackFamily_iff h𝒜.toIsAlmostDisjointFamily he hr S).mp hS
  have hp := hc n (e '' S) (hr ▸ image_subset_range e S) hS'
  let 𝒞 : Set (Set ℕ) := {A | A ∈ 𝒜 ∧ L A = n}
  have h𝒞 : IsAlmostDisjointFamily 𝒞 :=
    ⟨fun A hA ↦ h𝒜.infinite_members A hA.1,
      fun _ hA _ hB hne ↦ h𝒜.finite_inter hA.1 hB.1 hne⟩
  have hp' : Positive (pullbackFamily 𝒞 Y e) S :=
    (positive_pullbackFamily_iff h𝒞 he hr S).mpr hp
  apply hp'.family_mono
  rintro B ⟨A, hA, rfl⟩
  have hAY : A ∈ support 𝒜 Y := ⟨hA.1.1, hA.2⟩
  exact ⟨⟨A, hAY, rfl⟩,
    (pullbackLabel_preimage h𝒜.toIsAlmostDisjointFamily he hr L hAY).trans hA.1.2⟩

/-- The set-theoretic data of the van Douwen construction, with its proved slicing property. -/
structure LabelledFamily where
  /-- The actual maximal almost-disjoint family of subsets of the naturals. -/
  family : Set (Set ℕ)
  /-- Maximality in the usual infinite-intersection sense. -/
  maximal : IsMaximalAlmostDisjointFamily family
  /-- Infinitely many family members are present. -/
  infinite : family.Infinite
  /-- The prescribed limit of each family member. -/
  label : Set ℕ → ℕ
  /-- Every positive set is positive for each labelled subfamily. -/
  captures : ∀ n, Captures family {A | A ∈ family ∧ label A = n} univ

/-- A labelled family is obtained from maximality, positive diagonals and repeated splitting. -/
def labelledFamily : LabelledFamily := Classical.choice (by
  obtain ⟨𝒜, hm, hi, L, hc⟩ := exists_globally_sliced_family
  exact ⟨⟨𝒜, hm, hi, L, hc⟩⟩)

/-- Every natural number labels some member of a constructed labelled family. -/
theorem LabelledFamily.label_surjective (d : LabelledFamily) (n : ℕ) :
    ∃ A ∈ d.family, d.label A = n := by
  have hp := d.captures n univ subset_rfl
    (positive_univ d.maximal.toIsAlmostDisjointFamily d.infinite)
  obtain ⟨A, hA⟩ := hp.nonempty
  exact ⟨A, hA.1⟩

end TopologyByExample.MADSlicing

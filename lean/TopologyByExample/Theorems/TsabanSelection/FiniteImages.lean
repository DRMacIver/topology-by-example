/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle021

/-!
# Finite domination and Baire-space images

Finite unions selecting an ω-cover exclude finitely dominating images. The converse holds
on zero-dimensional Lindelöf spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample

namespace CardinalCharacteristics

/-- The pointwise maxima of finite subfamilies eventually dominate every function. -/
def IsFinitelyDominating (A : Set (ℕ → ℕ)) : Prop :=
  ∀ g : ℕ → ℕ, ∃ F : Finset A, g ≤ᶠ[atTop] fun n ↦ F.sup (fun a ↦ a.val n)

/-- An escaping function exceeds each finite collection of values infinitely often. -/
theorem not_isFinitelyDominating_range_iff {X : Type} {f : X → ℕ → ℕ} :
    ¬IsFinitelyDominating (range f) ↔
      ∃ g : ℕ → ℕ, ∀ A : Finset X, ∃ᶠ n in atTop, ∀ x ∈ A, f x n < g n := by
  classical
  constructor
  · intro h
    obtain ⟨g, hg⟩ := not_forall.mp h
    refine ⟨g, fun A hA ↦ hg ⟨A.image (rangeFactorization f), ?_⟩⟩
    filter_upwards [hA] with n hn
    push Not at hn
    obtain ⟨x, hx, hle⟩ := hn
    exact hle.trans (Finset.le_sup (f := fun a : range f ↦ a.val n)
      (Finset.mem_image_of_mem (rangeFactorization f) hx))
  · rintro ⟨g, hg⟩ h
    obtain ⟨F, hF⟩ := h (fun n ↦ g n + 1)
    choose e he using fun a : range f ↦ a.property
    obtain ⟨n, hn, hle⟩ := ((hg (F.image e)).and_eventually hF).exists
    apply Nat.not_succ_le_self (g n)
    refine hle.trans (Finset.sup_le fun a ha ↦ ?_)
    simpa only [he] using (hn _ (Finset.mem_image_of_mem e ha)).le

end CardinalCharacteristics

namespace SelectionPrinciples

open CardinalCharacteristics

variable {X : Type} [TopologicalSpace X]

/-- If finite unions can select an ω-cover then no continuous image finitely dominates. -/
theorem UFinite.not_isFinitelyDominating_range (h : UFinite (openCovers X) (omegaCovers X))
    {f : X → ℕ → ℕ} (hf : Continuous f) : ¬IsFinitelyDominating (range f) := by
  rw [not_isFinitelyDominating_range_iff]
  by_cases hp : ∀ n, BddAbove (range fun x ↦ f x n)
  · choose g hg using hp
    exact ⟨fun n ↦ g n + 1, fun A ↦ Frequently.of_forall fun n x _ ↦
      Nat.lt_succ_of_le (hg n (mem_range_self x))⟩
  push Not at hp
  obtain ⟨j, hj⟩ := hp
  let U (n : ℕ) := range (prefixBound f (n + j))
  obtain ⟨F, hF, hω⟩ := h U
    (fun _ ↦ isOpenCover_prefixBound hf hj (Nat.le_add_left _ _))
    (fun _ ↦ noFiniteSubcover_prefixBound hj (Nat.le_add_left _ _))
  choose g hg using fun n ↦
    exists_bound_finite_subfamily (prefixBound_mono f (n + j)) (F n) (hF n)
  let V (n : ℕ) := ⋃₀ (F n : Set (Set X))
  refine ⟨fun n ↦ g n + 1, fun A ↦ frequently_atTop.mpr fun k ↦ ?_⟩
  obtain ⟨_, ⟨⟨i, rfl⟩, hi⟩, hA⟩ := hω.2.finite_subset_avoid A ((finite_Iio k).image V)
  exact ⟨i, le_of_not_gt (fun h ↦ hi (mem_image_of_mem V h)), fun x hx ↦
    Nat.lt_succ_of_le (hg i (hA hx) i (Nat.le_add_right _ _))⟩

variable {U : ℕ → Set (Set X)}

/-- Finite unions covering every finite set form an ω-cover if no row has a finite subcover. -/
theorem omegaCovers_of_selections (hU : ∀ n, U n ∈ openCovers X)
    (hn : ∀ n, NoFiniteSubcover (U n)) (F : ℕ → Finset (Set X))
    (hF : ∀ n, (F n : Set (Set X)) ⊆ U n)
    (hc : ∀ A : Finset X, ∃ n, (A : Set X) ⊆ ⋃₀ (F n : Set (Set X))) :
    range (fun n ↦ ⋃₀ (F n : Set (Set X))) ∈ omegaCovers X := by
  have h : IsCover (range fun n ↦ ⋃₀ (F n : Set (Set X))) := by
    refine ⟨range_nonempty _, ?_, ?_⟩
    · intro x
      obtain ⟨n, h⟩ := hc {x}
      exact ⟨_, mem_range_self n, h (Finset.mem_singleton_self x)⟩
    · rintro ⟨n, he⟩
      exact hn n (F n) (hF n) he
  refine ⟨⟨h, ?_⟩, h, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact isOpen_sUnion_selection (hU n) (hF n)
  · intro A
    obtain ⟨n, h⟩ := hc A
    exact ⟨_, mem_range_self n, h⟩

/-- For zero-dimensional Lindelöf spaces finite-union open-to-ω selection is equivalent to
the absence of a finitely dominating continuous image in Baire space. -/
theorem uFinite_omega_iff_continuous_images_not_finitely_dominating
    [LindelofSpace X] [ZeroDimensionalSpace X] :
    UFinite (openCovers X) (omegaCovers X) ↔
      ∀ f : X → ℕ → ℕ, Continuous f → ¬IsFinitelyDominating (range f) := by
  refine ⟨fun h _ hf ↦ h.not_isFinitelyDominating_range hf, ?_⟩
  intro h U hU hn
  choose V f hV hf hc using fun n ↦ (hU n).exists_continuous_selector
  obtain ⟨g, hg⟩ := not_isFinitelyDominating_range_iff.mp
    (h (fun x n ↦ f n x) (continuous_pi hf))
  let F (n : ℕ) := initialSelection (V n) (g n)
  have hF (n : ℕ) : (F n : Set (Set X)) ⊆ U n := initialSelection_subset (hV n) _
  refine ⟨F, hF, omegaCovers_of_selections hU hn F hF ?_⟩
  intro A
  obtain ⟨n, hA⟩ := (hg A).exists
  exact ⟨n, fun x hx ↦ mem_sUnion_initialSelection (hA x hx).le (hc n x)⟩

end SelectionPrinciples

end TopologyByExample

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.BorelTransfer
public import TopologyByExample.Theorems.TsabanSelection.FiniteImages

/-!
# Borel images and selection principles

Each Borel map into Baire space induces a second countable topology with Borel opens.
Conversely, each sequence of countable Borel covers gives a Borel map sending each point to
its first membership indices. This yields the image characterizations discussed in §3.3 of
Tsaban's selection principles survey.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter TopologicalSpace
open scoped MeasureTheory

namespace TopologyByExample.SelectionPrinciples

open CoverKind CardinalCharacteristics

variable {X : Type} [t : TopologicalSpace X]

private theorem borel_induced_le {f : X → ℕ → ℕ} (hf : Measurable[borel X, borel _] f) :
    @borel X (induced f inferInstance) ≤ @borel X t := by
  apply MeasurableSpace.generateFrom_le
  intro u hu
  obtain ⟨v, hv, rfl⟩ := isOpen_induced_iff.mp hu
  exact hf (MeasurableSpace.measurableSet_generateFrom hv)

/-- First-membership indices for an enumeration of a sequence of Borel covers. -/
theorem exists_borel_selector {U : ℕ → Set (Set X)} (hu : ∀ n, U n ∈ borelCovers X) :
    ∃ (V : ℕ → ℕ → Set X) (f : X → ℕ → ℕ), (∀ n k, V n k ∈ U n) ∧
      Measurable[borel X, borel _] f ∧ ∀ n x, x ∈ V n (f x n) := by
  classical
  choose V hv using fun n ↦ (hu n).2.1.exists_eq_range (hu n).1.nonempty
  have hV (n k : ℕ) : V n k ∈ U n := by rw [hv]; exact mem_range_self k
  have hc (n : ℕ) (x : X) : ∃ k, x ∈ V n k := by
    obtain ⟨u, h, hx⟩ := (hu n).1.covers x
    rw [hv n] at h
    obtain ⟨k, rfl⟩ := h
    exact ⟨k, hx⟩
  refine ⟨V, fun x n ↦ Nat.find (hc n x), hV, ?_, fun n x ↦ Nat.find_spec (hc n x)⟩
  let : MeasurableSpace X := borel X
  rw [← BorelSpace.measurable_eq (α := ℕ → ℕ)]
  exact Measurable.of_eval fun n ↦ measurable_find (hc n) fun k ↦ (hu n).2.2 _ (hV n k)

/-- Borel Menger selection is equivalent to nondomination of all Borel images. -/
theorem sFinite_borel_iff_not_dominating :
    SFinite (borelCovers X) (borelCovers X) ↔
      ∀ f : X → ℕ → ℕ, Measurable[borel X, borel _] f → ¬IsDominating (range f) := by
  constructor
  · intro h f hf
    have hm : @Menger X (induced f inferInstance) :=
      (sFinite_borel_iff (i := .ordinary) (j := .ordinary)).mp h _
        (secondCountableTopology_induced X _ f) (borel_induced_le hf)
    exact @Menger.not_isDominating_range X (induced f inferInstance) hm f continuous_induced_dom
  intro h U hu
  obtain ⟨V, f, hV, hf, hx⟩ := exists_borel_selector hu
  obtain ⟨s, _, hs, ho⟩ := auxiliary hu
  obtain ⟨g, hg⟩ := not_forall.mp (h f hf)
  let F (n : ℕ) := initialSelection (V n) (g n)
  have hF (n) : (F n : Set (Set X)) ⊆ U n := initialSelection_subset (hV n) _
  let : Nonempty X := (hu 0).1.nonempty_type
  refine ⟨F, hF, to_borels (t := t) hs (isOpenCover_iUnion_selections (X := X) ho F hF ?_)
    (countable_iUnion fun n ↦ (F n).countable_toSet)⟩
  intro x
  have hex : ∃ n, f x n ≤ g n := by
    by_contra! hc
    exact hg ⟨f x, mem_range_self x, Eventually.of_forall fun n ↦ (hc n).le⟩
  obtain ⟨n, hn⟩ := hex
  obtain ⟨v, hv, hvx⟩ := mem_sUnion_initialSelection hn (hx n x)
  exact ⟨n, v, hv, hvx⟩

/-- Borel finite-union selection into ω-covers excludes exactly the finitely dominating
Borel images. -/
theorem uFinite_borel_omega_iff_not_finitely_dominating :
    UFinite (borelCovers X) (borelOmegaCovers X) ↔
      ∀ f : X → ℕ → ℕ, Measurable[borel X, borel _] f → ¬IsFinitelyDominating (range f) := by
  constructor
  · intro h f hf
    have hm : UFinite (@openCovers X (induced f inferInstance))
        (@omegaCovers X (induced f inferInstance)) :=
      (uFinite_borel_iff (i := .ordinary) (j := .omega)).mp h _
        (secondCountableTopology_induced X _ f) (borel_induced_le hf)
    exact @UFinite.not_isFinitelyDominating_range X (induced f inferInstance) hm f
      continuous_induced_dom
  intro h U hu hn
  obtain ⟨V, f, hV, hf, hx⟩ := exists_borel_selector hu
  obtain ⟨s, _, hs, ho⟩ := auxiliary hu
  obtain ⟨g, hg⟩ := not_isFinitelyDominating_range_iff.mp (h f hf)
  let F (n : ℕ) := initialSelection (V n) (g n)
  have hF (n) : (F n : Set (Set X)) ⊆ U n := initialSelection_subset (hV n) _
  refine ⟨F, hF, to_borels (t := t) (i := .omega) hs
    (omegaCovers_of_selections ho hn F hF ?_) (countable_range _)⟩
  intro A
  obtain ⟨n, hA⟩ := (hg A).exists
  exact ⟨n, fun x hy ↦ mem_sUnion_initialSelection (hA x hy).le (hx n x)⟩

/-- Borel Hurewicz selection is equivalent to eventual boundedness of all Borel images. -/
theorem uFinite_borel_gamma_iff_bounded :
    UFinite (borelCovers X) (borelGammaCovers X) ↔
      ∀ f : X → ℕ → ℕ, Measurable[borel X, borel _] f → IsEventuallyBounded (range f) := by
  constructor
  · intro h f hf
    have hm : @Hurewicz X (induced f inferInstance) :=
      (uFinite_borel_iff (i := .ordinary) (j := .gamma)).mp h _
        (secondCountableTopology_induced X _ f) (borel_induced_le hf)
    exact @Hurewicz.isEventuallyBounded_range X (induced f inferInstance) hm f
      continuous_induced_dom
  intro h U hu hn
  obtain ⟨V, f, hV, hf, hx⟩ := exists_borel_selector hu
  obtain ⟨s, _, hs, ho⟩ := auxiliary hu
  obtain ⟨g, hg⟩ := h f hf
  let F (n : ℕ) := initialSelection (V n) (g n)
  have hF (n) : (F n : Set (Set X)) ⊆ U n := initialSelection_subset (hV n) _
  refine ⟨F, hF, to_borels (t := t) hs (gammaCovers_of_eventual_finite_selections ho hn F hF ?_)
    (countable_range _)⟩
  intro x
  filter_upwards [hg _ (mem_range_self x)] with n hx'
  exact mem_sUnion_initialSelection hx' (hx n x)

/-- The two formulations of the Borel Menger countability assertion in Problem 3.4. -/
theorem borel_menger_countability_iff :
    (∀ A : Set ℝ, SFinite (borelCovers A) (borelCovers A) → A.Countable) ↔
      ∀ A : Set ℝ, ¬ A.Countable →
        ∃ f : A → ℕ → ℕ, Measurable[borel A, borel _] f ∧ IsDominating (range f) := by
  constructor
  · intro h A ha
    by_contra! hn
    exact ha (h A (sFinite_borel_iff_not_dominating.mpr hn))
  · intro h A hm
    by_contra ha
    obtain ⟨f, hf, hd⟩ := h A ha
    exact sFinite_borel_iff_not_dominating.mp hm f hf hd

end TopologyByExample.SelectionPrinciples

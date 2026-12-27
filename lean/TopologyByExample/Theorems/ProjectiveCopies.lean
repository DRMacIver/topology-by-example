/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveUnions
public import TopologyByExample.Operators.CoverSelection

/-!
# Countably many images and projective covering properties

The γ property is stable under countably many images of one space.
A single diagonal map to a countable product gives the corresponding
projective result, also applicable to the other four covering properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Projectively

open CoverGames SelectionPrinciples

/-- The hypotheses for passage to countably many images of one space. -/
structure Stable (P : ∀ Y : Type, [TopologicalSpace Y] → Prop) : Prop where
  /-- All countable spaces have the property. -/
  countable : ∀ {Z : Type} [TopologicalSpace Z] [Countable Z], P Z
  /-- The union of the ranges of a sequence of maps out of a single witness is a witness. -/
  images : ∀ {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z],
    P X → ∀ f : ℕ → X → Z, (∀ i, Continuous (f i)) → (∀ z, ∃ i x, f i x = z) → P Z

/-- Countable families of images preserve σ-compactness. -/
theorem sigmaCompact_stable : Stable @SigmaCompactSpace where
  countable := sigmaCompactSpace_of_countable
  images := by
    intro X Z _ _ h f hf hc
    refine sigmaCompact_additive (fun i ↦ range (f i)) ?_ ?_
    · exact fun i ↦ isSigmaCompact_iff_sigmaCompactSpace.mp (isSigmaCompact_range (hf i))
    · exact hc

/-- Countable families of images preserve Menger selection. -/
theorem menger_stable : Stable (fun Y _ ↦ Wins .point .fin .sequence Y) where
  countable := markov_of_countable.strategic.selection.finite
  images := fun h f hf hc ↦ SumMenger.finite_countable_images f hf hc (fun _ ↦ h)

/-- Countable families of images preserve Rothberger selection. -/
theorem rothberger_stable : Stable (fun Y _ ↦ Wins .point .one .sequence Y) where
  countable := markov_of_countable.strategic.selection
  images := fun h f hf hc ↦ SumMenger.one_countable_images (by intro e; cases e) f hf hc (fun _ ↦ h)

/-- Countable families of images preserve the Hurewicz property. -/
theorem hurewicz_stable : Stable @Hurewicz where
  countable := by
    intro Z _ _
    have : SigmaCompactSpace Z := sigmaCompactSpace_of_countable
    exact hurewicz_of_sigmaCompact
  images := fun h ↦ h.of_countable_images

/-- Countable families of images preserve the γ property. -/
theorem gamma_stable : Stable @OmegaGamma where
  countable := OmegaGamma.of_countable
  images := fun h ↦ h.of_countable_images

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {P : ∀ Y : Type, [TopologicalSpace Y] → Prop}

/-- A countable space has the projective property as well. -/
theorem Stable.of_countable (hst : Stable P) [Countable X] : Projectively P X := by
  intro Z _ _ _ f _ hs
  have := hs.countable
  exact hst.countable

/-- Take all the maps into account in a single metrizable test image. -/
theorem Stable.of_images (hst : Stable P) (h : Projectively P X) (f : ℕ → X → Y)
    (hf : ∀ i, Continuous (f i)) (hc : ∀ y, ∃ i x, f i x = y) : Projectively P Y := by
  intro Z _ _ _ g hg hs
  let := metrizableSpaceMetric Z
  let e (x : X) (n : ℕ) := g (f n x)
  have he : Continuous e := continuous_pi fun n ↦ hg.comp (hf n)
  refine hst.images (h.range_image he) (fun n a ↦ a.val n)
    (fun n ↦ (continuous_apply n).comp continuous_subtypeVal) fun z ↦ ?_
  obtain ⟨y, rfl⟩ := hs z
  obtain ⟨n, x, rfl⟩ := hc y
  exact ⟨n, rangeFactorization e x, rfl⟩

/-- A countable cofactor gives a countable cover by copies of the first factor. -/
theorem Stable.prod_countable (hst : Stable P) (h : Projectively P X) [Countable Y] :
    Projectively P (X × Y) := by
  rcases isEmpty_or_nonempty Y with he | he
  · exact hst.of_countable
  obtain ⟨a, ha⟩ := exists_surjective_nat Y
  refine hst.of_images h (fun i x ↦ (x, a i))
    (fun _ ↦ continuous_id.prodMk continuous_const) ?_
  rintro ⟨x, y⟩
  obtain ⟨n, rfl⟩ := ha y
  exact ⟨n, x, rfl⟩

/-- A countable remainder is covered by adjoining constant maps. -/
theorem Stable.of_remainder (hst : Stable P) (h : Projectively P X) {f : X → Y}
    (hf : Continuous f) (hc : (range f)ᶜ.Countable) : Projectively P Y := by
  rcases isEmpty_or_nonempty X with he | he
  · rw [range_eq_empty, compl_empty, countable_univ_iff] at hc
    exact hst.of_countable
  let R := (range f)ᶜ
  have : Countable R := hc.to_subtype
  obtain ⟨a, ha⟩ := exists_surjective_nat (Option R)
  let p : Option R → X → Y := fun r ↦ r.elim f (fun y _ ↦ y.val)
  refine hst.of_images h (fun i ↦ p (a i)) ?_ fun y ↦ ?_
  · intro i
    cases a i with
    | none => exact hf
    | some y => exact continuous_const
  by_cases h : y ∈ range f
  · obtain ⟨x, rfl⟩ := h
    obtain ⟨n, hn⟩ := ha none
    exact ⟨n, x, congrArg (fun r ↦ p r x) hn⟩
  obtain ⟨n, hn⟩ := ha (some ⟨y, h⟩)
  exact ⟨n, Classical.arbitrary X, congrArg (fun r ↦ p r (Classical.arbitrary X)) hn⟩

/-- Reflection from a sum includes the case of an empty summand. -/
theorem Stable.summands (hst : Stable P) (h : Projectively P (X ⊕ Y)) :
    Projectively P X ∧ Projectively P Y :=
  of_sum h (fun {_} _ _ ↦ hst.countable)

/-- For countably additive properties both directions hold on a disjoint sum. -/
theorem Stable.sum_iff (hst : Stable P) (ha : CountablyAdditive P) :
    Projectively P (X ⊕ Y) ↔ Projectively P X ∧ Projectively P Y :=
  ⟨hst.summands, fun h ↦ ha.sum h.1 h.2⟩

/-- In a metrizable image a functionally countable summand contributes only countably
many extra points. -/
theorem Stable.sum_functionallyCountable (hst : Stable P) (h : Projectively P X)
    (k : FunctionallyCountable Y) : Projectively P (X ⊕ Y) := by
  intro Z _ _ _ g hg hs
  have hc : (range (g ∘ Sum.inl))ᶜ.Countable := by
    refine (k.metric_image (hg.comp continuous_inr)).mono ?_
    intro z hz
    obtain ⟨x | y, rfl⟩ := hs z
    · exact False.elim (hz ⟨x, rfl⟩)
    · exact ⟨y, rfl⟩
  exact hst.of_remainder h (hg.comp continuous_inl) hc Z id continuous_id surjective_id

end TopologyByExample.Projectively

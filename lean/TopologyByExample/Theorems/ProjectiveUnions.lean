/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveImplications
public import TopologyByExample.Operators.StrategicMenger

/-!
# Countable unions and projective covering properties

A countable union of subspaces with a projective property also has it
provided that the property under test is preserved by countable unions.
This applies to σ-compactness, Menger, Hurewicz and Rothberger selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample

open CoverGames SelectionPrinciples

/-- A countable cover by Hurewicz subspaces gives the Hurewicz property. -/
theorem SelectionPrinciples.Hurewicz.of_countable_cover {X : Type*} [TopologicalSpace X]
    (A : ℕ → Set X) (h : ∀ i, Hurewicz (A i)) (hc : ∀ x, ∃ i, x ∈ A i) :
    Hurewicz X := by
  classical
  apply Hurewicz.of_select
  intro U hu
  have hex (i : ℕ) : ∃ F : ∀ n, Finset (U n), ∀ x ∈ A i, ∀ᶠ n in atTop, ∃ j ∈ F n,
      x ∈ j.val := by
    obtain ⟨F, hF⟩ := (h i).select (fun n (j : U n) ↦ (Subtype.val : A i → X) ⁻¹' j.val)
      (fun n j ↦ ((hu n).isOpen _ j.property).preimage continuous_subtypeVal) fun n x ↦ by
        obtain ⟨V, hv, hx⟩ := (hu n).covers x.val
        exact ⟨⟨V, hv⟩, hx⟩
    exact ⟨F, fun x hx ↦ hF ⟨x, hx⟩⟩
  choose F hF using hex
  refine ⟨fun n ↦ (Finset.range n).biUnion fun i ↦ F i n, fun x ↦ ?_⟩
  obtain ⟨i, hx⟩ := hc x
  filter_upwards [eventually_gt_atTop i, hF i x hx] with n hi ⟨j, hj, hx⟩
  exact ⟨j, Finset.mem_biUnion.mpr ⟨i, Finset.mem_range.mpr hi, hj⟩, hx⟩

namespace Projectively

variable {P : ∀ Y : Type, [TopologicalSpace Y] → Prop}

/-- A property closed under countable covers by subspaces. -/
@[expose] def CountablyAdditive (P : ∀ Y : Type, [TopologicalSpace Y] → Prop) : Prop :=
  ∀ {Z : Type} [TopologicalSpace Z], ∀ A : ℕ → Set Z,
    (∀ i, P (A i)) → (∀ z, ∃ i, z ∈ A i) → P Z

/-- Countable additivity of σ-compactness. -/
theorem sigmaCompact_additive : CountablyAdditive @SigmaCompactSpace := by
  intro Z _ A h hc
  rw [← isSigmaCompact_univ_iff, ← iUnion_eq_univ_iff.mpr hc]
  exact isSigmaCompact_iUnion A fun i ↦ isSigmaCompact_iff_sigmaCompactSpace.mpr (h i)

/-- Countable additivity of Menger selection. -/
theorem menger_additive :
    CountablyAdditive (fun Y _ ↦ Wins .point .fin .sequence Y) := by
  intro Z _ A h hc
  refine SumMenger.finite_countable_images (fun i (z : A i) ↦ z.val)
    (fun _ ↦ continuous_subtypeVal) ?_ h
  intro z
  obtain ⟨i, hi⟩ := hc z
  exact ⟨i, ⟨z, hi⟩, rfl⟩

/-- Countable additivity of Rothberger selection. -/
theorem rothberger_additive :
    CountablyAdditive (fun Y _ ↦ Wins .point .one .sequence Y) := by
  intro Z _ A h hc
  refine SumMenger.one_countable_images (by intro e; cases e) (fun i (z : A i) ↦ z.val)
    (fun _ ↦ continuous_subtypeVal) ?_ h
  intro z
  obtain ⟨i, hi⟩ := hc z
  exact ⟨i, ⟨z, hi⟩, rfl⟩

/-- Countable additivity of the Hurewicz property. -/
theorem hurewicz_additive : CountablyAdditive @Hurewicz :=
  Hurewicz.of_countable_cover

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Countable additivity passes to the projective property. -/
theorem CountablyAdditive.of_images (ha : CountablyAdditive P)
    {D : ℕ → Type*} [∀ n, TopologicalSpace (D n)] (f : ∀ i, D i → X)
    (hf : ∀ i, Continuous (f i)) (h : ∀ i, Projectively P (D i))
    (hc : ∀ x, ∃ i y, f i y = x) : Projectively P X := by
  intro Z _ _ _ g hg hs
  refine ha (fun i ↦ range (g ∘ f i)) (fun i ↦ (h i).range_image (hg.comp (hf i))) ?_
  intro z
  obtain ⟨x, rfl⟩ := hs z
  obtain ⟨i, y, rfl⟩ := hc x
  exact ⟨i, y, rfl⟩

/-- Two subspaces suffice for the sum argument. -/
theorem CountablyAdditive.union (ha : CountablyAdditive P) {Z : Type} [TopologicalSpace Z]
    {A B : Set Z} (h : P A) (k : P B) (hc : ∀ z, z ∈ A ∨ z ∈ B) : P Z := by
  let V (n : ℕ) := if n = 0 then A else B
  refine ha V ?_ fun z ↦ ?_
  · rintro (_ | n)
    · exact h
    · exact k
  rcases hc z with h | h
  · exact ⟨0, h⟩
  · exact ⟨1, h⟩

/-- A sum of two spaces with the projective property retains it. -/
theorem CountablyAdditive.sum (ha : CountablyAdditive P) (h : Projectively P X)
    (k : Projectively P Y) : Projectively P (X ⊕ Y) := by
  intro Z _ _ _ g hg hs
  refine ha.union (h.range_image (hg.comp continuous_inl))
    (k.range_image (hg.comp continuous_inr)) ?_
  intro z
  obtain ⟨x | y, rfl⟩ := hs z
  · exact Or.inl ⟨x, rfl⟩
  · exact Or.inr ⟨y, rfl⟩

/-- Each nonempty summand is a retract. -/
theorem of_sum (h : Projectively P (X ⊕ Y))
    (he : ∀ {Z : Type} [TopologicalSpace Z] [IsEmpty Z], P Z) :
    Projectively P X ∧ Projectively P Y := by
  constructor
  · rcases isEmpty_or_nonempty X with hX | hX
    · intro Z _ _ _ f _ hs
      have : IsEmpty Z := hs.isEmpty
      exact he
    exact h.image (p := Sum.elim id (fun _ ↦ Classical.arbitrary X))
      (continuous_id.sumElim continuous_const) fun y ↦ ⟨.inl y, rfl⟩
  rcases isEmpty_or_nonempty Y with hY | hY
  · intro Z _ _ _ f _ hs
    have : IsEmpty Z := hs.isEmpty
    exact he
  exact h.image (p := Sum.elim (fun _ ↦ Classical.arbitrary Y) id)
    (continuous_const.sumElim continuous_id) fun x ↦ ⟨.inr x, rfl⟩

end Projectively

end TopologyByExample

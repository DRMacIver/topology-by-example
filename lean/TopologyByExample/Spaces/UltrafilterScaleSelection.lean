/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleProducts
public import TopologyByExample.Theorems.HurewiczSelection

/-!
# Finite selections along a filter

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelScale

open CoverGames SelectionPrinciples

universe u

/-- Every point is covered at a set of indices belonging to the filter.
Covers may have repeated labels and may contain the whole space. -/
def Chooses (U : Filter ℕ) (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ ⦃ι : ℕ → Type u⦄ (V : ∀ n, ι n → Set X), (∀ n i, IsOpen (V n i)) →
    (∀ n x, ∃ i, x ∈ V n i) →
    ∃ F : ∀ n, Finset (ι n), ∀ x, ∀ᶠ n in U, ∃ i ∈ F n, x ∈ V n i

namespace Chooses

variable {U : Filter ℕ} {X : Type u} [TopologicalSpace X]

/-- The size of the indexing type is immaterial. -/
theorem select (h : Chooses U X) {ι : ℕ → Type*} (V : ∀ n, ι n → Set X)
    (ho : ∀ n i, IsOpen (V n i)) (hc : ∀ n x, ∃ i, x ∈ V n i) :
    ∃ F : ∀ n, Finset (ι n), ∀ x, ∀ᶠ n in U, ∃ i ∈ F n, x ∈ V n i := by
  classical
  have hr : ∀ n, ∀ B : range (V n), ∃ i, V n i = B.val := fun _ B ↦ B.property
  choose e he using hr
  obtain ⟨G, hg⟩ := h (ι := fun n ↦ range (V n)) (fun _ B ↦ B.val)
    (fun n B ↦ he n B ▸ ho n (e n B)) (fun n x ↦ by
      obtain ⟨i, hi⟩ := hc n x
      exact ⟨⟨_, mem_range_self i⟩, hi⟩)
  refine ⟨fun n ↦ (G n).image (e n), fun x ↦ ?_⟩
  filter_upwards [hg x] with n ⟨B, hB, hx⟩
  exact ⟨_, Finset.mem_image_of_mem _ hB, (he n B).symm ▸ hx⟩

theorem image (h : Chooses U X) {Y : Type*} [TopologicalSpace Y] {f : X → Y}
    (hf : Continuous f) (hs : Function.Surjective f) : Chooses U Y := by
  intro ι V ho hc
  obtain ⟨F, hF⟩ := h.select (fun n i ↦ f ⁻¹' V n i)
    (fun n i ↦ (ho n i).preimage hf) (fun n x ↦ hc n (f x))
  refine ⟨F, fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := hs y
  exact hF x

theorem of_hurewicz (hu : U ≤ atTop) (h : Hurewicz X) : Chooses U X := by
  intro ι V ho hc
  obtain ⟨F, hF⟩ := h.select V ho hc
  exact ⟨F, fun x ↦ (hF x).filter_mono hu⟩

theorem menger [U.NeBot] (h : Chooses U X) : Wins .point .fin .sequence X := by
  classical
  refine menger_iff_selection.mpr fun V hv ↦ ?_
  have : Nonempty X := (hv 0).toIsCover.nonempty_type
  obtain ⟨F, hF⟩ := h (fun n (i : V n) ↦ i.val) (fun n i ↦ (hv n).isOpen _ i.property)
    (fun n x ↦ (hv n).covers x |>.elim fun A ⟨hA, hx⟩ ↦ ⟨⟨A, hA⟩, hx⟩)
  let W n := (F n).image Subtype.val
  have hw : ∀ n, (W n : Set (Set X)) ⊆ V n := by
    intro n A ha
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp ha
    exact i.property
  refine ⟨W, hw, isOpenCover_iUnion_selections hv W hw ?_⟩
  intro x
  obtain ⟨n, i, hi, hx⟩ := (hF x).exists
  exact ⟨n, _, Finset.mem_image_of_mem _ hi, hx⟩

end Chooses

end TopologyByExample.MichaelScale

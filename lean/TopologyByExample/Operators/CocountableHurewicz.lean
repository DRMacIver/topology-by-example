/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CoverSelection
public import TopologyByExample.Theorems.HurewiczPowerCriterion
public import TopologyByExample.Operators.PrivateCocountableExtension
import all TopologyByExample.Operators.CocountableExtensionGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Hurewicz selection in co-countable extensions

Select first on the sum. The choices eventually cover each copy in full
except possibly for countably many copies, which can be handled separately.
For the finite-power version one can also transfer ω-Menger selection and
groupable ω-subcovers together.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample

open CoverGames SelectionPrinciples

variable {X N : Type*} [TopologicalSpace X] [TopologicalSpace N] [Nonempty X]

namespace CocountableExtension

private theorem select_base (h : Hurewicz (X ⊕ N))
    {U : ℕ → Set (Set (CocountableExtension X N))} (hu : ∀ n, IsOpenCover (U n)) :
    ∃ (D : Set (Index X)) (F : ∀ n, Finset (U n)), D.Countable ∧
      ∀ x, ∀ᶠ n in atTop, ∃ i ∈ F n, base x ∈ i.val ∧
        ∀ j ∈ over {x}, j ∉ D → ∀ y, copy j y ∈ i.val := by
  classical
  have hl (n) : Legal .point (U n) := by
    obtain ⟨V, hv, _⟩ := (hu n).covers (base (Classical.arbitrary X))
    refine ⟨⟨V, hv⟩, (hu n).isOpen, fun he ↦ (he rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨W, hw, hx⟩ := (hu n).covers x
    exact ⟨_, hw, singleton_subset_iff.mpr hx⟩
  let A n := catches ∅ (U n)
  have hc (n) := catches_covers (G := ∅) (fun _ ↦ by simp) (hl n)
  have hp (n) (x : X ⊕ N) : ∃ i : A n, x ∈ i.val := by
    obtain ⟨V, hv, hx⟩ := (hc n).2.2 {x} ⟨x, rfl⟩
    exact ⟨⟨V, hv⟩, hx rfl⟩
  obtain ⟨F, hF⟩ := h.select (fun n (i : A n) ↦ i.val)
    (fun _ i ↦ i.property.1) hp
  choose w hw e he using fun n (i : A n) ↦ i.property.2
  let u (n : ℕ) (i : A n) : U n := ⟨w n i, hw n i⟩
  let D := ⋃ n, ⋃ i ∈ F n, range (e n i)
  refine ⟨D, fun n ↦ (F n).image (u n), countable_iUnion fun n ↦
    (F n).countable_toSet.biUnion fun _ _ ↦ countable_range _, fun x ↦ ?_⟩
  filter_upwards [hF (.inl x)] with n ⟨i, hi, hx⟩
  refine ⟨_, Finset.mem_image_of_mem (u n) hi, (he n i).base _ hx, fun j hj hn ↦ ?_⟩
  have hx' : x ∈ Sum.inl ⁻¹' i.val := hx
  exact (he n i).rest _ hx _ (over_mono (singleton_subset_iff.mpr hx') hj)
    fun hmem ↦ hn (mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨i, hi, hmem⟩⟩)

private theorem hurewicz_lift (h : Hurewicz (X ⊕ N)) :
    Hurewicz (CocountableExtension X N) := by
  classical
  apply Hurewicz.of_select
  intro U hu
  obtain ⟨D, F, hd, hF⟩ := select_base h hu
  have := hd.to_subtype
  obtain ⟨r, hr⟩ := Countable.exists_injective_nat D
  let I (n) := (Finset.range n).preimage r hr.injOn
  have he (j : D) : ∃ G : ∀ n, Finset (U n), ∀ y, ∀ᶠ n in atTop, ∃ i ∈ G n,
      copy j.val y ∈ i.val := by
    refine (h.of_closedEmbedding IsClosedEmbedding.inr).select
      (fun n (i : U n) ↦ copy j.val ⁻¹' i.val)
      (fun n i ↦ ((hu n).isOpen _ i.property).preimage (continuous_copy _)) ?_
    intro n y
    obtain ⟨V, hv, hy⟩ := (hu n).covers (copy j.val y)
    exact ⟨⟨V, hv⟩, hy⟩
  choose G hG using he
  refine ⟨fun n ↦ F n ∪ (I n).biUnion fun j ↦ G j n, ?_⟩
  rintro (x | ⟨j, y⟩)
  · filter_upwards [hF x] with n ⟨i, hi, hx, _⟩
    exact ⟨i, Finset.mem_union_left _ hi, hx⟩
  by_cases hj : j ∈ D
  · let k : D := ⟨j, hj⟩
    filter_upwards [hG k y, eventually_gt_atTop (r k)] with n ⟨i, hi, hy⟩ hn
    have hk : k ∈ I n := Finset.mem_preimage.mpr (Finset.mem_range.mpr hn)
    exact ⟨i, Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨k, hk, hi⟩), hy⟩
  let x := j.1.getD (Classical.arbitrary X)
  have hm : j ∈ over {x} := by
    intro a ha
    simp [x, ha]
  filter_upwards [hF x] with n ⟨i, hi, _, hc⟩
  exact ⟨i, Finset.mem_union_left _ hi, hc j hm hj y⟩

/-- Hurewicz selection agrees on the extension and the disjoint sum. -/
theorem hurewicz_iff :
    Hurewicz (CocountableExtension X N) ↔ Hurewicz (X ⊕ N) :=
  ⟨fun h ↦ h.of_closedEmbedding isClosedEmbedding_sum, hurewicz_lift⟩

/-- Hurewicz selection on all finite powers agrees on the extension and the sum. -/
theorem omegaHurewicz_iff :
    OmegaHurewicz (CocountableExtension X N) ↔ OmegaHurewicz (X ⊕ N) := by
  refine ⟨fun h ↦ h.of_closedEmbedding isClosedEmbedding_sum, fun h ↦ ?_⟩
  have hm := h.omegaMenger
  have hg := OmegaChooseGroupable.of_hurewicz_powers hm.countable h
  exact (omegaChooseGroupable_lift hm hg).omegaHurewicz (wins_sequence_iff.mpr hm)

end CocountableExtension

namespace PrivateCocountableExtension

/-- The private extension lies between the sum and the extension with free copies. -/
theorem hurewicz_iff :
    Hurewicz (PrivateCocountableExtension X N) ↔ Hurewicz (X ⊕ N) :=
  ⟨fun h ↦ h.of_closedEmbedding isClosedEmbedding_sum, fun h ↦
    (CocountableExtension.hurewicz_iff.mpr h).of_closedEmbedding isClosedEmbedding_incl⟩

/-- The same comparison holds for the finite powers. -/
theorem omegaHurewicz_iff :
    OmegaHurewicz (PrivateCocountableExtension X N) ↔ OmegaHurewicz (X ⊕ N) :=
  ⟨fun h ↦ h.of_closedEmbedding isClosedEmbedding_sum, fun h ↦
    (CocountableExtension.omegaHurewicz_iff.mpr h).of_closedEmbedding isClosedEmbedding_incl⟩

end PrivateCocountableExtension

end TopologyByExample

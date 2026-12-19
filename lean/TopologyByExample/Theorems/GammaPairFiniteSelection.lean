/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaSelection

/-!
# Finite selection on a sum implies Menger selection on the product

An open cover of a product gives an ω-cover of the sum by looking at
rectangles covered by finitely many members. The tube lemma suffices to
pass from finite products to open rectangles.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.SelectionPrinciples

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- Indexed finite selection for families in which every finite set is
contained in a member. A row may contain the whole space. -/
theorem SFinite.indexed_omega {ι : Type*}
    (h : SFinite (omegaCovers Z) (omegaCovers Z)) (U : ℕ → ι → Set Z)
    (ho : ∀ n i, IsOpen (U n i)) (hc : ∀ n, ∀ F : Finset Z, ∃ i, (F : Set Z) ⊆ U n i) :
    ∃ D : ℕ → Finset ι, ∀ F : Finset Z, ∃ n, ∃ i ∈ D n, (F : Set Z) ⊆ U n i := by
  classical
  by_cases he : ∃ n, univ ∈ range (U n)
  · obtain ⟨n, i, hi⟩ := he
    exact ⟨fun _ ↦ {i}, fun _ ↦ ⟨n, i, Finset.mem_singleton_self _, hi.symm ▸ subset_univ _⟩⟩
  have hw : ∀ n, range (U n) ∈ omegaCovers Z := by
    intro n
    refine mem_omegaCovers_of_forall_finset_subset ?_ (fun hn ↦ he ⟨n, hn⟩) ?_
    · rintro _ ⟨i, rfl⟩
      exact ho n i
    intro F
    obtain ⟨i, hi⟩ := hc n F
    exact ⟨_, mem_range_self i, hi⟩
  obtain ⟨D, hD, hω⟩ := h (fun n ↦ range (U n)) hw
  choose i hi using fun n (V : D n) ↦ hD n V.property
  refine ⟨fun n ↦ (D n).attach.image (i n), fun F ↦ ?_⟩
  obtain ⟨V, hV, hs⟩ := hω.2.finite_subset F
  obtain ⟨n, hn⟩ := mem_iUnion.mp hV
  let W : D n := ⟨V, hn⟩
  refine ⟨n, i n W, Finset.mem_image_of_mem _ (Finset.mem_attach _ W), ?_⟩
  rw [hi n W]
  exact hs

private theorem open_rectangle {𝒰 : Set (Set (X × Y))} (h : 𝒰 ∈ openCovers (X × Y))
    {A : Set X} {B : Set Y} (hA : A.Finite) (hB : B.Finite) :
    ∃ (U : Set X) (V : Set Y) (T : Finset (Set (X × Y))),
      IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ (T : Set (Set (X × Y))) ⊆ 𝒰 ∧
      U ×ˢ V ⊆ ⋃₀ (T : Set (Set (X × Y))) := by
  choose W hW hx using h.covers
  let T := ((hA.prod hB).image W).toFinset
  have hT : (T : Set (Set (X × Y))) ⊆ 𝒰 := by
    rw [show (T : Set (Set (X × Y))) = W '' (A ×ˢ B) from Set.Finite.coe_toFinset _]
    exact image_subset_iff.mpr fun z _ ↦ hW z
  have hs : A ×ˢ B ⊆ ⋃₀ (T : Set (Set (X × Y))) :=
    fun z hz ↦ ⟨W z, ((hA.prod hB).image W).mem_toFinset.mpr (mem_image_of_mem _ hz), hx z⟩
  obtain ⟨U, V, hu, hv, ha, hb, ht⟩ := generalized_tube_lemma hA.isCompact hB.isCompact
    (isOpen_sUnion fun _ h' ↦ h.isOpen _ (hT h')) hs
  exact ⟨U, V, T, hu, hv, ha, hb, hT, ht⟩

private theorem open_lift (f : Z → X ⊕ Y) (hf : Continuous f)
    {𝒰 : Set (Set (X × Y))} (h : 𝒰 ∈ openCovers (X × Y)) (F : Finset Z) :
    ∃ (W : Set Z) (T : Finset (Set (X × Y))), IsOpen W ∧ (F : Set Z) ⊆ W ∧
      (T : Set (Set (X × Y))) ⊆ 𝒰 ∧ ∀ a ∈ W, ∀ b ∈ W,
      ∀ x y, f a = Sum.inl x → f b = Sum.inr y → (x, y) ∈ ⋃₀ (T : Set (Set (X × Y))) := by
  have hs := F.finite_toSet.image f
  obtain ⟨U, V, T, hu, hv, ha, hb, ht, hc⟩ := open_rectangle h
    (hs.preimage Sum.inl_injective.injOn) (hs.preimage Sum.inr_injective.injOn)
  let A : Set (X ⊕ Y) := {z | Sum.elim (· ∈ U) (· ∈ V) z}
  have ho : IsOpen A := isOpen_sum_iff.mpr ⟨hu, hv⟩
  refine ⟨f ⁻¹' A, T, ho.preimage hf, ?_, ht, ?_⟩
  · intro z hz
    change f z ∈ A
    cases hz' : f z with
    | inl x => exact ha ⟨z, hz, hz'⟩
    | inr y => exact hb ⟨z, hz, hz'⟩
  intro a h₁ b h₂ x y hax hby
  change f a ∈ A at h₁
  change f b ∈ A at h₂
  rw [hax] at h₁
  rw [hby] at h₂
  exact hc ⟨h₁, h₂⟩

/-- If a space with finite ω-to-ω selection maps continuously onto
a sum, then the product of the summands is Menger. -/
theorem SFinite.menger_product_of_sum (h : SFinite (omegaCovers Z) (omegaCovers Z))
    (f : Z → X ⊕ Y) (hf : Continuous f) (hs : Surjective f) : Menger (X × Y) := by
  classical
  intro 𝒰 h𝒰
  choose W T ho hc ht hp using fun n ↦ open_lift f hf (h𝒰 n)
  obtain ⟨D, hD⟩ := h.indexed_omega W ho fun n F ↦ ⟨F, hc n F⟩
  choose U hu using fun n ↦ (h𝒰 n).nonempty
  let V (n) := insert (U n) ((D n).biUnion (T n))
  have hv : ∀ n, (V n : Set (Set (X × Y))) ⊆ 𝒰 n := by
    intro n A ha
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact hu n
    obtain ⟨F, _, hF⟩ := Finset.mem_biUnion.mp ha
    exact ht n F hF
  refine ⟨V, hv, ⟨⟨⟨U 0, mem_iUnion.mpr ⟨0, Finset.mem_insert_self _ _⟩⟩, ?_, ?_⟩, ?_⟩⟩
  · rintro ⟨x, y⟩
    obtain ⟨a, ha⟩ := hs (Sum.inl x)
    obtain ⟨b, hb⟩ := hs (Sum.inr y)
    obtain ⟨n, F, hF, hw⟩ := hD {a, b}
    obtain ⟨A, hA, hxy⟩ := hp n F a (hw (by simp)) b (hw (by simp)) x y ha hb
    exact ⟨A, mem_iUnion.mpr ⟨n, Finset.mem_insert_of_mem
      (Finset.mem_biUnion.mpr ⟨F, hF, hA⟩)⟩, hxy⟩
  · intro he
    obtain ⟨n, hn⟩ := mem_iUnion.mp he
    exact (h𝒰 n).not_univ (hv n hn)
  intro A hA
  obtain ⟨n, hn⟩ := mem_iUnion.mp hA
  exact (h𝒰 n).isOpen _ (hv n hn)

end TopologyByExample.SelectionPrinciples

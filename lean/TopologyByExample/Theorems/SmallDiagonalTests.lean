/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin013

/-!
# Spaces with a small diagonal

A small diagonal is the condition of Hušek on uncountable
families of pairs. The criterion on a restricted family behaves
well under countable unions and closed embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample

/-- Hušek's small diagonal property. -/
abbrev SmallDiagonal (X : Type*) [TopologicalSpace X] : Prop :=
  OpenProblems.HasSmallDiagonal X

namespace SmallDiagonal

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The small diagonal test restricted to a family of pairs. -/
@[expose] def On (D : Set (X × X)) : Prop :=
  ∀ S ⊆ D, ¬ S.Countable → ∃ T ⊆ S, ¬ T.Countable ∧ closure T ⊆ (diagonal X)ᶜ

/-- It suffices to apply the test to the deleted square. -/
theorem iff_on : SmallDiagonal X ↔ On (diagonal X)ᶜ :=
  ⟨fun h S hs hu ↦ h S hu fun _ hp ↦ hs hp,
    fun h S hu hs ↦ h S (fun p hp ↦ hs p hp) hu⟩

namespace On

variable {D E : Set (X × X)}

/-- The test passes to subfamilies. -/
theorem mono (h : On D) (he : E ⊆ D) : On E :=
  fun S hs ↦ h S (hs.trans he)

/-- Countable unions of families passing the test pass it. -/
theorem biUnion {ι : Type*} {A : Set ι} (ha : A.Countable) {Z : ι → Set (X × X)}
    (h : ∀ i ∈ A, On (Z i)) : On (⋃ i ∈ A, Z i) := by
  intro S hs hu
  obtain ⟨i, hi, he⟩ : ∃ i ∈ A, ¬(S ∩ Z i).Countable := by
    by_contra! hn
    refine hu ((ha.biUnion hn).mono fun x hx ↦ ?_)
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs hx)
    exact mem_iUnion₂.mpr ⟨i, hi, hx, hxi⟩
  obtain ⟨T, ht, hp⟩ := h i hi _ inter_subset_right he
  exact ⟨T, ht.trans inter_subset_left, hp⟩

/-- Binary unions preserve the test. -/
theorem union (h : On D) (k : On E) : On (D ∪ E) := by
  intro S hs hu
  by_cases hc : (S ∩ D).Countable
  · have he : ¬ (S ∩ E).Countable := by
      intro hh
      exact hu ((hc.union hh).mono fun a ha ↦
        (hs ha).imp (fun hd ↦ ⟨ha, hd⟩) (fun he ↦ ⟨ha, he⟩))
    obtain ⟨T, ht, hp⟩ := k _ inter_subset_right he
    exact ⟨T, ht.trans inter_subset_left, hp⟩
  obtain ⟨T, ht, hp⟩ := h _ inter_subset_right hc
  exact ⟨T, ht.trans inter_subset_left, hp⟩

/-- A closed subset of the square avoiding the diagonal passes the test. -/
theorem of_closed (hd : IsClosed D) (he : D ⊆ (diagonal X)ᶜ) : On D :=
  fun S hs hu ↦ ⟨S, Subset.rfl, hu, (closure_minimal hs hd).trans he⟩

/-- A closed embedding transports the test to the image family. -/
theorem image (h : On D) {f : X → Y} (hf : IsClosedEmbedding f) :
    On (Prod.map f f '' D) := by
  let g := Prod.map f f
  have hg := hf.prodMap hf
  intro S hs hu
  have he : S ⊆ g '' (D ∩ g ⁻¹' S) := by
    intro p hp
    obtain ⟨q, hq, rfl⟩ := hs hp
    exact ⟨q, ⟨hq, hp⟩, rfl⟩
  obtain ⟨T, ht, hc, ho⟩ := h (D ∩ g ⁻¹' S) inter_subset_left
    (fun hh ↦ hu ((hh.image _).mono he))
  refine ⟨g '' T, image_subset_iff.mpr (ht.trans inter_subset_right),
    fun hh ↦ hc (countable_of_injective_of_countable_image hg.injective.injOn hh), ?_⟩
  rw [show closure (g '' T) = g '' closure T from hg.closure_image_eq _]
  rintro _ ⟨p, hp, rfl⟩ he
  exact ho hp (hf.injective he)

end On

/-- When the projected pairs are uncountable, pull back the selected
subfamily along the paired map. -/
theorem of_uncountable_projection {f : X → Y} (hf : Continuous f) (h : SmallDiagonal Y)
    {S : Set (X × X)} (hs : S ⊆ Prod.map f f ⁻¹' (diagonal Y)ᶜ)
    (hu : ¬(Prod.map f f '' S).Countable) :
    ∃ T ⊆ S, ¬ T.Countable ∧ closure T ⊆ (diagonal X)ᶜ := by
  let g := Prod.map f f
  obtain ⟨T, ht, hc, ho⟩ := iff_on.mp h _ (image_subset_iff.mpr hs) hu
  refine ⟨S ∩ g ⁻¹' T, inter_subset_left, fun hh ↦ hc ((hh.image g).mono ?_), ?_⟩
  · intro p hp
    obtain ⟨q, hq, rfl⟩ := ht hp
    exact ⟨q, ⟨hq, hp⟩, rfl⟩
  intro p hp he
  have hm : S ∩ g ⁻¹' T ⊆ g ⁻¹' closure T := fun q hq ↦ subset_closure (hq.2 : g q ∈ T)
  exact ho (closure_minimal hm (isClosed_closure.preimage (hf.prodMap hf)) hp) (congrArg f he)

/-- A small diagonal pulls back under a continuous injection. -/
theorem of_injective {f : X → Y} (hf : Continuous f) (hi : Injective f)
    (h : SmallDiagonal Y) : SmallDiagonal X := by
  refine iff_on.mpr fun S hs hu ↦ of_uncountable_projection hf h ?_ ?_
  · exact fun p hp he ↦ hs hp (hi he)
  exact fun hc ↦ hu (countable_of_injective_of_countable_image (hi.prodMap hi).injOn hc)

/-- Invariance under homeomorphisms. -/
theorem invariant (e : X ≃ₜ Y) : SmallDiagonal X ↔ SmallDiagonal Y :=
  ⟨of_injective e.symm.continuous e.symm.injective, of_injective e.continuous e.injective⟩

/-- Countable spaces pass the test vacuously. -/
theorem of_countable [Countable X] : SmallDiagonal X :=
  fun S hu ↦ (hu (to_countable S)).elim

/-- The complement of a Gδ diagonal is a countable union of closed sets. -/
theorem of_gdelta (h : IsGδ (diagonal X)) : SmallDiagonal X := by
  obtain ⟨U, ho, hc, he⟩ := h
  refine iff_on.mpr ?_
  rw [he, compl_sInter, sUnion_image]
  exact On.biUnion hc fun V hv ↦
    On.of_closed (ho V hv).isClosed_compl (compl_subset_compl.mpr (he ▸ sInter_subset_of_mem hv))

/-- Only countably many off-diagonal pairs can specialize to the diagonal. -/
theorem countable_specializing (h : SmallDiagonal X) :
    {p : X × X | p.1 ≠ p.2 ∧ ∃ x, p ⤳ (x, x)}.Countable := by
  by_contra hu
  obtain ⟨T, ht, hc, ho⟩ := h _ hu (fun _ hp ↦ hp.1)
  obtain ⟨p, hp⟩ := ne_empty_iff_nonempty.mp
    (show T ≠ ∅ from fun he ↦ hc (he ▸ countable_empty))
  obtain ⟨x, hx⟩ := (ht hp).2
  exact ho (x, x) (hx.mem_closed isClosed_closure (subset_closure hp)) rfl

end SmallDiagonal

end TopologyByExample

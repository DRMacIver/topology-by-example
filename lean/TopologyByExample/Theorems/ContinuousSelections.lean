/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SelectionImages
public import TopologyByExample.Theorems.SmallSelection
public import Mathlib.Topology.InductiveDimension.Classes

/-!
# Continuous-image characterizations of selection

An open cover of a zero-dimensional Lindelöf space has a countable clopen
refinement. The first member containing a point is a continuous natural-valued
selector. Applying this to a sequence of covers proves the converses to the
Baire-image bounds for Hurewicz and Menger spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

variable {X : Type} [TopologicalSpace X] [LindelofSpace X] [ZeroDimensionalSpace X]

/-- An open cover admits an enumerated clopen refinement, with source members recorded. -/
theorem IsOpenCover.exists_clopen_enumeration {𝒰 : Set (Set X)} (h𝒰 : IsOpenCover 𝒰) :
    ∃ U V : ℕ → Set X, (∀ n, U n ∈ 𝒰) ∧ (∀ n, IsClopen (V n) ∧ V n ⊆ U n) ∧
      ∀ x, ∃ n, x ∈ V n := by
  classical
  let I := {V : Set X // IsClopen V ∧ ∃ U ∈ 𝒰, V ⊆ U}
  have hx (x : X) : ∃ V : I, x ∈ V.val := by
    obtain ⟨U, hU, hxU⟩ := h𝒰.covers x
    obtain ⟨V, hV, hxV, hVU⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
      hxU (h𝒰.isOpen _ hU)
    exact ⟨⟨V, hV, U, hU, hVU⟩, hxV⟩
  let : Nonempty X := h𝒰.toIsCover.nonempty_type
  let : Nonempty I := ⟨(hx (Classical.choice ‹Nonempty X›)).choose⟩
  obtain ⟨e, he⟩ := isLindelof_univ.indexed_countable_subcover (fun V : I ↦ V.val)
    (fun V ↦ V.property.1.isOpen) (by
      intro x _
      obtain ⟨V, hV⟩ := hx x
      exact mem_iUnion.mpr ⟨V, hV⟩)
  choose U hU hVU using fun n ↦ (e n).property.2
  exact ⟨U, fun n ↦ (e n).val, hU, fun n ↦ ⟨(e n).property.1, hVU n⟩,
    fun x ↦ mem_iUnion.mp (he (mem_univ x))⟩

/-- The first index at which a point belongs to an enumerated cover. -/
def firstCoverIndex (V : ℕ → Set X) (hc : ∀ x, ∃ n, x ∈ V n) (x : X) : ℕ := by
  classical
  exact Nat.find (hc x)

omit [LindelofSpace X] [ZeroDimensionalSpace X] in
/-- The first clopen set containing a point depends continuously on the point. -/
theorem continuous_first_clopen_index {V : ℕ → Set X} (hV : ∀ n, IsClopen (V n))
    (hc : ∀ x, ∃ n, x ∈ V n) : Continuous (firstCoverIndex V hc) := by
  classical
  apply continuous_discrete_rng.mpr
  intro n
  have he : firstCoverIndex V hc ⁻¹' {n} = V n ∩ ⋂ k ∈ Finset.range n, (V k)ᶜ := by
    ext x
    simp only [firstCoverIndex, mem_preimage, mem_singleton_iff, Nat.find_eq_iff, mem_inter_iff,
      mem_iInter, Finset.mem_range, mem_compl_iff]
  rw [he]
  exact (hV n).isOpen.inter
    (isOpen_biInter_finset fun k _ ↦ (hV k).isClosed.isOpen_compl)

/-- A continuous index chooses a source-cover member containing each point. -/
theorem IsOpenCover.exists_continuous_selector {𝒰 : Set (Set X)} (h𝒰 : IsOpenCover 𝒰) :
    ∃ (U : ℕ → Set X) (f : X → ℕ), (∀ n, U n ∈ 𝒰) ∧ Continuous f ∧ ∀ x, x ∈ U (f x) := by
  classical
  obtain ⟨U, V, hU, hV, hc⟩ := h𝒰.exists_clopen_enumeration
  exact ⟨U, firstCoverIndex V hc, hU,
    continuous_first_clopen_index (fun n ↦ (hV n).1) hc,
    fun x ↦ (hV _).2 (Nat.find_spec (hc x))⟩

/-- Boundedness of every continuous Baire-space image implies Hurewicz selection. -/
theorem hurewicz_of_continuous_images_bounded
    (h : ∀ f : X → ℕ → ℕ, Continuous f → IsEventuallyBounded (range f)) : Hurewicz X := by
  classical
  intro 𝒰 h𝒰 hn
  choose U f hU hf hc using fun n ↦ (h𝒰 n).exists_continuous_selector
  have hcont : Continuous (fun x n ↦ f n x) := continuous_pi hf
  obtain ⟨g, hg⟩ := h (fun x n ↦ f n x) hcont
  let F (n : ℕ) := initialSelection (U n) (g n)
  have hF (n : ℕ) : (↑(F n) : Set (Set X)) ⊆ 𝒰 n := initialSelection_subset (hU n) _
  refine ⟨F, hF, gammaCovers_of_eventual_finite_selections h𝒰 hn F hF ?_⟩
  intro x
  filter_upwards [hg (fun n ↦ f n x) (mem_range_self x)] with n hn
  exact mem_sUnion_initialSelection hn (hc n x)

/-- The continuous-image boundedness characterization of Hurewicz selection. -/
theorem hurewicz_iff_continuous_images_bounded : Hurewicz X ↔
    ∀ f : X → ℕ → ℕ, Continuous f → IsEventuallyBounded (range f) :=
  ⟨fun h _ hf ↦ h.isEventuallyBounded_range hf, hurewicz_of_continuous_images_bounded⟩

/-- Nondomination of every continuous Baire-space image implies Menger selection. -/
theorem menger_of_continuous_images_not_dominating
    (h : ∀ f : X → ℕ → ℕ, Continuous f → ¬IsDominating (range f)) : Menger X := by
  classical
  intro 𝒰 h𝒰
  choose U f hU hf hc using fun n ↦ (h𝒰 n).exists_continuous_selector
  have hcont : Continuous (fun x n ↦ f n x) := continuous_pi hf
  have hex : ∃ g : ℕ → ℕ, ∀ x, ¬g ≤ᶠ[atTop] (fun n ↦ f n x) := by
    have hn := h (fun x n ↦ f n x) hcont
    simpa only [IsDominating, mem_range, forall_exists_index, forall_apply_eq_imp_iff,
      not_forall, not_exists, not_and] using hn
  obtain ⟨g, hg⟩ := hex
  let F (n : ℕ) := initialSelection (U n) (g n)
  have hF (n : ℕ) : (↑(F n) : Set (Set X)) ⊆ 𝒰 n := initialSelection_subset (hU n) _
  let : Nonempty X := (h𝒰 0).toIsCover.nonempty_type
  refine ⟨F, hF, isOpenCover_iUnion_selections h𝒰 F hF ?_⟩
  intro x
  have hex : ∃ n, f n x ≤ g n := by
    by_contra! h
    exact hg x (Eventually.of_forall fun n ↦ (h n).le)
  obtain ⟨n, hn⟩ := hex
  obtain ⟨V, hV, hxV⟩ := mem_sUnion_initialSelection hn (hc n x)
  exact ⟨n, V, hV, hxV⟩

/-- The continuous-image nondomination characterization of Menger selection. -/
theorem menger_iff_continuous_images_not_dominating : Menger X ↔
    ∀ f : X → ℕ → ℕ, Continuous f → ¬IsDominating (range f) :=
  ⟨fun h _ hf ↦ h.not_isDominating_range hf, menger_of_continuous_images_not_dominating⟩

end TopologyByExample.SelectionPrinciples

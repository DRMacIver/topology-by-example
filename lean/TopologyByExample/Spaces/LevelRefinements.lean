/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelRefinementGames
public import TopologyByExample.Spaces.LevelRefinementLocal
public import TopologyByExample.Spaces.LevelRefinementLocalCompact
public import TopologyByExample.Spaces.LevelRefinementPseudocompact
public import TopologyByExample.Spaces.LevelRefinementRegular
public import TopologyByExample.Spaces.LevelRefinementSupport
public import TopologyByExample.Spaces.LevelRefinementWeight
import TopologyByExample.Theorems.SeparationVariants

/-!
# Ideal refinements of βℕ by levels

The initial segments of the levels are cofinal among relatively compact
sets. A splitting refinement of βℕ has no corresponding sequence of compact
sets. With bounded free heights, compact sets do cover the refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LevelRefinement

/-- The initial segments of the levels are cofinal among relatively compact sets. -/
theorem relative_cofinal {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    {h : Y → ℕ} :
    (∀ n : ℕ, WayBelowOpen {p : Space h | h p.val ≤ n} univ) ∧
    ∀ A : Set (Space h), WayBelowOpen A univ → ∃ n : ℕ, A ⊆ {p | h p.val ≤ n} := by
  constructor
  · intro n
    apply relative_iff.mpr
    apply (finite_Iic n).subset
    rintro _ ⟨_, ⟨p, hp, rfl⟩, rfl⟩
    exact hp
  intro A ha
  obtain ⟨n, hn⟩ := (relative_iff.mp ha).bddAbove
  exact ⟨n, fun p hp ↦ hn (mem_image_of_mem _ (mem_image_of_mem _ hp))⟩

namespace Beta

open NovakAccumulation

variable {h : Ultrafilter ℕ → ℕ}

/-- Each refinement has a principal ultrafilter. -/
theorem nonempty : Nonempty (Space h) := ⟨⟨pure 0⟩⟩

/-- With a splitting height even a countable compact cover is impossible. -/
theorem not_sigmaCompact (hs : Splits h) : ¬SigmaCompactSpace (Space h) := by
  rintro ⟨K, hk, hc⟩
  have hi := countable_iUnion (fun n ↦
    ((anticompact hs).finite_of_isCompact _ (hk n)).countable)
  rw [hc] at hi
  have he := Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp hi)
  rw [cardinal] at he
  exact aleph0_lt_kappa.not_ge he

/-- In particular no countable cofinal family of compact sets exists. -/
theorem not_hemicompact (hs : Splits h) : ¬CompactTests.Hemicompact (Space h) :=
  fun _ ↦ not_sigmaCompact hs CompactTests.hemi_sigma

/-- The compact remainder and the individual principal points give a countable compact cover. -/
theorem sigmaCompact (hf : (h '' principalsᶜ).Finite) : SigmaCompactSpace (Space h) := by
  refine ⟨fun n ↦ insert (⟨pure n⟩ : Space h) (free h),
    fun _ ↦ (compact_free hf).insert _, eq_univ_of_forall fun p ↦ ?_⟩
  by_cases hp : p.val ∈ principals
  · obtain ⟨n, hn⟩ := hp
    exact mem_iUnion.mpr ⟨n, .inl (Space.ext hn.symm)⟩
  exact mem_iUnion.mpr ⟨0, .inr hp⟩

/-- A splitting level function with arbitrary prescribed heights on the natural numbers. -/
theorem splitting_heights (f : ℕ → ℕ) :
    (∀ n, height f (pure n) = f n) ∧
    ∀ S : Set (Ultrafilter ℕ), S.Infinite → ∀ n, ∃ p ∈ closure S,
      p ∉ principals ∧ height f p = n :=
  ⟨height_pure f, fun _ hs ↦ closure_levels f hs⟩

/-- Semiregularity detects precisely when the free heights are bounded. -/
theorem semiregular_iff : SemiregularSpace (Space h) ↔ (h '' principalsᶜ).Finite := by
  refine ⟨bounded_of_semiregular, fun hf ↦ ?_⟩
  have := zeroDimensional hf
  exact semiregularSpace_of_regularSpace

/-- Extremal disconnectedness detects precisely when the principal heights are bounded. -/
theorem extremal_iff : ExtremallyDisconnected (Space h) ↔ (h '' principals).Finite :=
  ⟨fun he ↦ not_not.mp fun hp ↦ unbounded_not_extremallyDisconnected hp he,
    extremallyDisconnected⟩

end Beta

end TopologyByExample.LevelRefinement

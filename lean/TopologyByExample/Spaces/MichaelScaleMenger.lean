/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleScale
public import TopologyByExample.Spaces.MichaelScaleObstruction
public import TopologyByExample.Spaces.MichaelScaleSublevels
public import TopologyByExample.Theorems.ProjectiveSizes
public import TopologyByExample.Theorems.TinyBundle007

/-!
# Productive Lindelöfness and the Menger property at the first uncountable cardinal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics CoverGames SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

/-- A Lindelöf product with a single Michael family suffices to rule out
a pointwise cofinal family of first-cover indices. -/
theorem menger_of_product (A : Family) (ha : ¬A.members.Countable)
    [LindelofSpace X] [LindelofSpace (X × A.space)] : Wins .point .fin .sequence X := by
  classical
  apply CoverGames.menger_iff_selection.mpr
  intro V hv
  have : Nonempty X := (hv 0).toIsCover.nonempty_type
  have : ∀ n, ∃ U : ℕ → Set X, (∀ i, U i ∈ V n) ∧ ∀ x, ∃ i, x ∈ U i := by
    intro n
    let : Nonempty (V n) := (hv n).nonempty.to_subtype
    obtain ⟨u, hu⟩ := isLindelof_univ.indexed_countable_subcover
      (fun W : V n ↦ W.val) (fun W ↦ (hv n).isOpen _ W.property) (by
        intro x _
        obtain ⟨W, hw, hx⟩ := (hv n).covers x
        exact mem_iUnion.mpr ⟨⟨W, hw⟩, hx⟩)
    exact ⟨fun i ↦ u i, fun i ↦ (u i).property, fun x ↦ mem_iUnion.mp (hu (mem_univ x))⟩
  choose U hu hc using this
  obtain ⟨f, hf, hx⟩ := sublevels (fun n i ↦ (hv n).isOpen _ (hu n i)) hc
  have hh := A.countable_dominated hf
  obtain ⟨g, hga, hg⟩ := not_subset.mp (show ¬A.members ⊆
      {g ∈ A.members | ∃ x, ∀ n, g n ≤ f x n} from fun hs ↦ ha (hh.mono hs))
  let F (n : ℕ) := (Finset.range (g n + 1)).image (U n)
  have hs : ∀ n, (F n : Set (Set X)) ⊆ V n := by
    intro n W hw
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hw
    exact hu n i
  refine ⟨F, hs, isOpenCover_iUnion_selections hv F hs ?_⟩
  intro x
  obtain ⟨n, hn⟩ : ∃ n, f x n ≤ g n := by
    by_contra! h
    exact hg ⟨hga, x, fun n ↦ (h n).le⟩
  exact ⟨n, U n (f x n), Finset.mem_image.mpr
    ⟨_, Finset.mem_range.mpr (Nat.lt_succ_of_le hn), rfl⟩, hx x n⟩

/-- Under 𝔟 = ℵ₁ every productively Lindelöf space is Menger. -/
theorem menger (hb : boundingNumber = ℵ₁) (h : ProductivelyLindelof X) :
    Wins .point .fin .sequence X := by
  let s := Scale.exampleScale
  have := h.lindelof
  have := s.lindelof.mpr hb
  have : LindelofSpace (X × s.Space) := h.prod_lindelof
  exact menger_of_product s.family s.large

/-- At cardinality at most ℵ₁ the Menger conclusion needs no additional axiom. -/
theorem menger_small {Z : Type} [TopologicalSpace Z] (hz : #Z ≤ ℵ₁)
    (h : ProductivelyLindelof Z) : Wins .point .fin .sequence Z := by
  rcases aleph_one_le_boundingNumber.eq_or_lt with hb | hb
  · exact menger hb.symm h
  have := h.lindelof
  exact CoverGames.menger_iff_selection.mpr (menger_of_cardinal_lt_dominatingNumber
    (hz.trans_lt (hb.trans_le boundingNumber_le_dominatingNumber)))

end TopologyByExample.MichaelScale

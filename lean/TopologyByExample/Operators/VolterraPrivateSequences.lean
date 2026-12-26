/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Operators.PrivateSequenceDensity
import Mathlib.Tactic.TypeStar

/-!
# Almost P for private sequence extensions

A countable Gδ set can be lifted into the old layer by deleting all the
leaves over it. Conversely any Gδ set contained in the old layer gives,
at each of its points, a countable neighbourhood in the Gδ topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.FiniteLeafExtension

variable {X : Type*} [TopologicalSpace X]

private theorem no_countable (h : AlmostPSpace (FiniteLeafExtension X)) {A : Set X}
    (ha : IsGδ A) (hn : A.Nonempty) : ¬ A.Countable := by
  intro hc
  let S := A ×ˢ (univ : Set ℕ)
  let G := (proj ⁻¹' A) ∩ ⋂ p ∈ S, {leaf p}ᶜ
  have hg : IsGδ G := (ha.preimage continuous_proj).inter
    (IsGδ.biInter_of_isOpen (hc.prod (to_countable _)) fun p _ ↦
      (clopen_leaf p).isClosed.isOpen_compl)
  obtain ⟨x, hx⟩ := hn
  have hgn : G.Nonempty := ⟨base x, hx, mem_iInter₂.mpr fun _ _ he ↦ by cases he⟩
  obtain ⟨z, hz, hz'⟩ := dense_iff_inter_open.mp dense_leaves _ isOpen_interior (h _ hg hgn)
  cases z with
  | base y => exact hz' (mem_range_self y)
  | leaf p =>
    have hm : leaf p ∈ G := interior_subset hz
    exact mem_iInter₂.mp hm.2 p ⟨hm.1, trivial⟩ rfl

/-- The almost P property is equivalent to the absence of nonempty countable
Gδ sets in the original space. -/
theorem almostP_iff : AlmostPSpace (FiniteLeafExtension X) ↔
    ∀ A : Set X, IsGδ A → A.Nonempty → ¬ A.Countable := by
  refine ⟨fun h _ ↦ no_countable h, ?_⟩
  intro h A ha hn
  obtain ⟨U, ho, rfl⟩ := ha.eq_iInter_nat
  obtain ⟨x | p, hx⟩ := hn
  · choose V F hv hmem hf hs using fun n ↦ ho n x (mem_iInter.mp hx n)
    have hg := IsGδ.iInter_of_isOpen hv
    have hn' : (⋂ n, V n).Nonempty := ⟨x, mem_iInter.mpr hmem⟩
    have hc := (countable_iUnion fun n ↦ (hf n).countable).image Prod.fst
    obtain ⟨y, hy, hyn⟩ := not_subset.mp (fun he ↦ h _ hg hn' (hc.mono he))
    have hl : leaf (y, 0) ∈ ⋂ n, U n := by
      refine mem_iInter.mpr fun n ↦ hs n (leaf_mem.mpr ⟨mem_iInter.mp hy n, ?_⟩)
      exact fun hh ↦ hyn (mem_image_of_mem _ (mem_iUnion.mpr ⟨n, hh⟩))
    exact ⟨_, interior_maximal (singleton_subset_iff.mpr hl) (clopen_leaf _).isOpen rfl⟩
  exact ⟨_, interior_maximal (singleton_subset_iff.mpr hx) (clopen_leaf p).isOpen rfl⟩

/-- A nonempty countable base prevents the almost P property. -/
theorem not_almostP_of_countable [Nonempty X] [Countable X] :
    ¬ AlmostPSpace (FiniteLeafExtension X) :=
  fun h ↦ almostP_iff.mp h univ isOpen_univ.isGδ univ_nonempty (to_countable _)

/-- Points with Gδ singletons obstruct the almost P property. -/
theorem not_almostP_of_gdelta [Nonempty X] (hg : ∀ x : X, IsGδ ({x} : Set X)) :
    ¬ AlmostPSpace (FiniteLeafExtension X) := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  exact fun h ↦ almostP_iff.mp h _ (hg x) (singleton_nonempty x) (countable_singleton x)

/-- An isolated point in the original space obstructs the almost P property. -/
theorem not_almostP_of_isolated [hi : HasIsolatedPoint X] :
    ¬ AlmostPSpace (FiniteLeafExtension X) := by
  obtain ⟨x, hx⟩ := hi
  exact fun h ↦ almostP_iff.mp h _ hx.isGδ (singleton_nonempty x) (countable_singleton x)

/-- A crowded T₁ almost P-space has an almost P private sequence extension. -/
theorem almostP_of_crowded [T1Space X] (h : AlmostPSpace X) (hi : ¬ HasIsolatedPoint X) :
    AlmostPSpace (FiniteLeafExtension X) := by
  refine almostP_iff.mpr ?_
  rintro A ha ⟨x, hx⟩ hc
  have hg : IsGδ ({x} : Set X) := by
    rw [show ({x} : Set X) = A ∩ ⋂ y ∈ A \ {x}, {y}ᶜ by ext; simp; grind]
    exact ha.inter (IsGδ.biInter_of_isOpen (hc.mono sdiff_subset)
      fun _ _ ↦ isClosed_singleton.isOpen_compl)
  obtain ⟨y, hy⟩ := h _ hg (singleton_nonempty _)
  obtain rfl : y = x := interior_subset hy
  exact hi ⟨_, subset_interior_iff_isOpen.mp (singleton_subset_iff.mpr hy)⟩

end TopologyByExample.FiniteLeafExtension

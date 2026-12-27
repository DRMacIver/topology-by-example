/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.SharedExtension
public import TopologyByExample.Operators.CofiniteLayerDensity
import Mathlib.Tactic.TypeStar

/-!
# Almost P in private, shared and cofinite extensions

An isolated point specialising to each point of the space provides an
interior point for each nonempty Gδ set. In contrast, a cofinite layer
has countable dense subsets of closed points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X]

/-- A point with open singleton above each point suffices for the almost P property. -/
theorem AlmostPSpace.of_specializes
    (h : ∀ x : X, ∃ y, IsOpen ({y} : Set X) ∧ y ⤳ x) : AlmostPSpace X := by
  intro A ha hn
  obtain ⟨U, ho, rfl⟩ := ha.eq_iInter_nat
  obtain ⟨x, hx⟩ := hn
  obtain ⟨y, hy, he⟩ := h x
  have hs : y ∈ ⋂ n, U n := mem_iInter.mpr fun n ↦ he.mem_open (ho n) (mem_iInter.mp hx n)
  exact ⟨y, interior_maximal (singleton_subset_iff.mpr hs) hy rfl⟩

/-- Every private extension is an almost P-space. -/
theorem PrivateExtension.almostP : AlmostPSpace (PrivateExtension X) := by
  apply AlmostPSpace.of_specializes
  rintro (x | ⟨x, i⟩)
  · exact ⟨.leaf x false, PrivateExtension.open_leaf _ _,
      specializes_iff_forall_open.mpr fun _ hu hx ↦ hu.2 x hx false⟩
  exact ⟨.leaf x i, PrivateExtension.open_leaf _ _, specializes_refl _⟩

/-- Every shared extension is an almost P-space. -/
theorem SharedExtension.almostP : AlmostPSpace (SharedExtension X) := by
  apply AlmostPSpace.of_specializes
  rintro (x | x | n)
  · exact ⟨.leaf x, SharedExtension.open_leaf _,
      specializes_iff_forall_open.mpr fun _ hu hx ↦ (hu.2 x hx).1⟩
  · exact ⟨.leaf x, SharedExtension.open_leaf _, specializes_refl _⟩
  exact ⟨.hub n, SharedExtension.open_hub n, specializes_refl _⟩

namespace CofiniteLayer

/-- No extension by an infinite cofinite layer is an almost P-space. -/
theorem not_almostP [Infinite Y] : ¬ AlmostPSpace (CofiniteLayer X Y) := by
  intro h
  let e := Infinite.natEmbedding Y
  let A := range (fun n ↦ e (n + 1))
  have hi : A.Infinite :=
    infinite_range_of_injective (e.injective.comp Nat.succ_injective)
  have hg : IsGδ (fresh '' A : Set (CofiniteLayer X Y))ᶜ := by
    rw [show (fresh '' A : Set (CofiniteLayer X Y))ᶜ = ⋂ y ∈ A, {fresh y}ᶜ by ext; simp; grind]
    exact IsGδ.biInter_of_isOpen (countable_range _) fun y _ ↦ open_without_fresh y
  have he := h.eq_univ_of_dense (dense_of_infinite hi) hg
  obtain ⟨_, ⟨n, rfl⟩, heq⟩ := he.ge (mem_univ (fresh (e 0)))
  exact Nat.succ_ne_zero n (e.injective (fresh.inj heq))

end CofiniteLayer

end TopologyByExample

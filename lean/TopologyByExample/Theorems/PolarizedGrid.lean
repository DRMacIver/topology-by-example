/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolarizedWindows
public import TopologyByExample.Theorems.PolarizedUltrafilters
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Rectangles of compatible finite families

First restrict rows and columns using the two iterated limits, then use
finite approximations to keep track of the constraints.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PolarizedCovers

open CoverGames

variable {X : Type*} [TopologicalSpace X] {U V : Set (Set X)} {k : ℕ}

/-- Paired finite families whose colors are controlled across disjoint
windows. No restriction is needed on the colors within one window. -/
structure Grid (U V : Set (Set X)) (c : Set X → Set X → Fin k) where
  /-- Color when a row comes first. -/
  a : Fin k
  /-- Color when a column comes first. -/
  b : Fin k
  /-- Row families. -/
  A : ℕ → ℕ → Set (Set X)
  /-- Column families. -/
  B : ℕ → ℕ → Set (Set X)
  /-- Rows belong to the first cover. -/
  left : ∀ i j, A i j ⊆ U
  /-- Columns belong to the second cover. -/
  right : ∀ i j, B i j ⊆ V
  /-- The paired families are finite. -/
  finite : ∀ i j, (pairs (A i j) (B i j)).Finite
  /-- The paired families approximate ω-covers. -/
  windows : Windows (fun i j ↦ pairs (A i j) (B i j))
  /-- Ordered windows have the first color. -/
  forward : ∀ {i j r s}, j ≤ r → ∀ u ∈ A i j, ∀ v ∈ B r s, c u v = a
  /-- Reversed windows have the second color. -/
  backward : ∀ {i j r s}, s ≤ i → ∀ u ∈ A i j, ∀ v ∈ B r s, c u v = b

private theorem approx {α : Type*} {A : Set α} (h : A.Countable) (hne : A.Nonempty) :
    ∃ E : ℕ → Set α, Monotone E ∧ (∀ n, E n ⊆ A) ∧ (∀ n, (E n).Finite) ∧
      ∀ x ∈ A, ∃ n, x ∈ E n := by
  obtain ⟨f, rfl⟩ := h.exists_eq_range hne
  refine ⟨fun n ↦ f '' Iic n, fun _ _ hle ↦ image_mono (Iic_subset_Iic.mpr hle),
    fun _ ↦ image_subset_range .., fun n ↦ (finite_Iic n).image f, ?_⟩
  rintro _ ⟨n, rfl⟩
  exact ⟨n, mem_image_of_mem f self_mem_Iic⟩

/-- Every pair of countable open ω-covers admits such a grid. -/
theorem grid (hu : Legal .omega U) (hu' : U.Countable) (hv : Legal .omega V)
    (hv' : V.Countable) (c : Set X → Set X → Fin k) : Nonempty (Grid U V c) := by
  obtain ⟨R, C, a, b, hr, hc, hR, hC⟩ := retain hu.2.2.2 hv.2.2.2 c
  obtain ⟨u, hU, -⟩ := hR ∅ (empty_subset _) finite_empty ∅ finite_empty
  obtain ⟨v, hV, -⟩ := hC ∅ (empty_subset _) finite_empty ∅ finite_empty
  obtain ⟨P, hp, hpR, hpf, hp'⟩ := approx (hu'.mono hr) ⟨u, hU.1⟩
  obtain ⟨Q, hq, hqC, hqf, hq'⟩ := approx (hv'.mono hc) ⟨v, hV.1⟩
  let A (i j : ℕ) := {x ∈ P j | ∀ y ∈ Q i, c x y = b}
  let B (i j : ℕ) := {y ∈ Q j | ∀ x ∈ P i, c x y = a}
  have left (i j) : A i j ⊆ U := fun _ h ↦ hr (hpR _ h.1)
  have right (i j) : B i j ⊆ V := fun _ h ↦ hc (hqC _ h.1)
  refine ⟨a, b, A, B, left, right, fun i j ↦
    pairs_finite ((hpf j).subset (sep_subset ..)) ((hqf j).subset (sep_subset ..)),
    ⟨?_, ?_, ?_⟩, ?_, ?_⟩
  · intro i i' j j' hi hj
    exact pairs_mono
      (fun _ h ↦ ⟨hp hj h.1, fun y hy ↦ h.2 y (hq hi hy)⟩)
      (fun _ h ↦ ⟨hq hj h.1, fun x hx ↦ h.2 x (hp hi hx)⟩)
  · intro i j w hw
    obtain ⟨x, hx, y, hy, rfl⟩ := mem_pairs.mp hw
    refine ⟨(hu.2.1 _ (left i j hx)).inter (hv.2.1 _ (right i j hy)), fun he ↦ ?_⟩
    have he' := eq_univ_of_univ_subset (he.symm.subset.trans inter_subset_left)
    exact (legal_iff.mp hu).1.not_univ (he' ▸ left i j hx)
  · intro i F hF
    obtain ⟨x, ⟨hx, hx'⟩, hFx⟩ := hR _ (hqC i) (hqf i) F hF
    obtain ⟨y, ⟨hy, hy'⟩, hFy⟩ := hC _ (hpR i) (hpf i) F hF
    obtain ⟨r, hr'⟩ := hp' x hx
    obtain ⟨s, hs'⟩ := hq' y hy
    exact ⟨max r s, x ∩ y, mem_pairs.mpr ⟨x, ⟨hp (le_max_left ..) hr', hx'⟩,
      y, ⟨hq (le_max_right ..) hs', hy'⟩, rfl⟩, subset_inter hFx hFy⟩
  · exact fun hj x hx _ hy ↦ hy.2 x (hp hj hx.1)
  · exact fun hs _ hx y hy ↦ hx.2 y (hq hs hy.1)

end TopologyByExample.PolarizedCovers

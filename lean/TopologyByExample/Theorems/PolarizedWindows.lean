/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolarizedBasic
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Finite windows in open ω-covers

An increasing finite approximation in one direction is restricted by
successively stronger conditions in the other.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PolarizedCovers

open CoverGames

variable {X : Type*} {U V : Set (Set X)}

/-- Every intersection of one set from each of two families. -/
def pairs (U V : Set (Set X)) :=
  (fun p : Set X × Set X ↦ p.1 ∩ p.2) '' (U ×ˢ V)

/-- A finite rectangle has finitely many intersections. -/
theorem pairs_finite (hu : U.Finite) (hv : V.Finite) : (pairs U V).Finite :=
  (hu.prod hv).image _

/-- Unpack a family of intersections. -/
theorem mem_pairs {w : Set X} :
    w ∈ pairs U V ↔ ∃ u ∈ U, ∃ v ∈ V, u ∩ v = w := by
  constructor
  · rintro ⟨⟨u, v⟩, ⟨hu, hv⟩, rfl⟩
    exact ⟨u, hu, v, hv, rfl⟩
  · rintro ⟨u, hu, v, hv, rfl⟩
    exact ⟨⟨u, v⟩, ⟨hu, hv⟩, rfl⟩

/-- Monotone in both families. -/
theorem pairs_mono {U' V' : Set (Set X)} (hu : U ⊆ U') (hv : V ⊆ V') :
    pairs U V ⊆ pairs U' V' :=
  image_mono (prod_mono hu hv)

variable [TopologicalSpace X]

/-- A window gets bigger when its lower bound drops or its upper bound rises.
For any fixed lower bound, the union over the upper bounds is an ω-cover. -/
structure Windows (W : ℕ → ℕ → Set (Set X)) : Prop where
  /-- Increase the window. -/
  enlarge : ∀ {i i' j j'}, i' ≤ i → j ≤ j' → W i j ⊆ W i' j'
  /-- Proper open sets only. -/
  good : ∀ i j, ∀ w ∈ W i j, IsOpen w ∧ w ≠ univ
  /-- Every finite set is caught in some window. -/
  catches : ∀ i, ∀ F : Set X, F.Finite → ∃ j, ∃ w ∈ W i j, F ⊆ w

variable {W : ℕ → ℕ → Set (Set X)}

/-- In particular, a full row of windows gives a legal move. -/
theorem Windows.legal (h : Windows W) (i : ℕ) : Legal .omega (⋃ j, W i j) := by
  refine legal_of (forall_mem_iUnion.mpr fun j w hw ↦ (h.good _ j w hw).1) ?_ ?_
  · intro he
    obtain ⟨j, hj⟩ := mem_iUnion.mp he
    exact (h.good _ j _ hj).2 rfl
  · intro F hF
    obtain ⟨j, w, hw, hs⟩ := h.catches _ F hF
    exact ⟨w, mem_iUnion.mpr ⟨j, hw⟩, hs⟩

/-- Every covering collection of windows is an open ω-cover. -/
theorem Windows.legal_seq (h : Windows W) (m : ℕ → ℕ)
    (hc : Covers .omega (⋃ n, W (m n) (m (n + 1)))) :
    Legal .omega (⋃ n, W (m n) (m (n + 1))) := by
  refine legal_of (forall_mem_iUnion.mpr fun n w hw ↦ (h.good _ _ w hw).1) ?_ hc
  intro he
  obtain ⟨n, hn⟩ := mem_iUnion.mp he
  exact (h.good _ _ _ hn).2 rfl

end TopologyByExample.PolarizedCovers

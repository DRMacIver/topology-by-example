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
# Blocks catching a finite set

The sets of indices catching finite tests form a centered family of
infinite subsets of the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PolarizedCovers

open CoverGames

variable {X : Type*}

/-- Indices of blocks containing at least one set that contains the test set. -/
def hits (M : ℕ → Set (Set X)) (F : Set X) : Set ℕ := {n | ∃ u ∈ M n, F ⊆ u}

variable {M : ℕ → Set (Set X)} {F G : Set X}

/-- Enlarging the test set gives fewer hits. -/
theorem hits_anti (h : F ⊆ G) : hits M G ⊆ hits M F := by
  rintro n ⟨u, hu, hs⟩
  exact ⟨u, hu, h.trans hs⟩

variable [TopologicalSpace X]

/-- Given a sequence of finite blocks forming an ω-cover, each finite set
is caught at infinitely many indices. -/
theorem hits_infinite (hf : ∀ n, (M n).Finite) (hl : Legal .omega (⋃ n, M n))
    (hF : F.Finite) : (hits M F).Infinite := by
  intro h
  obtain ⟨u, ⟨hu, he⟩, hs⟩ := avoid hl hF (h.biUnion fun i _ ↦ hf i)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  exact he (mem_iUnion₂.mpr ⟨n, ⟨u, hn, hs⟩, hn⟩)

/-- Restricting to a given set of indices gives an ω-cover precisely
when those indices meet every set of hits. -/
theorem covers_iff_hits (M : ℕ → Set (Set X)) (I : Set ℕ) :
    Covers .omega (⋃ n ∈ I, M n) ↔ ∀ F : Set X, F.Finite → ∃ n ∈ I, n ∈ hits M F := by
  constructor
  · intro h F hF
    obtain ⟨u, hu, hs⟩ := h F hF
    obtain ⟨i, hi, hu'⟩ := mem_iUnion₂.mp hu
    exact ⟨i, hi, u, hu', hs⟩
  · intro h F hF
    obtain ⟨i, hi, u, hu, hs⟩ := h F hF
    exact ⟨u, mem_iUnion₂.mpr ⟨i, hi, hu⟩, hs⟩

end TopologyByExample.PolarizedCovers

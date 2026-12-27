/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Club
public import TopologyByExample.Theorems.Approachability.Enumeration
public import TopologyByExample.Theorems.Approachability.Diagonal

/-!
# Weak approachability in the constructible universe

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Cardinal Order Record Expr CantorColouring

variable {μ : Cardinal.{0}}

open Forcing

/-- In L, countable subsets of a suitable cofinal set are covered below
club many cuts at the successor of a cardinal of countable cofinality. -/
theorem weak_approach (hL : SatisfiesAxLProp (univ : Set ZFSet.{0}))
    (hch : (𝔠 : Cardinal.{0}) = succ ℵ₀) (h : 𝔠 ≤ μ) (hc : μ.ord.cof = ℵ₀) :
    WeakApproach μ := by
  obtain ⟨m, hm⟩ := interval_of_size μ
  obtain ⟨f, hf⟩ := exists_complete (Idx (succ μ))
  obtain ⟨I⟩ := hf.has_index hL (aleph0_le_continuum.trans h) hm
  obtain ⟨V, hv⟩ := exists_inputs h hc m
  intro F
  obtain ⟨C, hC, he⟩ := I.club h F V
  refine ⟨C, hC, fun a ha ↦ ?_⟩
  rcases le_or_gt (cof (Iio a)) ℵ₀ with hl | hl
  · obtain ⟨S, hs, ht⟩ := countable_ladder hl
    exact ⟨S, hs, .inl ht⟩
  obtain ⟨hb, ht, hi⟩ := he a ha hl
  obtain ⟨g, hg⟩ := first_stage hb (hf.diagonal hL h hm a)
  exact hg.approached hf (countable_tag hch) hv ht hi hl

end TopologyByExample.Approachability

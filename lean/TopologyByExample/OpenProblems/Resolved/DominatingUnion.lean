/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ExcludedMiddleAdditivity

/-!
# Dominating unions under the continuum hypothesis

A dominating union of nondominating sets has at least as many pieces as the bounding
number. Under CH this already gives the lower bound by the covering number of the
meagre ideal in the excluded middle problem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Cardinal Filter

namespace TopologyByExample.OpenProblems.Resolved.DominatingUnion

/-- Nondomination witnesses for the individual pieces form an unbounded family. -/
public theorem lower {Y : Set (Set (ℕ → ℕ))}
    (hY : ∀ s ∈ Y, ∃ g : ℕ → ℕ, ∀ f ∈ s, ¬ EventuallyLeNat g f)
    (hdom : ∀ g : ℕ → ℕ, ∃ f ∈ ⋃₀ Y, EventuallyLeNat g f) :
    CardinalCharacteristics.boundingNumber ≤ #Y := by
  choose g hg using fun s : Y ↦ hY s.val s.property
  have hu : CardinalCharacteristics.IsUnbounded (range g) := by
    rintro ⟨k, hk⟩
    obtain ⟨f, ⟨s, hs, hf⟩, hkf⟩ := hdom k
    let t : Y := ⟨s, hs⟩
    have hfk : k ≤ᶠ[atTop] f := eventually_atTop.mpr hkf
    exact hg t f hf (eventually_atTop.mp ((hk _ (mem_range_self t)).trans hfk))
  exact hu.boundingNumber_le.trans mk_range_le

private theorem cover : covMeagre ≤ 𝔠 := by
  let s (x : ℝ) := ({x} : Set ℝ)
  refine le_trans (csInf_le' ⟨range s, ?_, ?_, rfl⟩) (mk_range_le.trans mk_real.le)
  · rintro _ ⟨x, rfl⟩
    exact (isClosed_singleton.isNowhereDense_iff.mpr (interior_singleton x)).isMeagre
  · ext
    simp [s]

/-- Under CH a dominating union of nondominating sets needs at least cov(ℳ) members. -/
public theorem lower_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) {Y : Set (Set (ℕ → ℕ))}
    (hY : ∀ s ∈ Y, ∃ g : ℕ → ℕ, ∀ f ∈ s, ¬ EventuallyLeNat g f)
    (hdom : ∀ g : ℕ → ℕ, ∃ f ∈ ⋃₀ Y, EventuallyLeNat g f) :
    covMeagre ≤ #Y :=
  cover.trans (hch.le.trans
    (CardinalCharacteristics.aleph_one_le_boundingNumber.trans (lower hY hdom)))

/-- The positive consistency direction of TBE-OP-11578 follows from CH. -/
public theorem excluded_middle_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ExcludedMiddleAdditivity.covMeagreLeAdd := by
  intro Y hy hd
  refine lower_ch hch ?_ hd
  intro s hs
  obtain ⟨g, hg, _⟩ := hy s hs
  exact ⟨g, hg⟩

end TopologyByExample.OpenProblems.Resolved.DominatingUnion

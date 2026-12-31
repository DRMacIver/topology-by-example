/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Axis.Enumeration
import Mathlib.Tactic.Linarith

/-!
# Choosing sites and forbidding preimages

Each test adds one fresh site. If a map takes that value
at any other position, forbid one such position permanently.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

namespace Selection

variable {L : Set ℝ}

/-- A preimage at a different position. -/
def displaced (g : C(Points L, ℝ)) (y : ℝ) (p : Points L) : Prop :=
  g p = y ∧ pos p ≠ y

/-- The first entry supplies a site and the second a prohibited position. -/
abbrev Pair (L : Set ℝ) := Points L × ℝ

/-- Use the prohibited position to witness a displaced preimage,
whenever one exists. -/
def Meets (r : Test L) (d : Pair L) : Prop :=
  pos d.1 ∈ L ∩ r.2.1.val ∧ pos d.1 ≠ d.2 ∧
    ((∃ p, displaced r.1 (pos d.1) p) →
      ∃ p, displaced r.1 (pos d.1) p ∧ pos p = d.2)

/-- Never repeat a site, select a forbidden site, or forbid an earlier site. -/
def Fresh (d e : Pair L) : Prop :=
  pos d.1 ≠ pos e.1 ∧ pos d.1 ≠ e.2 ∧ d.2 ≠ pos e.1

private theorem step (h : Throughout L) (r : Test L) (a : OmegaOne)
    (old : ∀ b, b < a → Pair L) : ∃ d, Meets r d ∧ ∀ b (hb : b < a), Fresh d (old b hb) := by
  have := (OmegaOne.countable_Iio a).to_subtype
  let prev (b : Iio a) := old b b.property
  let A := range fun b ↦ pos (prev b).1
  let B := range fun b ↦ (prev b).2
  let C := range fun b ↦ r.1 (prev b).1
  have hm := h.many _ r.2.1.property.1 r.2.1.property.2.1 r.2.1.property.2.2
  have hs : ¬ L ∩ r.2.1.val ⊆ A ∪ B ∪ C :=
    fun ht ↦ hm (((countable_range _).union (countable_range _)).union
      (countable_range _) |>.mono ht)
  obtain ⟨y, hy, hn⟩ := not_subset.mp hs
  let q := atPos L y (abs_le.mpr (Ioo_subset_Icc_self (h.sub hy.1)))
  have avoid (b) (hb : b < a) : y ≠ pos (old b hb).1 ∧ y ≠ (old b hb).2 :=
    ⟨fun he ↦ hn (.inl (.inl ⟨⟨b, hb⟩, he.symm⟩)),
      fun he ↦ hn (.inl (.inr ⟨⟨b, hb⟩, he.symm⟩))⟩
  by_cases hm : ∃ p, displaced r.1 y p
  · obtain ⟨p, hp⟩ := hm
    refine ⟨(q, pos p), ⟨hy, hp.2.symm, fun _ ↦ ⟨p, hp, rfl⟩⟩,
      fun b hb ↦ ⟨(avoid b hb).1, (avoid b hb).2, fun he ↦ ?_⟩⟩
    exact hn (.inr ⟨⟨b, hb⟩, (congrArg r.1 (injective_pos L he.symm)).trans hp.1⟩)
  have h2 (p : Points L) : pos p ≠ 2 := by
    have he : pos p ≤ 1 := (position p.property).2
    linarith
  exact ⟨(q, 2), ⟨hy, h2 q, fun h' ↦ (hm h').elim⟩,
    fun b hb ↦ ⟨(avoid b hb).1, (avoid b hb).2, (h2 _).symm⟩⟩

/-- One choice per test in the enumeration. -/
theorem diagonal (h : Throughout L) (F : OmegaOne → Test L) :
    ∃ d : OmegaOne → Pair L, (∀ a, Meets (F a) (d a)) ∧
      Injective (fun a ↦ pos (d a).1) ∧ (∀ a b, (d a).2 ≠ pos (d b).1) := by
  let d : OmegaOne → Pair L := wellFounded_lt.fix fun a old ↦ (step h (F a) a old).choose
  have spec (a) : Meets (F a) (d a) ∧ ∀ b < a, Fresh (d a) (d b) := by
    rw [show d a = (step h (F a) a (fun b _ ↦ d b)).choose by
      dsimp only [d]
      rw [WellFounded.fix_eq]]
    exact (step h (F a) a (fun b _ ↦ d b)).choose_spec
  refine ⟨d, fun a ↦ (spec a).1, fun a b he ↦ ?_, fun a b ↦ ?_⟩
  · rcases lt_trichotomy a b with h | h | h
    · exact (((spec b).2 a h).1 he.symm).elim
    · exact h
    exact (((spec a).2 b h).1 he).elim
  rcases lt_trichotomy a b with h | rfl | h
  · exact ((spec b).2 a h).2.1.symm
  · exact (spec a).1.2.1.symm
  exact ((spec a).2 b h).2.2

end Selection

end Axis

end TopologyByExample.LuzinResolution

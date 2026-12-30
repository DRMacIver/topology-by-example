/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.WindowsOrder
import Mathlib.Tactic.Linarith

/-!
# Reading the overlap on the second circle

In the second strip the common part of the circles is a sequence of
unit intervals separated by gaps. Every point on the overlap already
belongs to the initial chart.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

variable {X : Type} (T : Layout X) [Countable T.leaf]

/-- The strip in the second circle. -/
def second (t : ℝ) := bridges T (strip t)

theorem open_second : IsOpenEmbedding (second T) :=
  (open_bridges T).comp strip_embedding

theorem shared (v : Loop) : bridges T v ∈ range (blocks T) ↔
    v ∈ range (entry (D := T.leaf)) := by
  constructor
  · rintro ⟨t, ht⟩
    by_contra h
    change north t = (south v : Carrier X T.leaf) at ht
    rw [south_free h] at ht
    cases ht
  rintro ⟨g, rfl⟩
  exact ⟨_, (south_entry g).symm⟩

theorem in_root {v : Loop} (h : bridges T v ∈ range (blocks T)) :
    bridges T v ∈ (root T).set := by
  obtain ⟨g, rfl⟩ := (shared T v).mp h
  have e : bridges T (entry g) = blocks T (landing g) := south_entry _
  rw [e]
  exact block_mem _ _ _

theorem root_subset : (root T).set ⊆ range (blocks T) := by
  rintro _ ⟨s, rfl⟩
  exact ⟨strip s, rfl⟩

theorem strip_shared (t : ℝ) : second T t ∈ range (blocks T) ↔
    ∃ k : ℕ, codes T k ∧ (k : ℝ) - 1 < t ∧ t < k := by
  rw [second, shared]
  constructor
  · rintro ⟨⟨q, b, s⟩, he⟩
    have ht := strip_embedding.injective he
    change 8 * (number q : ℝ) + orient b s.val = t at ht
    have hs := s.property
    cases b
    · change 8 * (number q : ℝ) + s.val = t at ht
      refine ⟨8 * number q, ⟨q, Or.inl rfl⟩, ?_⟩
      push_cast
      constructor <;> linarith [hs.1, hs.2]
    change 8 * (number q : ℝ) + -s.val = t at ht
    refine ⟨8 * number q + 1, ⟨q, Or.inr rfl⟩, ?_⟩
    push_cast
    constructor <;> linarith [hs.1, hs.2]
  rintro ⟨_, ⟨q, rfl | rfl⟩, h, h'⟩ <;> push_cast at h h'
  · have hs : t - 8 * (number q : ℝ) ∈ Ioo (-1 : ℝ) 0 := ⟨by linarith, by linarith⟩
    refine ⟨(q, false, ⟨_, hs⟩), ?_⟩
    change strip (8 * (number q : ℝ) + (t - 8 * number q)) = _
    congr 1
    linarith
  have hs : 8 * (number q : ℝ) - t ∈ Ioo (-1 : ℝ) 0 := ⟨by linarith, by linarith⟩
  refine ⟨(q, true, ⟨_, hs⟩), ?_⟩
  change strip (8 * (number q : ℝ) + -(8 * number q - t)) = _
  congr 1
  linarith

variable [Infinite T.leaf]

theorem ordered_shared (t : ℝ) : second T t ∈ range (blocks T) ↔
    ∃ n, t ∈ Ioo (mark T n - 1 / 2) (mark T n + 1 / 2) := by
  rw [strip_shared]
  constructor
  · rintro ⟨k, hk, hl, hr⟩
    obtain ⟨n, rfl⟩ : ∃ n, code T n = k := Nat.subset_range_nth (p := codes T) hk
    refine ⟨n, ?_, ?_⟩ <;> unfold mark <;> linarith
  rintro ⟨n, hn⟩
  unfold mark at hn
  exact ⟨_, code_mem T n, by linarith [hn.1], by linarith [hn.2]⟩

theorem at_mark (n : ℕ) : second T (mark T n) ∈ range (blocks T) :=
  (ordered_shared T _).mpr ⟨n, by constructor <;> linarith⟩

end Bands

end TopologyByExample.HalfLineBridges

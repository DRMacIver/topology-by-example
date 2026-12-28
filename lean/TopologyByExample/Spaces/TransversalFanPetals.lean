/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanCondition
public import TopologyByExample.Theorems.TinyBundle004
public import Mathlib.Data.Fintype.Pigeonhole

/-!
# Thinning supports in the finite-condition order

Uncountably many conditions can be chosen with both supports
forming Δ-systems. The petals of the first system can avoid any
countable set after discarding countably many conditions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Thinning

open Set Cardinal SetTheory

variable {X I : Type} {C : I → Set X}

/-- Simultaneous Δ-systems with a fixed size of the point sets. -/
structure Roots [DecidableEq X] [DecidableEq I] (T : Set (Condition C))
    (R : Finset X) (S : Finset I) (k : ℕ) : Prop where
  /-- Every selected condition has the same number of points. -/
  size : ∀ p ∈ T, p.points.card = k
  /-- The point root is present everywhere. -/
  points : ∀ p ∈ T, R ⊆ p.points
  /-- Disjoint petals of points. -/
  disjoint : T.Pairwise fun p q ↦ Disjoint (p.points \ R) (q.points \ R)
  /-- Disjoint petals of commitments. -/
  indices : T.Pairwise fun p q ↦ Disjoint (p.avoid \ S) (q.avoid \ S)

variable [DecidableEq X] [DecidableEq I]

theorem roots {A : Set (Condition C)} (h : ¬ A.Countable) :
    ∃ T ⊆ A, ¬ T.Countable ∧ ∃ R S k, Roots T R S k := by
  have hu : ℵ₁ ≤ #A := aleph_one_le_iff.mpr
    (lt_of_not_ge fun hc ↦ h (le_aleph0_iff_set_countable.mp hc))
  obtain ⟨U, hu', hc, R, hr, hd⟩ := Morita.exists_deltaSystem isRegular_aleph_one
    aleph0_lt_aleph_one hu Condition.points
  obtain ⟨V, hv, hv', S, -, hs⟩ := Morita.exists_deltaSystem isRegular_aleph_one
    aleph0_lt_aleph_one hc Condition.avoid
  obtain ⟨k, hk⟩ := Morita.exists_fiber_card_le isRegular_aleph_one hv'
    (fun p ↦ p.points.card) (by rw [mk_nat]; exact aleph0_lt_aleph_one)
  refine ⟨_, inter_subset_left.trans (hv.trans hu'), fun ht ↦
    aleph0_lt_aleph_one.not_ge (hk.trans ht.le_aleph0), R, S, k, ?_⟩
  exact ⟨fun _ hp ↦ hp.2, fun p hp ↦ hr p (hv hp.1), hd.mono (inter_subset_left.trans hv),
    hs.mono inter_subset_left⟩

variable {T : Set (Condition C)} {R : Finset X} {S : Finset I} {k : ℕ}

theorem Roots.hits (h : Roots T R S k) (x : X) :
    {p ∈ T | x ∈ p.points \ R}.Subsingleton := by
  intro p hp q hq
  exact Classical.byContradiction fun hn ↦ Finset.disjoint_left.mp
    (h.disjoint hp.1 hq.1 hn) hp.2 hq.2

theorem Roots.many (h : Roots T R S k) (ht : ¬T.Countable)
    {E : Set X} (he : E.Countable) {U : Set (Condition C)} (hu : U.Countable) :
    {p ∈ T | p ∉ U ∧ ∀ x ∈ p.points \ R, x ∉ E}.Infinite := by
  intro hf
  apply ht
  refine ((hf.countable.union hu).union (he.biUnion fun x _ ↦ (h.hits x).countable)).mono ?_
  intro p hp
  by_cases hpu : p ∈ U
  · exact Or.inl (Or.inr hpu)
  by_cases hpe : ∀ x ∈ p.points \ R, x ∉ E
  · exact Or.inl (Or.inl ⟨hp, hpu, hpe⟩)
  push Not at hpe
  obtain ⟨x, hx, hxe⟩ := hpe
  exact Or.inr (mem_biUnion hxe ⟨hp, hx⟩)

end TopologyByExample.TransversalFans.Thinning

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BlockCover
public import TopologyByExample.Theorems.ConnectednessExtremes
import Mathlib.Tactic.TypeStar

/-!
# Countability and common specialisations of block labellings

After the last bad adjacent pair, the blocks are constant singletons.
A finite rectangle and one label therefore specify a sequence, and two
orbits have representatives with the same tail.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CompactBlocks

variable {G : Type*}

/-- All sufficiently late blocks are the same single label, and sufficiently
high slots are blank throughout. -/
theorem constant_tail (x : Total G) :
    ∃ (g : G) (N : ℕ), (∀ n ≥ N, x.val n = single g) ∧
      ∀ n i, N ≤ i → x.val n i = none := by
  obtain ⟨m, hm⟩ := x.property
  obtain ⟨k, hk⟩ := hm.finite.bddAbove
  let N := max m k + 1
  have hgood (n : ℕ) (hn : N ≤ n) : Good x.val n := by
    by_contra h
    have : n ≤ k := hk ⟨by omega, h⟩
    omega
  obtain ⟨g, he, -⟩ := hgood N le_rfl
  refine ⟨g, N, ?_, fun n i hi ↦ hm.bound n i (by omega)⟩
  intro n hn
  induction n, hn using Nat.le_induction with
  | base => exact he
  | succ n hn ih =>
    obtain ⟨_, h₁, h₂⟩ := hgood n hn
    exact h₂.trans (h₁.symm.trans ih)

/-- For fixed tail and rectangle size, only finitely many coordinates vary. -/
theorem total_countable [Countable G] : Countable (Total G) := by
  let T (g : G) (N : ℕ) : Set (Total G) :=
    {x | (∀ n ≥ N, x.val n = single g) ∧ ∀ n i, N ≤ i → x.val n i = none}
  have hc (g : G) (N : ℕ) : (T g N).Countable := by
    let f (x : Total G) (n i : Fin N) := x.val n i
    refine (mapsTo_univ f _).countable_of_injOn ?_ countable_univ
    intro x hx y hy he
    apply Subtype.ext
    funext n i
    rcases lt_or_ge n N with hn | hn
    · rcases lt_or_ge i N with hi | hi
      · exact congrFun (congrFun he ⟨n, hn⟩) ⟨i, hi⟩
      · exact (hx.2 n i hi).trans (hy.2 n i hi).symm
    · exact congrFun ((hx.1 n hn).trans (hy.1 n hn).symm) i
  apply countable_univ_iff.mp
  refine (countable_iUnion fun g ↦ countable_iUnion (hc g)).mono fun x _ ↦ ?_
  exact mem_iUnion₂.mpr (constant_tail x)

/-- The positive tests are a countable subbasis for a countable alphabet. -/
theorem total_secondCountable [Countable G] : SecondCountableTopology (Total G) := by
  refine ⟨⟨{s | ∃ n i g, s = slice n i g}, ?_, rfl⟩⟩
  apply (countable_range fun p : ℕ × ℕ × G ↦ slice p.1 p.2.1 p.2.2).mono
  rintro _ ⟨n, i, g, rfl⟩
  exact ⟨(n, i, g), rfl⟩

variable [Group G]

/-- The orbits form a countable set for countable groups. -/
theorem countable [Countable G] : Countable (Space G) := by
  have : Countable (Total G) := total_countable
  exact quotient_covering.surjective.countable

/-- The open projection takes a countable basis to a countable basis. -/
theorem secondCountable [Countable G] : SecondCountableTopology (Space G) := by
  have : SecondCountableTopology (Total G) := total_secondCountable
  exact quotient_covering.isOpenQuotientMap.secondCountableTopology

private theorem specializes_tail (x : Total G) :
    ∃ N, ∀ m ≥ N, project x ⤳ project (point m (1 : G)) := by
  obtain ⟨g, N, hg, -⟩ := constant_tail x
  refine ⟨N, fun m hm ↦ ?_⟩
  rw [← project_smul g⁻¹ x]
  refine Specializes.map (specializes_iff.mpr ?_) quotient_covering.continuous
  intro n i a ha
  rw [point_val] at ha
  split at ha
  · rw [smul_val, hg n (hm.trans ‹m ≤ n›), ← ha]
    by_cases hi : i = 0 <;> simp [single, hi]
  · cases ha

/-- Translate the two eventual labels to the identity and keep a common tail. -/
theorem ultraconnected : UltraconnectedSpace (Space G) := by
  apply ultraconnectedSpace_iff_exists_specializes.mpr
  intro x y
  obtain ⟨u, rfl⟩ := quotient_covering.surjective x
  obtain ⟨v, rfl⟩ := quotient_covering.surjective y
  obtain ⟨m, hm⟩ := specializes_tail u
  obtain ⟨n, hn⟩ := specializes_tail v
  exact ⟨_, hm _ (le_max_left m n), hn _ (le_max_right m n)⟩

end TopologyByExample.CompactBlocks

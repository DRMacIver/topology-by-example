/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.MeagreOrder.Domination
public import TopologyByExample.Forcing.Cichon.Category.Codes
public import TopologyByExample.Forcing.Cichon.Category.Search
import Mathlib.Data.Nat.Pairing

/-!
# Controlling meagre sets by a point and a bound

We use a word version of the argument of Fremlin, Measure Theory 5, §522J.
A real meeting countably many dense requirements gives finite initial
segments that work after specified prefixes. An eventual bound on their
lengths then yields a larger meagre set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.BooleanCategory.Order

open Point

/-- A sequence in which every finite word occurs arbitrarily late. -/
def repeated (i : ℕ) : Word := unpack Word (Nat.unpair i).2

theorem exists_repeated (n : ℕ) (s : Word) : ∃ i ≥ n, repeated i = s :=
  ⟨Nat.pair n (pack s), Nat.left_le_pair _ _, by
    rw [repeated, Nat.unpair_pair]
    exact unpack_pack _⟩

/-- After the specified prefix, the word leads into the specified open set. -/
def Good (c : Code) (i : ℕ) (t : Word) : Prop :=
  ∃ v, c i v ∧ v <+: repeated i ++ t

theorem Good.mono {c : Code} {i : ℕ} {s t : Word} (h : Good c i s) (hp : s <+: t) :
    Good c i t := by
  obtain ⟨v, hv, hpv⟩ := h
  obtain ⟨u, rfl⟩ := hp
  exact ⟨v, hv, hpv.trans ⟨u, List.append_assoc _ _ _⟩⟩

theorem dense_good {c : Code} (hc : c.Dense) (i : ℕ) (s : Word) :
    ∃ t, s <+: t ∧ Good c i t := by
  obtain ⟨_, ⟨u, rfl⟩, h⟩ := hc i (repeated i ++ s)
  rw [List.append_assoc] at h
  exact ⟨s ++ u, List.prefix_append _ _, _, h, List.prefix_refl _⟩

/-- The auxiliary meagre set excludes simultaneous answers to the first n+1 tests. -/
def front (c : Code) : Code := fun n t => ∀ i ≤ n, Good c i t

theorem dense_front {c : Code} (hc : c.Dense) : (front c).Dense := by
  intro n s
  induction n with
  | zero =>
    obtain ⟨t, ht, hg⟩ := dense_good hc 0 s
    exact ⟨t, ht, fun i hi => (Nat.eq_zero_of_le_zero hi).symm ▸ hg⟩
  | succ n ih =>
    obtain ⟨u, hu, hf⟩ := ih
    obtain ⟨t, ht, hg⟩ := dense_good hc (n + 1) u
    refine ⟨t, hu.trans ht, fun i hi => ?_⟩
    rcases Nat.eq_or_lt_of_le hi with rfl | hi
    · exact hg
    · exact (hf i (Nat.le_of_lt_succ hi)).mono ht

/-- Wait for enough of the point to pass the test after prefix i. -/
def wait (c : Code) (x : ℕ → ℕ) (i : ℕ) : ℕ :=
  first fun l => Good c i (initial x l)

theorem good_wait {c : Code} {x : ℕ → ℕ} (hx : ¬(front c).Misses x) (i : ℕ) :
    Good c i (initial x (wait c x i)) := by
  refine first_spec (p := fun l => Good c i (initial x l)) ?_
  by_contra h
  refine hx ⟨i, fun n hn => ?_⟩
  rintro ⟨t, ht, he⟩
  exact h ⟨t.length, by rw [he.unique]; exact ht i hn⟩

/-- The candidate upper bound of all codes controlled by x and f. -/
def back (x f : ℕ → ℕ) : Code :=
  fun n t => ∃ i ≥ n, t = repeated i ++ initial x (f i)

theorem dense_back (x f : ℕ → ℕ) : (back x f).Dense := by
  intro n s
  obtain ⟨i, hi, rfl⟩ := exists_repeated n s
  exact ⟨_, List.prefix_append _ _, i, hi, rfl⟩

theorem back_misses {c : Code} {x f y : ℕ → ℕ} (hx : ¬(front c).Misses x)
    (hf : Dom (wait c x) f) (hy : c.Misses y) : (back x f).Misses y := by
  obtain ⟨N, hN⟩ := hf
  obtain ⟨M, hM⟩ := hy
  refine ⟨max N M, fun n hn => ?_⟩
  rintro ⟨_, ⟨i, hi, rfl⟩, he⟩
  obtain ⟨hiN, hiM⟩ := max_le_iff.mp (hn.trans hi)
  have hp : initial x (wait c x i) <+: initial x (f i) :=
    (begins_initial x _).prefix (by rw [initial_length]; exact hN i hiN)
  obtain ⟨v, hv, hpv⟩ := (good_wait hx i).mono hp
  exact hM i hiM ⟨v, hv, he.of_prefix hpv⟩

end TopologyByExample.Forcing.BooleanCategory.Order

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Paths.Tuples.Basic
import TopologyByExample.Theorems.Transversal.Paths.Tuples.Induction
import TopologyByExample.Theorems.Transversal.Paths.Tuples.Limit

/-!
# Partial transversals of finite tuples

If there were no capture, the induction on free coordinates would
supply one cutoff excluding all possible limiting labels of hits.
Keeping the points with larger codes in each row then precludes
all infinite partial hits.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.Transversal.Paths

open CardinalCharacteristics Tuples

private theorem no_hit {I : Type} [Finite I] {f : BoundingIndex → ℕ → ℕ} (hf : Scale f)
    {s : ℕ → Set (I → D)} {u : (I → D) → ℕ} {g : ℕ → ℕ}
    (hg : ∀ z, Valid f z → Excludes f s u g z)
    {A : Set (I → D)} (ha : BoundedTuples f A)
    (hh : {r | ({x ∈ s r | g r < u x} ∩ A).Nonempty}.Infinite) : False := by
  choose r hr hgt using fun n ↦ hh.exists_gt n
  choose p hp using fun n ↦ (show ({x ∈ s (r n) | g (r n) < u x} ∩ A).Nonempty from hr n)
  obtain ⟨z, φ, hφ, ht⟩ := CompactSpace.tendsto_subseq (labels ∘ p)
  have hp' (n) : (p ∘ φ) n ∈ A := (hp (φ n)).2
  obtain ⟨a, l, hm, hc⟩ := hg z (valid_limit ha hp' ht)
  have he := eventually_test hf ha hp' ht hm l
  have hr' : Tendsto r atTop atTop := tendsto_atTop_mono (fun n ↦ (hgt n).le) tendsto_id
  obtain ⟨n, hn, hm⟩ := (he.and ((hr'.comp hφ.tendsto_atTop).eventually hc)).exists
  exact (hp (φ n)).1.2.not_ge (hm _ ⟨(hp (φ n)).1.1, hn⟩)

/-- In the absence of a capture, removing finitely many points per row
eliminates every partial hit. This includes families with finite rows. -/
theorem thin_tuples {I : Type} [Finite I] {f : BoundingIndex → ℕ → ℕ} (hf : Scale f)
    {s : ℕ → Set (I → D)} (hg : ∀ r, BoundedTuples f (s r))
    (hn : ¬∃ A, BoundedTuples f A ∧ {r | (s r ∩ A).Infinite}.Infinite) :
    ∃ t : ℕ → Set (I → D), (∀ r, t r ⊆ s r ∧ (s r \ t r).Finite) ∧
      ∀ A, BoundedTuples f A → {r | (t r ∩ A).Nonempty}.Finite := by
  obtain ⟨u, hu⟩ := Countable.exists_injective_nat (I → D)
  obtain ⟨g, h⟩ := exclude_all hf hg hn u
  refine ⟨fun r ↦ {x ∈ s r | g r < u x}, fun r ↦ ⟨fun _ hx ↦ hx.1, ?_⟩,
    fun _ ha ↦ not_infinite.mp (no_hit hf h ha)⟩
  exact ((finite_Iic (g r)).preimage hu.injOn).subset fun x hx ↦
    le_of_not_gt fun he ↦ hx.2 ⟨hx.1, he⟩

/-- For finite tuples, infinite partial hits on every thinning give one
bounded set of tuples meeting infinitely many rows infinitely. The rows
may overlap. All projections have finite fibres on each row and on
the witnessing sets. -/
theorem partial_tuples {I : Type} [Finite I] {f : BoundingIndex → ℕ → ℕ} (hf : Scale f)
    (s : ℕ → Set (I → D)) (hi : ∀ r, (s r).Infinite)
    (hg : ∀ r, BoundedTuples f (s r))
    (hh : ∀ t : ℕ → Set (I → D), (∀ r, t r ⊆ s r ∧ (t r).Infinite) →
      ∃ A, BoundedTuples f A ∧ {r | (t r ∩ A).Nonempty}.Infinite) :
    ∃ A, BoundedTuples f A ∧ {r | (s r ∩ A).Infinite}.Infinite := by
  by_contra hn
  obtain ⟨t, ht, he⟩ := thin_tuples (s := s) hf hg hn
  have hi' (r) : (t r).Infinite :=
    ((hi r).sdiff (ht r).2).mono fun x (hx : x ∈ s r \ (s r \ t r)) ↦
      not_not.mp fun h ↦ hx.2 ⟨hx.1, h⟩
  obtain ⟨A, ha, he'⟩ := hh t fun r ↦ ⟨(ht r).1, hi' r⟩
  exact he' (he A ha)

end TopologyByExample.Alpha.Transversal.Paths

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Intervals
public import TopologyByExample.Theorems.Transversal.Basic
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Full transversals on levels of a labelled binary tree

A level consists of all pairs of a binary word of a given length and a
natural number. At each level a path visits one pair, with the prescribed
prefix and the prescribed function value. Eventual difference suffices to
select a transversal after any infinite thinning. Cofinite capture on
infinitely many levels would bound the functions simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter

namespace TopologyByExample.Alpha.TransversalLevels

open CardinalCharacteristics Ellentuck PsiPartitions Orthogonal PrefixIntervals

variable {I : Type} {T : Set Bits} (e : I ↪ T) {f : I → ℕ → ℕ}

/-- Every sequence of infinite sets admits a choice eventually different
from each of the specified functions. -/
def DifferentSelections (f : I → ℕ → ℕ) : Prop :=
  ∀ M : ℕ → Set ℕ, (∀ n, (M n).Infinite) →
    ∃ m : ℕ → ℕ, (∀ n, m n ∈ M n) ∧ ∀ i, ∀ᶠ n in atTop, m n ≠ f i n

/-- Every infinite subset of a level has infinitely many last coordinates. -/
theorem infinite_values {n : ℕ} {B : Set ℕ} (hb : B ⊆ level n) (hi : B.Infinite) :
    ((fun p : ℕ ↦ p.unpair.2) '' B).Infinite := by
  intro h
  apply hi
  refine ((finite_codes n).biUnion fun s _ ↦ h.image (Nat.pair s)).subset fun p hp ↦ ?_
  exact mem_iUnion₂.mpr ⟨_, hb hp, _, mem_image_of_mem _ hp, Nat.pair_unpair p⟩

/-- A path hits a level only at its assigned last coordinate. -/
theorem value_of_mem {n p : ℕ} (hp : p ∈ level n) {i : I}
    (h : p ∈ PrefixIntervals.trace e f id i) : p.unpair.2 = f i n := by
  obtain ⟨m, k, hk, rfl⟩ := mem_iUnion.mp h
  obtain ⟨x, hx⟩ := hp
  rw [Nat.unpair_pair] at hx ⊢
  obtain rfl := prefixCode_length hx
  exact le_antisymm hk.2 hk.1

/-- Choose one point of every thinned level and meet each path only finitely. -/
theorem transversal (hd : DifferentSelections f) {t : ℕ → Set ℕ}
    (ht : ∀ n, t n ⊆ level n) (hi : ∀ n, (t n).Infinite) :
    ∃ a : ℕ → ℕ, (∀ n, a n ∈ t n) ∧
      Avoids (range (PrefixIntervals.trace e f id)) (range a) := by
  obtain ⟨m, hm, he⟩ := hd _ fun n ↦ infinite_values (ht n) (hi n)
  choose a ha hv using hm
  refine ⟨a, ha, ?_⟩
  rintro _ ⟨i, rfl⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (he i)
  refine ((finite_Iio N).image a).subset ?_
  rintro _ ⟨⟨n, rfl⟩, h⟩
  refine ⟨n, mem_Iio.mpr (lt_of_not_ge fun hn ↦ hN n hn ?_), rfl⟩
  exact (hv n).symm.trans (value_of_mem e (ht n (ha n)) h)

/-- The levels violate the full transversal dichotomy in the topology
orthogonal to the paths. -/
theorem not_full (hf : ∀ i, StrictMono (f i)) (hu : IsUnbounded (range f))
    (hd : DifferentSelections f) :
    ¬@FullAt ℕ (topology (range (PrefixIntervals.trace e f id))) 0 := by
  let := topology (range (PrefixIntervals.trace e f id))
  intro h
  have hs : Rows 0 level := fun n ↦ ⟨to_countable _, infinite_level n,
    (converges_iff _ _).mpr (avoids_level e f n)⟩
  have hh : ∀ t : ℕ → Set ℕ, (∀ n, t n ⊆ level n) → (∀ n, (t n).Infinite) →
      univ ∈ rowIdeal .hit 0 t := by
    intro t ht hi
    obtain ⟨a, ha, he⟩ := transversal e hd ht hi
    exact ⟨range a, (converges_iff _ _).mpr he, fun n _ ↦ ⟨_, ha n, mem_range_self n⟩⟩
  obtain ⟨A, ha, hA⟩ := h level hs disjoint_levels hh
  exact hu (bounded_of_levels e f hf ((converges_iff _ _).mp ha) hA (fun _ ↦ le_rfl))

end TopologyByExample.Alpha.TransversalLevels

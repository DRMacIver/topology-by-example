/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BranchHedgehog.Choices
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Tactic.TypeStar

/-!
# Property α₂ is equivalent to the convergent branch condition

List all tails of all rows and assign one tail to each
successive level of the tree. A convergent branch meets
every row in infinitely many distinct values.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

variable {X : Type*} [TopologicalSpace X]

theorem alpha_two_iff : Alpha.Space .two X ↔ ConvergentBranch X := by
  refine ⟨find_branch, fun h ↦ ⟨?_⟩⟩
  intro x s hs _
  let a (i : ℕ) : ℕ ↪ s i := (hs i).2.1.to_subtype.natEmbedding _
  let c (i j : ℕ) : X := (a i j).val
  have hc (i : ℕ) : Injective (c i) := Subtype.val_injective.comp (a i).injective
  obtain ⟨r, hr⟩ := exists_surjective_nat (ℕ × ℕ)
  let f (w : Word) (j : ℕ) := c (r w.length).1 ((r w.length).2 + j)
  have hf (w : Word) : (range (f w)).Infinite ∧ Alpha.Converges x (range (f w)) := by
    refine ⟨infinite_range_of_injective (fun _ _ he ↦ Nat.add_left_cancel (hc _ he)),
      fun U hu ↦ ((hs (r w.length).1).2.2 U hu).subset ?_⟩
    rintro _ ⟨⟨j, rfl⟩, hn⟩
    exact ⟨(a _ _).property, hn⟩
  obtain ⟨b, hb⟩ := h x f hf
  let p (n : ℕ) := f (cut b n) (b n)
  have ha (n : ℕ) : p n = c (r n).1 ((r n).2 + b n) := by simp [p, f]
  have hm (i : ℕ) : (s i ∩ range p).Infinite := by
    intro hf
    obtain ⟨m, hu⟩ := (hf.preimage (hc i).injOn).bddAbove
    obtain ⟨n, hn⟩ := hr (i, m + 1)
    have he := ha n
    rw [hn] at he
    have hle : m + 1 + b n ≤ m :=
      hu ⟨(a i _).property, n, he⟩
    exact (Nat.not_succ_le_self m) ((Nat.le_add_right _ _).trans hle)
  refine ⟨range p, ?_, countable_range _, (hm 0).mono inter_subset_right, ?_, hm⟩
  · rintro _ ⟨n, rfl⟩
    rw [ha]
    exact mem_iUnion.mpr ⟨(r n).1, (a _ _).property⟩
  intro U hu
  obtain ⟨m, h⟩ := eventually_atTop.1 (hb hu)
  refine ((finite_Iio m).image p).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, lt_of_not_ge fun h' ↦ hn (h n h'), rfl⟩

end TopologyByExample.BranchHedgehog

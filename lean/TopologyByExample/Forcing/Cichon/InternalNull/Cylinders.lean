/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalNull.Nodes
public import TopologyByExample.Forcing.Cichon.InternalNull.Projection

/-!
# Binary cylinders in Cantor space

The graph representation identifies a finite cylinder with its usual
clopen subset of the product. Restricting a real or one of its prefixes
to a shorter length gives the same graph.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.NullTrees

open ZFSet Preparation.Random

/-- The first n bits of a Cantor point. -/
def take (x : Bits) (n : ℕ) : Fin n → Bool := fun i => x i.val

/-- Reals whose entries agree with the graph s. -/
def cylinder (s : ZFSet.{u}) : Set Bits :=
  {x | ∀ i : ℕ, ∀ b, pair (zfNat i) b ∈ s → b = digit (x i)}

variable {m n : ℕ}

theorem in_cylinder (v : Fin n → Bool) (x : Bits) :
    x ∈ cylinder (node.{u} v) ↔ take x n = v := by
  constructor
  · intro h
    exact funext fun i => digit_injective (h _ _ (node_entry v i)).symm
  · rintro rfl i b hb
    obtain ⟨j, he⟩ := mem_range.mp hb
    obtain ⟨hj, hz⟩ := pair_inj.mp he
    rw [← zfNat_injective hj, ← hz]
    rfl

theorem cylinder_clopen {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs) : IsClopen (cylinder s) := by
  classical
  obtain ⟨n, v, rfl⟩ := node_onto hs
  have he : cylinder (node.{u} v) = region ⟨n, {v}⟩ := by
    ext x
    exact (in_cylinder _ _).trans Finset.mem_singleton.symm
  rw [he]
  exact region_clopen _

theorem restrict_node (x : Bits) (h : m ≤ n) :
    restrict (node.{u} (take x n)) (zfNat m) = node (take x m) := by
  ext z
  constructor
  · intro hz
    obtain ⟨hz, a, ha, b, rfl⟩ := mem_restrict.mp hz
    obtain ⟨i, he⟩ := mem_range.mp hz
    obtain ⟨rfl, rfl⟩ := pair_inj.mp he
    exact node_entry (take x m) ⟨_, zfNat_mem_iff.mp ha⟩
  · intro hz
    obtain ⟨i, rfl⟩ := mem_range.mp hz
    exact mem_restrict.mpr ⟨node_entry (take x n) ⟨_, i.isLt.trans_le h⟩, _,
      zfNat_mem_iff.mpr i.isLt, _, rfl⟩

theorem sequence_entry {a : ZFSet.{u}} (ha : IsFunc omega (zfNat 2) a) (i : ℕ) :
    pair (zfNat i) (digit (sequence a i)) ∈ a := by
  obtain ⟨b, hb, hu⟩ := ha.2 _ (zfNat_mem_omega i)
  rcases mem_zfNat_two.mp (pair_mem_prod.mp (ha.1 hb)).2 with rfl | rfl
  · have h : sequence a i = false := Bool.eq_false_iff.mpr fun ht => (sequence_bit i).mp ht hb
    rw [h]
    exact hb
  · have h : sequence a i = true := (sequence_bit i).mpr fun he =>
      Nat.zero_ne_one (zfNat_injective (hu _ he))
    rw [h]
    exact hb

theorem sequence_node {a : ZFSet.{u}} (ha : IsFunc omega (zfNat 2) a) (n : ℕ) :
    node (take (sequence a) n) = restrict a (zfNat n) := by
  have hs : node (take (sequence a) n) ⊆ a := by
    intro z hz
    obtain ⟨i, rfl⟩ := mem_range.mp hz
    exact sequence_entry ha _
  simpa only [dom_eq_of_isFunc (node_func _)] using
    eq_restrict_of_subset_cantor ha (node_binary _) hs

end TopologyByExample.Forcing.Reflection.NullTrees

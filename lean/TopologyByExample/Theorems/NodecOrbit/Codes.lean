/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecOrbit.Boolean
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.MetricSpace.Polish

/-!
# A continuous map whose fibres support category arguments

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecOrbit

open RigidTraces (Branch)

/-- Cutoff large enough to handle every prescribed sum at most x. -/
def cutoff (x : ℕ) : ℕ := (Finset.range (x + 1)).sup fun k ↦ x ^^^ k

theorem le_cutoff (x : ℕ) : x ≤ cutoff x := by
  have h := Finset.le_sup (f := fun k ↦ x ^^^ k) (Finset.mem_range.mpr (Nat.zero_lt_succ x))
  rw [Nat.xor_zero] at h
  exact h

theorem xor_le_cutoff (x z : ℕ) (h : z ≤ x) : x ^^^ z ≤ cutoff x :=
  Finset.le_sup (f := fun k ↦ x ^^^ k) (Finset.mem_range.mpr (Nat.lt_succ_of_le h))

/-- A discrete code surjective on every horizontal, vertical and
constant-sum line of the Boolean group. -/
def code (x y : ℕ) : ℕ := (if cutoff x < y then y else x).unpair.1

/-- Applied coordinatewise, the code is continuous on Baire space. -/
def read (x y : Branch) : Branch := fun n ↦ code (x n) (y n)

theorem continuous_read : Continuous (fun z : Branch × Branch ↦ read z.1 z.2) :=
  continuous_pi fun n ↦ by
    have ha : Continuous (fun z : Branch × Branch ↦ z.1 n) :=
      (continuous_apply n).comp continuous_fst
    have hb : Continuous (fun z : Branch × Branch ↦ z.2 n) :=
      (continuous_apply n).comp continuous_snd
    have hc : Continuous (fun p : ℕ × ℕ ↦ code p.1 p.2) := continuous_of_discreteTopology
    exact hc.comp (ha.prodMk hb)

/-- Pairs of letters coding a given letter. -/
abbrev Letters (m : ℕ) := {p : ℕ × ℕ // code p.1 p.2 = m}

theorem onto_fst (m : ℕ) : Surjective (fun p : Letters m ↦ p.val.1) := by
  intro x
  let y := Nat.pair m (cutoff x + 1)
  have h : cutoff x < y := Nat.right_le_pair _ _
  exact ⟨⟨(x, y), by simp [code, h, y]⟩, rfl⟩

theorem onto_snd (m : ℕ) : Surjective (fun p : Letters m ↦ p.val.2) := by
  intro y
  let x := Nat.pair m y
  have h : ¬cutoff x < y := not_lt_of_ge ((Nat.right_le_pair _ _).trans (le_cutoff _))
  exact ⟨⟨(x, y), by simp [code, h, x]⟩, rfl⟩

theorem onto_sum (m : ℕ) : Surjective (fun p : Letters m ↦ p.val.1 ^^^ p.val.2) := by
  intro z
  let x := Nat.pair m z
  have h : ¬cutoff x < x ^^^ z := not_lt_of_ge (xor_le_cutoff x _ (Nat.right_le_pair _ _))
  refine ⟨⟨(x, x ^^^ z), by simp [code, h, x]⟩, ?_⟩
  change x ^^^ (x ^^^ z) = z
  rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]

/-- The space of pairs mapping to a prescribed branch. -/
abbrev Choices (f : Branch) := ∀ n, Letters (f n)

theorem avoid (f : Branch) {M : Set Branch} (hm : IsMeagre M)
    (g : ∀ n, Letters (f n) → ℕ) (hg : ∀ n, Surjective (g n)) :
    IsMeagre (Pi.map g ⁻¹' M) := by
  have hc : Continuous (Pi.map g) := continuous_pi fun n ↦
    (continuous_of_discreteTopology (f := g n)).comp (continuous_apply n)
  have ho : IsOpenMap (Pi.map g) := IsOpenMap.piMap
    (fun _ _ _ ↦ isOpen_discrete _) (Eventually.of_forall hg)
  exact hm.preimage_of_isOpenMap hc ho

/-- Each of the three projections is category preserving. A single
pair can meet all three avoidance requirements at once. -/
theorem pair (f : Branch) {M : Set Branch} (hm : IsMeagre M) :
    ∃ x y : Branch, read x y = f ∧ x ∉ M ∧ y ∉ M ∧ x ⊕ₙ y ∉ M := by
  have : Nonempty (Choices f) := ⟨fun n ↦ (onto_fst (f n) 0).choose⟩
  have h := ((avoid f hm _ (fun _ ↦ onto_fst _)).union
    (avoid f hm _ (fun _ ↦ onto_snd _))).union (avoid f hm _ (fun _ ↦ onto_sum _))
  obtain ⟨p, hp⟩ := (dense_of_mem_residual h).nonempty
  exact ⟨fun n ↦ (p n).val.1, fun n ↦ (p n).val.2, funext fun n ↦ (p n).property,
    fun h ↦ hp (.inl (.inl h)), fun h ↦ hp (.inl (.inr h)), fun h ↦ hp (.inr h)⟩

theorem read_le (x y : Branch) (n : ℕ) : read x y n ≤ max (x n) (y n) := by
  change (if cutoff (x n) < y n then y n else x n).unpair.1 ≤ _
  split
  · exact (Nat.unpair_left_le _).trans (le_max_right _ _)
  · exact (Nat.unpair_left_le _).trans (le_max_left _ _)

/-- The code is continuous, bounded by the larger coordinate, and takes every
value on a pair avoiding a given meagre set along with its sum. -/
theorem pair_code : Continuous (fun z : Branch × Branch ↦ read z.1 z.2) ∧
    (∀ x y n, read x y n ≤ max (x n) (y n)) ∧
    ∀ (f : Branch) (M : Set Branch), IsMeagre M →
      ∃ x y : Branch, read x y = f ∧ x ∉ M ∧ y ∉ M ∧ x ⊕ₙ y ∉ M :=
  ⟨continuous_read, read_le, fun f _ hm ↦ pair f hm⟩

end TopologyByExample.NodecOrbit

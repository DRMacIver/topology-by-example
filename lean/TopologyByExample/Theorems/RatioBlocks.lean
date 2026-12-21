/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BlockCover
import Mathlib.Order.Interval.Finset.Nat

/-!
# Partial labels with finitely many allowed ratios at each level

In a block word of level `m`, require the ratio of any two labels to
belong to a prescribed finite set. A single positive test then bounds
both the level and the set of labels available to the entire word.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.RatioBlocks

/-- The labels occurring anywhere in the word. -/
def labels {G : Type*} (x : CompactBlocks.Word G) : Set G :=
  {a | ∃ n i, x n i = some a}

/-- A finite exhaustion of the label group, including the identity from the start. -/
def D (G : Type*) [Group G] [Countable G] (m : ℕ) : Set G :=
  insert 1 ((Countable.exists_injective_nat G).choose ⁻¹' Iic m)

variable {G : Type*} [Group G] [Countable G]

theorem one_mem (m : ℕ) : (1 : G) ∈ D G m := mem_insert _ _

theorem finite (m : ℕ) : (D G m).Finite :=
  ((finite_Iic m).preimage (Countable.exists_injective_nat G).choose_spec.injOn).insert 1

theorem mono : Monotone (D G) :=
  fun _ _ h ↦ insert_subset_insert (preimage_mono (Iic_subset_Iic.mpr h))

theorem exhaust (g : G) : ∃ m, g ∈ D G m :=
  ⟨(Countable.exists_injective_nat G).choose g, Or.inr (mem_preimage.mpr (mem_Iic.mpr le_rfl))⟩

/-- Ratios of labels in the same word are constrained by the level. -/
def Ratios (x : CompactBlocks.Word G) (m : ℕ) : Prop :=
  ∀ a ∈ labels x, ∀ b ∈ labels x, a⁻¹ * b ∈ D G m

/-- The ratio condition cuts out a subspace of the space of block words. -/
def E (G : Type*) [Group G] [Countable G] : Set (CompactBlocks.Total G) :=
  {x | ∃ m, CompactBlocks.Valid x.val m ∧ Ratios x.val m}

/-- Block words with bounded ratios, with the subspace topology. -/
abbrev Total (G : Type*) [Group G] [Countable G] := ↥(E G)

/-- Prescribe one label in one slot. -/
def slice (n i : ℕ) (g : G) : Set (Total G) := Subtype.val ⁻¹' CompactBlocks.slice n i g

theorem open_slice (n i : ℕ) (g : G) : IsOpen (slice n i g) :=
  (CompactBlocks.open_slice n i g).preimage continuous_subtypeVal

omit [Group G] [Countable G] in
theorem label_of_point {m : ℕ} {g a : G}
    (ha : a ∈ labels (CompactBlocks.point m g).val) : a = g := by
  obtain ⟨n, i, h⟩ := ha
  rw [CompactBlocks.point_val] at h
  split at h
  · unfold CompactBlocks.single at h
    split at h
    · exact (Option.some.inj h).symm
    · cases h
  · cases h

/-- Constant tails only need the identity among the allowed ratios. -/
def point (m : ℕ) (g : G) : Total G := by
  refine ⟨CompactBlocks.point m g, ?_⟩
  obtain ⟨k, hk⟩ := (CompactBlocks.point m g).property
  refine ⟨k, hk, fun a ha b hb ↦ ?_⟩
  rw [label_of_point ha, label_of_point hb, inv_mul_cancel]
  exact one_mem k

@[simp] theorem point_val (m : ℕ) (g : G) : (point m g).val = CompactBlocks.point m g := rfl

instance : Nonempty (Total G) := ⟨point 0 1⟩

/-- A single positive test restricts the alphabet of every word passing the test. -/
theorem labels_subset {x : Total G} {n i : ℕ} {g : G} (h : x ∈ slice n i g) :
    labels x.val.val ⊆ (g * ·) '' D G n := by
  obtain ⟨m, hm, hr⟩ := x.property
  have hmn : m ≤ n := by
    by_contra! e
    exact Option.some_ne_none g ((show x.val.val n i = some g from h).symm.trans (hm.before n e i))
  intro b hb
  exact ⟨g⁻¹ * b, mono hmn (hr g ⟨n, i, h⟩ b hb), mul_inv_cancel_left g b⟩

end TopologyByExample.RatioBlocks

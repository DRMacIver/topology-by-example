/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.CompleteErdos

/-!
# Regrouping the levels of a complete Erdős space point

A map of the positive levels groups together several levels of comparable size.
To avoid losing information, first remove the requirement that the levels be disjoint.
One independent finite row can then encode every finite family of finite rows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.CompleteErdosBridge

open OpenProblems.Solutions.ErdosCoding OpenProblems.Solutions.ErdosLevels

/-- Round each positive reciprocal weight upwards by at most a fixed factor. The
reciprocal with zero-based index `k` is `1/(k+1)`. -/
structure Rounding where
  /-- New index for each old level. -/
  index : ℕ → ℕ
  /-- Maximum factor of change. -/
  factor : ℕ
  /-- Rounding does not reduce a weight. -/
  le : ∀ k, index k ≤ k
  /-- Rounding increases weights by at most the specified factor. -/
  bound : ∀ k, k + 1 ≤ factor * (index k + 1)

namespace Rounding

variable (r : Rounding)

/-- The old levels represented by level `b`. -/
def block (b : ℕ) : Finset ℕ :=
  (Finset.range (r.factor * (b + 1))).filter fun k ↦ r.index k = b

@[simp] theorem mem_block {k b : ℕ} : k ∈ r.block b ↔ r.index k = b := by
  rw [block, Finset.mem_filter, Finset.mem_range]
  exact ⟨And.right, fun h ↦ ⟨h ▸ r.bound k, h⟩⟩

private def number (b : ℕ) (hb : b ∈ range r.index) : (r.index ⁻¹' {b}) × ℕ ≃ ℕ := by
  have : Nonempty (r.index ⁻¹' {b}) := by
    obtain ⟨k, rfl⟩ := hb
    exact ⟨⟨k, rfl⟩⟩
  exact nonempty_equiv_of_countable.some

private def slot (k : ℕ) : ℕ ↪ ℕ :=
  ⟨fun i ↦ r.number (r.index k) (mem_range_self k) (⟨k, rfl⟩, i),
    fun _ _ h ↦ congrArg Prod.snd ((r.number _ _).injective h)⟩

private theorem slot_eq {k b : ℕ} (h : r.index k = b) (i : ℕ) :
    r.slot k i = r.number b ⟨k, h⟩ (⟨k, h⟩, i) := by
  subst b
  rfl

private theorem index_eq_of_slot_eq {k l i j : ℕ} (h : r.index k = r.index l)
    (he : r.slot k i = r.slot l j) : k = l := by
  rw [r.slot_eq h, r.slot_eq (rfl : r.index l = r.index l)] at he
  exact congrArg (fun p ↦ p.1.val) ((r.number _ _).injective he)

/-- Combine independent finite rows, using separate columns for each old row. -/
def groupRows (s : Levels) : Levels :=
  fun b ↦ (r.block b).biUnion fun k ↦ (s k).map (r.slot k)

/-- Recover the separate contributions to each combined row. -/
def splitRows (t : Levels) : Levels :=
  fun k ↦ (t (r.index k)).preimage (r.slot k) (r.slot k).injective.injOn

@[simp] theorem split_group (s : Levels) : r.splitRows (r.groupRows s) = s := by
  funext k
  ext i
  rw [splitRows, Finset.mem_preimage, groupRows, Finset.mem_biUnion]
  constructor
  · rintro ⟨l, hl, h⟩
    obtain ⟨j, hj, he⟩ := Finset.mem_map.mp h
    obtain rfl := r.index_eq_of_slot_eq ((r.mem_block).mp hl) he
    rwa [← (r.slot _).injective he]
  · exact fun hi ↦ ⟨k, r.mem_block.mpr rfl, Finset.mem_map.mpr ⟨i, hi, rfl⟩⟩

/-- Splitting and recombining recovers any family supported on the new levels. -/
theorem group_split (t : Levels) (ht : ∀ b, t b ≠ ∅ → b ∈ range r.index) :
    r.groupRows (r.splitRows t) = t := by
  funext b
  ext i
  rw [groupRows, Finset.mem_biUnion]
  constructor
  · rintro ⟨k, hk, h⟩
    obtain ⟨j, hj, rfl⟩ := Finset.mem_map.mp h
    rw [← r.mem_block.mp hk]
    rwa [splitRows, Finset.mem_preimage] at hj
  · intro hi
    obtain ⟨⟨⟨k, hk⟩, j⟩, he⟩ :=
      (r.number b (ht b (Finset.ne_empty_iff_nonempty.mpr ⟨i, hi⟩))).surjective i
    change r.index k = b at hk
    have e := (r.slot_eq hk j).trans he
    refine ⟨k, r.mem_block.mpr hk, Finset.mem_map.mpr ⟨j, ?_, e⟩⟩
    rwa [splitRows, Finset.mem_preimage, e, hk]

/-- Regrouping leaves all other levels empty. -/
theorem group_supported (s : Levels) (b : ℕ) (h : r.groupRows s b ≠ ∅) : b ∈ range r.index := by
  obtain ⟨i, hi⟩ := Finset.ne_empty_iff_nonempty.mp h
  obtain ⟨k, hk, _⟩ := Finset.mem_biUnion.mp hi
  exact ⟨k, r.mem_block.mp hk⟩

/-- The size of a combined row is the sum of the old row sizes. -/
theorem card_groupRows (s : Levels) (b : ℕ) :
    (r.groupRows s b).card = ∑ k ∈ r.block b, (s k).card := by
  rw [groupRows, Finset.card_biUnion]
  · simp only [Finset.card_map]
  intro k hk l hl hkl
  apply Finset.disjoint_left.mpr
  intro i hi hj
  obtain ⟨u, _, rfl⟩ := Finset.mem_map.mp hi
  obtain ⟨v, _, hv⟩ := Finset.mem_map.mp hj
  exact hkl (r.index_eq_of_slot_eq
    ((r.mem_block.mp hk).trans (r.mem_block.mp hl).symm) hv.symm)

/-- Grouping preserves stabilization at each level since all blocks are finite. -/
theorem eventually_group {ι : Type*} {f : Filter ι} {s : ι → Levels} {t : Levels}
    (h : ∀ k, ∀ᶠ i in f, s i k = t k) (b : ℕ) :
    ∀ᶠ i in f, r.groupRows (s i) b = r.groupRows t b := by
  filter_upwards [(r.block b).eventually_all.mpr fun k _ ↦ h k] with i hi
  exact Finset.biUnion_congr rfl fun k hk ↦ by rw [hi k hk]

/-- Splitting also preserves stabilization, one row at a time. -/
theorem eventually_split {ι : Type*} {f : Filter ι} {s : ι → Levels} {t : Levels}
    (h : ∀ k, ∀ᶠ i in f, s i k = t k) (k : ℕ) :
    ∀ᶠ i in f, r.splitRows (s i) k = r.splitRows t k := by
  filter_upwards [h (r.index k)] with i hi
  simp only [splitRows, hi]

end Rounding

end TopologyByExample.CompleteErdosBridge

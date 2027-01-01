/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCollapse.Sequence
import all TopologyByExample.Theorems.AlphaMoving.Approach
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Convergence after a partial collapse

Start with the convergence for collapsing the entire sequence.
For each term omitted, impose the additional requirement of finite
intersection with the corresponding piece.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.SequenceBlocks

open Along RowSpectrum

variable {X : Type*} [TopologicalSpace X] {x : X} {z : ℕ → X} {V : ℕ → Set X}
  {L : Set ℕ} {i : ℕ}

theorem injective (h : SequenceBlocks x z V) : Injective z := by
  intro i j he
  exact by_contra fun hn ↦ disjoint_left.mp (h.disjoint hn) (h.mem i)
    (show z i ∈ V j by rw [he]; exact h.mem j)

theorem compact (h : SequenceBlocks x z V) (i : ℕ) : IsCompact (V i) := by
  have hc := (h.converges i).isCompact_insert
  rwa [insert_eq_of_mem (h.mem i)] at hc

theorem misses (h : SequenceBlocks x z V) (hi : i ∉ L) : Along.fibre x z L ⊆ (V i)ᶜ := by
  rintro _ (rfl | ⟨j, hj, rfl⟩)
  · exact h.omit_limit i
  exact fun hm ↦ disjoint_left.mp (h.disjoint (show i ≠ j from fun e ↦ hi (e.symm ▸ hj)))
    hm (h.mem j)

variable [T2Space X]

/-- The exact additional tests. -/
theorem converges_iff (h : SequenceBlocks x z V) (A : Set X) :
    @Converges X (induced x z L) x A ↔
      @Converges X (induced x z univ) x A ∧ ∀ i ∉ L, (V i ∩ A).Finite := by
  rw [Along.converges h.tends, Along.converges h.tends]
  refine ⟨fun ha ↦ ⟨fun W hw hs ↦ ha W hw
    ((insert_subset_insert (image_mono (subset_univ L))).trans hs), fun i hi ↦ ?_⟩, ?_⟩
  · exact (ha _ (h.compact i).isClosed.isOpen_compl (h.misses hi)).subset
      fun a hx ↦ ⟨hx.2, fun he ↦ he hx.1⟩
  rintro ⟨ha, hf⟩ W hw hs
  let F := {i | z i ∉ W}
  have he : F.Finite := by
    have hp := h.tends.eventually (hw.mem_nhds (hs (.inl rfl)))
    rw [← Nat.cofinite_eq_atTop] at hp
    exact mem_cofinite.mp hp
  have hm : Along.fibre x z univ ⊆ W ∪ block V F := by
    rintro _ (rfl | ⟨i, -, rfl⟩)
    · exact .inl (hs (.inl rfl))
    exact or_iff_not_imp_left.mpr fun hn ↦ row_subset (show i ∈ F from hn) (h.mem _)
  have ho : IsOpen (block V F) := isOpen_biUnion fun i _ ↦ h.opened i
  apply ((ha _ (hw.union ho) hm).union
    (he.biUnion fun i hi ↦ hf i fun h ↦ hi (hs (.inr ⟨i, h, rfl⟩)))).subset
  rintro a ⟨ha, hn⟩
  refine or_iff_not_imp_right.mpr fun he ↦ ⟨ha, not_or.mpr ⟨hn, fun h ↦ ?_⟩⟩
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp h
  exact he (mem_iUnion₂.mpr ⟨i, hi, hm, ha⟩)

/-- On the union of the chosen pieces nothing changes. -/
theorem on_block (h : SequenceBlocks x z V) {A : Set X} (ha : A ⊆ block V L) :
    @Converges X (induced x z L) x A ↔ @Converges X (induced x z univ) x A := by
  refine (h.converges_iff _).trans ⟨And.left, fun ht ↦ ⟨ht, fun i hi ↦ ?_⟩⟩
  refine finite_empty.subset fun a hx ↦ ?_
  obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp (ha hx.2)
  exact (disjoint_left.mp (h.disjoint (show i ≠ j from fun e ↦ hi (e.symm ▸ hj))) hx.1 he).elim

/-- If the original point has the first property, the row-finite
hypothesis automatically holds in the topology of the full collapse. -/
theorem base (h : SequenceBlocks x z V) (ho : Selects .one x) :
    @BaseOne X (induced x z univ) x V := by
  intro t ht hf
  have hw : Rows x t := fun i ↦ ⟨(ht i).1, (ht i).2.1, (empty_converges h.tends _).mp
    ((h.converges_iff _).mpr ⟨(ht i).2.2, fun j _ ↦ hf i j⟩)⟩
  obtain ⟨A, -, -, -, ha, he⟩ := ho t hw (by simp)
  exact ⟨A, ((h.converges_iff A).mp ((empty_converges h.tends _).mpr ha)).1, he⟩

end TopologyByExample.Alpha.SequenceBlocks

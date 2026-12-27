/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Basic
public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.CohenSymmetry.Bounds
public import TopologyByExample.Forcing.Definability.Choice

/-!
# The size of one step in the Borel hierarchy

Assuming CH, the family obtained from at most ℵ₁ sets by taking
complements and countable unions has size at most ℵ₁. The same
bound holds for a union over the earlier levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T G D A Y I U r : ZFSet.{u}}

/-- The generators, complements and countable unions available in one step. -/
def Next (V : Set ZFSet.{u}) (T G D A : ZFSet.{u}) : Prop :=
  A ∈ G ∨ (∃ Y ∈ D, A = neg T Y) ∨
    ∃ C ∈ V, C ⊆ D ∧ IsCountableIn V C ∧ A = ZFSet.sUnion C

/-- The step relation is definable. -/
theorem def_next (ht : T ∈ V) (hg : G ∈ V) : Definable2 V (Next V T G) := by
  unfold Next
  zfdef [def_neg, neg_mem, def_unions, unions_mem, definable1_isCountableIn]

omit [TransitiveModel V] in
/-- Adding more sets to a level permits more sets at the next level. -/
theorem Next.mono (h : Next V T G D A) (hs : D ⊆ Y) : Next V T G Y A := by
  rcases h with h | ⟨B, hb, he⟩ | ⟨C, hc, hcs, hh⟩
  · exact .inl h
  · exact .inr (.inl ⟨_, hs hb, he⟩)
  · exact .inr (.inr ⟨_, hc, fun _ h ↦ hs (hcs h), hh⟩)

/-- The union of a small sequence of small families is small. -/
theorem small_levels (hi : I ∈ V) (his : SmallIn V I) (hr : r ∈ V)
    (hf : ZFSet.IsFunc I U r) (hs : ∀ i ∈ I, SmallIn V (apply r i)) :
    SmallIn V (ZFSet.sUnion (ran r)) := by
  refine hasInjectionIn_sUnion_of_aleph1 (ran_mem hr)
    (smallIn_ran his hi hr hf) fun Y hy ↦ ?_
  obtain ⟨i, h, rfl⟩ := (CohenSymmetry.range_iff hf).mp hy
  exact hs _ h

/-- One application of the closure rule preserves the size bound under CH. -/
theorem small_next (hCH : CHIn V) (ht : T ∈ V) (hg : G ∈ V) (hgs : SmallIn V G)
    (hd : D ∈ V) (hds : SmallIn V D) (hy : Y ∈ V)
    (hh : ∀ A ∈ Y, Next V T G D A) : SmallIn V Y := by
  have hn : Definable2 V fun A B ↦ B = neg T A := by zfdef [def_neg, neg_mem]
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable hd (powersetIn_mem ht) hn
    fun A ha ↦ ⟨_, (mem_powersetIn ht).mpr ⟨neg_mem _ ht _ (trans hd ha), ZFSet.sep_subset⟩, rfl⟩
  have hc := cntSubsetsIn_mem hd
  have hu : Definable2 V fun C B ↦ B = ZFSet.sUnion C := by zfdef [def_unions, unions_mem]
  obtain ⟨g, hgv, hgf, he'⟩ := exists_selector_of_definable hc
      (powersetIn_mem (sUnion_mem hd)) hu fun C hC ↦ by
    obtain ⟨hC, hs, -⟩ := (mem_cntSubsetsIn hd).mp hC
    refine ⟨_, (mem_powersetIn (sUnion_mem hd)).mpr ⟨sUnion_mem hC, fun z hz ↦ ?_⟩, rfl⟩
    obtain ⟨A, ha, hz⟩ := ZFSet.mem_sUnion.mp hz
    exact ZFSet.mem_sUnion.mpr ⟨_, hs ha, hz⟩
  have hfs := smallIn_ran hds hd hf hff
  have hcs := CohenSymmetry.smallIn_countable_subsets hds hd hCH
  have hus := smallIn_ran hcs hc hgv hgf
  have hjoin := hasInjectionIn_union_aleph1 hg (union_mem (ran_mem hf) (ran_mem hgv)) hgs
    (hasInjectionIn_union_aleph1 (ran_mem hf) (ran_mem hgv) hfs hus)
  refine hasInjectionIn_trans hy (union_mem hg (union_mem (ran_mem hf) (ran_mem hgv)))
    aleph1In_mem (hasInjectionIn_of_subset hy ?_) hjoin
  intro A ha
  rw [ZFSet.mem_union, ZFSet.mem_union]
  rcases hh _ ha with h | ⟨B, hb, rfl⟩ | ⟨C, hC, hs, ht, rfl⟩
  · exact .inl h
  · exact .inr (.inl ((CohenSymmetry.range_iff hff).mpr ⟨_, hb, he _ hb⟩))
  · have h := (mem_cntSubsetsIn hd).mpr ⟨hC, hs, ht⟩
    exact .inr (.inr ((CohenSymmetry.range_iff hgf).mpr ⟨_, h, he' _ h⟩))

end TopologyByExample.Forcing.CaptureFrame

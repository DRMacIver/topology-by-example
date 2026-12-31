/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Representation
public import TopologyByExample.Forcing.LabelCovers.Build.Scheme

/-!
# The distinguished labels

Represent each distinguished code by the set of ultrafilters accepting it.
The finite exclusions and all scheduled avoidances now hold literally.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {r H f d : ZFSet.{u}}

/-- The sequence of labels is eventually disjoint from the label at position `d`. -/
def Misses (V : Set ZFSet.{u}) [TransitiveModel V] (H f d : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, i ∉ k →
    ∀ U ∈ label V (apply f i), U ∉ apply H d

/-- Every rapid sequence misses each sufficiently late distinguished label. -/
structure Marks (V : Set ZFSet.{u}) [TransitiveModel V] (H : ZFSet.{u}) : Prop where
  /-- The list belongs to the model. -/
  mem : H ∈ V
  /-- A bound uniform over the late distinguished labels. -/
  late : ∀ f ∈ jobs V, ∃ b ∈ aleph1In V, ∀ d ∈ aleph1In V, d ∉ b → Misses V H f d

theorem Scheme.algebra (h : Scheme V r) (hf : ZFSet.IsFunc (aleph1In V) (labels V) H)
    (he : ∀ i ∈ aleph1In V, apply H i = label V (apply r i)) :
    Algebra V (points V) (labels V) H := by
  refine ⟨?_, ?_, ?_, ?_, ?_, hf, ?_⟩
  · rw [← label_top]
    exact code_top.label_in
  · intro b hb
    obtain ⟨T, _, rfl⟩ := mem_labels.mp hb
    exact ZFSet.sep_subset
  · rw [← (code_bot (V := V)).empty.mpr null_empty]
    exact code_bot.label_in
  · intro b hb c hc
    obtain ⟨S, hs, rfl⟩ := mem_labels.mp hb
    obtain ⟨T, ht, rfl⟩ := mem_labels.mp hc
    rw [← label_union (mem_codes.mp hs) (mem_codes.mp ht)]
    exact ((mem_codes.mp hs).union (mem_codes.mp ht)).label_in
  · intro b hb c hc
    obtain ⟨S, hs, rfl⟩ := mem_labels.mp hb
    obtain ⟨T, ht, rfl⟩ := mem_labels.mp hc
    rw [← label_diff (mem_codes.mp hs) (mem_codes.mp ht)]
    exact ((mem_codes.mp hs).diff (mem_codes.mp ht)).label_in
  intro i hi F hF hs hu
  have hfi := ((mem_finSubsetsIn aleph1In_mem).mp hF).2.2
  have hsub := subset_of_mem_finSubsetsIn aleph1In_mem hF
  have hc (j) (hj : j ∈ F) := h.code (hsub hj)
  obtain ⟨U, hU, ht⟩ := ((h.code hi).diff (code_join hfi hc)).has_point (h.free i hi F hF hs)
  have hm := mem_label.mpr ⟨hU, ht⟩
  rw [label_diff (h.code hi) (code_join hfi hc), ← he i hi] at hm
  obtain ⟨hi', hn⟩ := ZFSet.mem_sdiff.mp hm
  obtain ⟨j, hj, hv⟩ := hu U hi'
  rw [he j (hsub hj)] at hv
  exact hn ((mem_label_join hfi hc).mpr ⟨j, hj, hv⟩)

theorem exists_marks (h : CHIn V) : ∃ H, Marks V H ∧ Algebra V (points V) (labels V) H := by
  obtain ⟨r, hr⟩ := exists_scheme h
  have hp : points V ∈ V := points_mem
  have hm := hr.mem
  obtain ⟨H, hH, hf, he⟩ := exists_selector_of_definable (M := V) aleph1In_mem labels_mem
    (P := fun i b ↦ b = label V (apply r i)) (by unfold label; zfdef)
    fun i hi ↦ ⟨_, (hr.code hi).label_in, rfl⟩
  refine ⟨H, ⟨hH, fun f h' ↦ ?_⟩, hr.algebra hf he⟩
  obtain ⟨b, hb, hh⟩ := hr.late f h'
  refine ⟨b, hb, fun d hd hn ↦ ?_⟩
  obtain ⟨k, hk, hu⟩ := hh d hd hn
  refine ⟨k, hk, fun i hi hle U hU ht ↦ ?_⟩
  have ha := (mem_jobs.mp h').code hi
  have hx := (ha.inter (hr.code hd)).empty.mpr (hu i hi hle)
  rw [label_inter ha (hr.code hd), ← he d hd] at hx
  exact ZFSet.notMem_empty U (hx ▸ ZFSet.mem_inter.mpr ⟨hU, ht⟩)

end TopologyByExample.Forcing.LabelCovers.Build

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Label

/-!
# The family of labels

Use all the represented codes for the family of labels. For finite unions
of codes, membership in the corresponding label is witnessed by a single
member of the family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T F f b U : ZFSet.{u}}

/-- The family of all represented codes. -/
def labels (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.sep (fun b ↦ ∃ T ∈ codes V, b = label V T) (powersetIn V (points V))

theorem labels_mem : labels V ∈ V := by
  have hc : codes V ∈ V := codes_mem
  have hp : points V ∈ V := points_mem
  exact sep_mem_of_definable (by unfold label; zfdef) (powersetIn_mem hp)

theorem mem_labels : b ∈ labels V ↔ ∃ T ∈ codes V, b = label V T := by
  rw [labels, ZFSet.mem_sep]
  refine ⟨And.right, fun h ↦ ⟨?_, h⟩⟩
  obtain ⟨T, ht, rfl⟩ := h
  exact (mem_powersetIn points_mem).mpr ⟨(mem_codes.mp ht).label_mem, ZFSet.sep_subset⟩

theorem Code.label_in (h : Code V T) : label V T ∈ labels V :=
  mem_labels.mpr ⟨T, mem_codes.mpr h, rfl⟩

theorem mem_label_join (hf : IsFiniteIn V F) (h : ∀ i ∈ F, Code V (apply f i)) :
    U ∈ label V (join f F) ↔ ∃ i ∈ F, U ∈ label V (apply f i) := by
  constructor
  · intro hu
    let P (T : ZFSet.{u}) := Code V T ∧ (U ∈ label V T → ∃ i ∈ F, U ∈ label V (apply f i))
    have h₀ : P ∅ := by
      refine ⟨code_bot, fun hm ↦ ?_⟩
      rw [code_bot.empty.mpr null_empty] at hm
      exact (ZFSet.notMem_empty _ hm).elim
    have hp (A B : ZFSet.{u}) (ha : P A) (hb : P B) : P (A ∪ B) := by
      refine ⟨ha.1.union hb.1, fun hm ↦ ?_⟩
      rw [label_union ha.1 hb.1] at hm
      exact (ZFSet.mem_union.mp hm).elim ha.2 hb.2
    obtain ⟨S, hs, he⟩ := finite_union (g := apply f) h₀ hp hf.finite
      fun i hi ↦ ⟨h i hi, fun h ↦ ⟨i, hi, h⟩⟩
    have he' : S = join f F := ZFSet.ext fun s ↦ (he s).trans (mem_join h).symm
    exact hs.2 (he'.symm ▸ hu)
  rintro ⟨i, hi, hu⟩
  obtain ⟨hu, ha⟩ := mem_label.mp hu
  exact mem_label.mpr ⟨hu, (code_join hf h).upward hu ha fun _ hx ↦
    (mem_join h).mpr ⟨i, hi, hx⟩⟩

theorem label_gap {A B : ZFSet.{u}} (ha : Code V A) (hb : Code V B) :
    label V (gap A B) = gap (label V A) (label V B) := by
  rw [gap, label_union (ha.diff hb) (hb.diff ha), label_diff ha hb, label_diff hb ha, gap]

end TopologyByExample.Forcing.LabelCovers.Build

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Basic
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Earlier and later occurrences of countably many records

Index a family of lists of records by the members of an unbounded subset of
the first uncountable ordinal. At some index every record present has both
an earlier and a later occurrence. Bound a first occurrence of each record
and all the occurrences of every bounded record.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J C : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

private theorem after_bound (hs : J ⊆ aleph1In V) (z : ZFSet.{u}) :
    ∃ a ∈ aleph1In V, ∀ i ∈ J, a ∈ i → R z i →
      (∃ j ∈ J, j ∈ i ∧ R z j) ∧ ∃ j ∈ J, i ∈ j ∧ R z j := by
  by_cases hu : ∀ a ∈ aleph1In V, ∃ i ∈ J, a ∈ i ∧ R z i
  · obtain ⟨a, ha, _, h⟩ := hu _ zero_mem_aleph1
    exact ⟨a, hs ha, fun i hi he _ ↦ ⟨⟨a, ha, he, h⟩, hu i (hs hi)⟩⟩
  push Not at hu
  obtain ⟨a, ha, hu⟩ := hu
  exact ⟨a, ha, fun i hi he h ↦ (hu i hi he h).elim⟩

theorem repeat_records (hJ : J ∈ V) (hs : J ⊆ aleph1In V) (hu : IsCofinalAleph1In V J)
    (hc : C ∈ V) (hcnt : IsCountableIn V C) (hd : Definable2 V R) :
    ∃ i ∈ J, ∀ z ∈ C, R z i →
      (∃ j ∈ J ∩ i, R z j) ∧ ∃ j ∈ J \ insert i i, R z j := by
  obtain ⟨b, hb, hh⟩ := exists_countable_bound hc hcnt
    (R := fun z a ↦ ∀ i ∈ J, a ∈ i → R z i →
      (∃ j ∈ J, j ∈ i ∧ R z j) ∧ ∃ j ∈ J, i ∈ j ∧ R z j)
    (by zfdef [hd]) fun z _ ↦ after_bound hs z
  obtain ⟨i, hi, hbi⟩ := hu b hb
  refine ⟨i, hi, fun z hz hr ↦ ?_⟩
  obtain ⟨a, ha, hh⟩ := hh z hz
  obtain ⟨⟨j, hj, hji, hj'⟩, l, hl, hil, hl'⟩ := hh i hi
    ((isOrdinal_aleph1In.mem (hs hi)).subset_of_mem hbi ha) hr
  refine ⟨⟨j, ZFSet.mem_inter.mpr ⟨hj, hji⟩, hj'⟩, l, ZFSet.mem_sdiff.mpr ⟨hl, ?_⟩, hl'⟩
  intro hx
  have hlt := ZFSet.rank_lt_of_mem hil
  rcases ZFSet.mem_insert_iff.mp hx with rfl | hm
  · exact (lt_irrefl _) hlt
  exact hlt.not_ge (ZFSet.rank_lt_of_mem hm).le

end TopologyByExample.Forcing.LabelCovers.Build

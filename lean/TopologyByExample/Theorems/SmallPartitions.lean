/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallPathThreshold
public import TopologyByExample.Theorems.ForcingBaseTwin092

/-!
# Closed partitions smaller than the compact partition number

In a compact Polish space a partition into fewer closed pieces than the
compact partition number has only countably many nonempty pieces. Thus
Sierpiński's conclusion holds throughout this range.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

open CardinalCharacteristics

/-- The partition of the interval bounds the dominating number. -/
theorem IntervalAlephOnePartition.dominatingNumber_eq_aleph_one
    (h : IntervalAlephOnePartition) : dominatingNumber = aleph 1 :=
  le_antisymm (dominatingNumber_le_compactPartitionNumber.trans
    (compactPartitionNumber_eq_aleph_one_iff.mpr h).le)
    (aleph_one_le_boundingNumber.trans boundingNumber_le_dominatingNumber)

namespace SmallPartitions

universe u

variable {Y : Type*} [TopologicalSpace Y] [PolishSpace Y] [CompactSpace Y] {ι : Type u}

/-- A compact connected set meets only one piece of a partition into
closed sets indexed by fewer than the compact partition number. -/
theorem subsingleton_of_lt (hι : #ι < lift.{u} compactPartitionNumber)
    {F : ι → Set Y} (hf : ∀ i, IsClosed (F i)) (hd : Pairwise fun i j ↦ Disjoint (F i) (F j))
    (hcov : ∀ y, ∃ i, y ∈ F i) {C : Set Y} (hp : IsPreconnected C) (hc : IsCompact C) :
    {i | (C ∩ F i).Nonempty}.Subsingleton := by
  choose p h using hcov
  have he (i : ι) : p ⁻¹' {i} = F i := by
    ext y
    refine ⟨fun hy ↦ (show p y = i from hy) ▸ h y, fun hy ↦ ?_⟩
    exact of_not_not fun hn ↦ disjoint_left.mp (hd hn) (h y) hy
  have hr : (range p).Countable := by
    by_contra hn
    have hm (i : ι) : IsCompact (p ⁻¹' {i}) := by rw [he]; exact (hf i).isCompact
    exact hι.not_ge ((CompactPartitions.lower_bound hm hn).trans (mk_set_le _))
  have := hr.to_subtype
  let G (i : range p) := F i.val
  have hG : Pairwise fun i j ↦ Disjoint (G i) (G j) :=
    fun _ _ hn ↦ hd (fun h ↦ hn (Subtype.ext h))
  have hu : C ⊆ ⋃ i, G i := fun y _ ↦ mem_iUnion.mpr ⟨⟨p y, mem_range_self _⟩, h y⟩
  have hs := hp.subsingleton_setOf_inter_nonempty (F := G) (fun i ↦ hf i.val) hG hc hu
  rintro i ⟨x, hx, hxi⟩ j ⟨y, hy, hyj⟩
  have hi : i ∈ range p := ⟨x, (he i).ge hxi⟩
  have hj : j ∈ range p := ⟨y, (he j).ge hyj⟩
  have hij : (⟨i, hi⟩ : range p) = ⟨j, hj⟩ := hs ⟨x, hx, hxi⟩ ⟨y, hy, hyj⟩
  exact congrArg Subtype.val hij

end SmallPartitions

end TopologyByExample

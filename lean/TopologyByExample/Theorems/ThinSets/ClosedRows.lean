/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryCovering
public import TopologyByExample.Theorems.ThinSets.Selection

/-!
# Closed rows in a hereditarily separable space

A dense subset of an uncountable set cannot be covered by finitely many
countable closed rows. Conversely, if each point lies in the interior of a
row, any thin set is discrete. The two arguments use the same countable
dense subset.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.ThinSets

open Set Filter Topology Cardinal CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X] [HereditarilySeparableSpace X]
  {x : OmegaOne → X} {F : OmegaOne → Set X}

private theorem dense (hx : Function.Injective x) (b : Set OmegaOne) :
    ∃ c ⊆ b, c.Countable ∧ x '' b ⊆ closure (x '' c) := by
  obtain ⟨D, hD, hc, hd⟩ := HereditarilySeparableSpace.exists_countable_subset_closure (x '' b)
  refine ⟨x ⁻¹' D, (preimage_mono hD).trans (preimage_image_eq b hx).subset,
    hc.preimage hx, hd.trans (closure_mono ?_)⟩
  intro y hy
  obtain ⟨i, -, rfl⟩ := hD hy
  exact ⟨i, hy, rfl⟩

/-- An uncountable set has a countable part with no finite row cover. -/
theorem uncovered (hx : Function.Injective x) (hf : ∀ i, IsClosed (F i))
    (hc : ∀ i, (x ⁻¹' F i).Countable) (b : Set OmegaOne) (hb : ¬ b.Countable) :
    ∃ c ⊆ b, c.Countable ∧ ¬ RowCovered (fun i ↦ x ⁻¹' F i) c := by
  obtain ⟨c, hcb, hcc, hd⟩ := dense hx b
  refine ⟨c, hcb, hcc, ?_⟩
  rintro ⟨t, ht, hcover⟩
  have hsub : x '' c ⊆ ⋃ i ∈ t, F i := by
    rintro _ ⟨j, hj, rfl⟩
    obtain ⟨i, hi, hi'⟩ := hcover j hj
    exact mem_biUnion hi hi'
  have h := hd.trans (closure_minimal hsub (ht.isClosed_biUnion fun i _ ↦ hf i))
  refine hb ((ht.countable.biUnion fun i _ ↦ hc i).mono fun j hj ↦ ?_)
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (h (mem_image_of_mem x hj))
  exact mem_biUnion hi hi'

/-- A locally finite subfamily of distinct points in a hereditarily separable space
is countable. Here the closed rows provide the neighbourhoods. -/
theorem countable [T1Space X] (hx : Function.Injective x)
    (ho : ∀ i, x i ∈ ⋃ j, interior (F j))
    {b : Set OmegaOne} (ht : RowThin (fun i ↦ x ⁻¹' F i) b) : b.Countable := by
  obtain ⟨c, hcb, hcc, hd⟩ := dense hx b
  refine hcc.mono fun j hj ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (ho j)
  have hfin : (x '' c ∩ interior (F i)).Finite := by
    refine ((ht i).image x).subset ?_
    rintro _ ⟨⟨k, hk, rfl⟩, hki⟩
    exact ⟨k, ⟨hcb hk, interior_subset (s := F i) hki⟩, rfl⟩
  have hmem := isOpen_interior.closure_inter ⟨hd (mem_image_of_mem x hj), hi⟩
  rw [hfin.isClosed.closure_eq] at hmem
  obtain ⟨k, hk, hkj⟩ := hmem.1
  exact hx hkj ▸ hk

/-- The thin set principle rules out a cover by countable closed rows on an
uncountable sequence in a sequential, hereditarily separable compactum. -/
theorem no_rows [CompactSpace X] [T1Space X] [SequentialSpace X]
    (hb : ℵ₁ < boundingNumber) (ht : ThinSetPrinciple) (hx : Function.Injective x)
    (hf : ∀ i, IsClosed (F i)) (hr : ∀ i, x i ∈ F i)
    (ho : ∀ i, F i ⊆ ⋃ j, interior (F j)) (hc : ∀ i, (x ⁻¹' F i).Countable) : False := by
  obtain ⟨b, hbc, hbt⟩ := ht (fun i ↦ x ⁻¹' F i)
    ⟨hr, upper hb _, fun c _ ↦ thin hb x F hf hr ho c, uncovered hx hf hc⟩
  exact hbc (countable hx (fun i ↦ ho i (hr i)) hbt)

end TopologyByExample.ThinSets

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianTipSections
public import TopologyByExample.Theorems.ArtinianSplitEnd
public import TopologyByExample.Theorems.ArtinianAttachmentCuts
import TopologyByExample.Theorems.ArtinianStabilizers

/-!
# Dimension, separation and cuts for collapsed closed fibres

When the second space has two closed points, every open cover
contains two sets already covering the product. Each section
passes through both tips, which allows the test for cut points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TipProduct

universe u

variable {F Y : Type u} [TopologicalSpace F] [TopologicalSpace Y]

/-- In the compact T₀ case all points lie below tips. -/
theorem exists_tip [CompactSpace Y] [T0Space Y] (p : TipProduct F Y) :
    ∃ t : closedPoints Y, p ⤳ tip t := by
  rcases p with a | t
  · obtain ⟨z, hz, hc⟩ := (isClosed_closure (s := {a.2.val})).exists_closed_singleton
      ⟨a.2.val, subset_closure (mem_singleton _)⟩
    exact ⟨⟨z, hc⟩, across.mpr (specializes_iff_mem_closure.mpr hz)⟩
  exact ⟨t, specializes_rfl⟩

/-- The covering dimension is at most one when there are two tips. -/
theorem dimension [CompactSpace Y] [T0Space Y] (b : Bool ≃ closedPoints Y) :
    DimAtMostOneSpace (TipProduct F Y) := by
  classical
  refine ⟨fun m U ho hc ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show tip (b false) ∈ ⋃ k, U k by rw [hc]; exact mem_univ _)
  obtain ⟨j, hj⟩ := mem_iUnion.mp (show tip (b true) ∈ ⋃ k, U k by rw [hc]; exact mem_univ _)
  let V (k : Fin m) := if k = i ∨ k = j then U k else ∅
  refine ⟨V, fun k ↦ ?_, fun k ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · unfold V
    split <;> [exact ho k; exact isOpen_empty]
  · unfold V
    split <;> [exact subset_rfl; exact empty_subset _]
  · apply mem_iUnion.mpr
    obtain ⟨t, ht⟩ := exists_tip x
    obtain ⟨d, rfl⟩ := b.surjective t
    cases d
    · exact ⟨i, by simpa [V] using ht.mem_open (ho i) hi⟩
    exact ⟨j, by simpa [V] using ht.mem_open (ho j) hj⟩
  have hs : {k | x ∈ V k} ⊆ ({i, j} : Set (Fin m)) := by
    intro k hk
    by_contra hn
    simp only [mem_insert_iff, mem_singleton_iff] at hn
    simp [V, hn] at hk
  exact (ncard_le_ncard hs).trans (by simpa using ncard_insert_le i ({j} : Set (Fin m)))

variable [Nonempty F]

/-- A common predecessor of two distinct tips prevents collectionwise Hausdorffness. -/
theorem not_collectionwise [Nontrivial (closedPoints Y)] (y : Base Y)
    (hy : ∀ t : closedPoints Y, y.val ⤳ t.val) :
    ¬CollectionwiseHausdorffSpace (TipProduct F Y) := by
  intro h
  obtain ⟨t, s, hne⟩ := exists_pair_ne (closedPoints Y)
  have ha (v : closedPoints Y) : old (Classical.arbitrary F, y) ⤳ tip v := across.mpr (hy v)
  exact hne (tip.inj (PointStabilizers.unique_closed (closed_tip t) (closed_tip s) (ha t) (ha s)))

variable [ArtinianSpace F] [ArtinianSpace Y]

/-- The union of punctured sections through a surviving tip is preconnected. -/
theorem no_cut [Nontrivial (closedPoints Y)] [PreconnectedSpace Y] (hn : ¬HasCutPoint Y) :
    ¬HasCutPoint (TipProduct F Y) := by
  rintro ⟨p, hp⟩
  obtain ⟨t, ht⟩ : ∃ t : closedPoints Y, (tip t : TipProduct F Y) ≠ p := by
    rcases p with a | t
    · exact ⟨Classical.arbitrary _, by simp⟩
    obtain ⟨s, hs⟩ := exists_ne t
    exact ⟨s, fun h ↦ hs (tip.inj h)⟩
  let D := ({p}ᶜ : Set (TipProduct F Y))
  let A (f : F) := line f '' (line f ⁻¹' D)
  have he : D = ⋃ f, A f := by
    refine Subset.antisymm (fun x hx ↦ ?_) (iUnion_subset fun _ ↦ image_preimage_subset _ _)
    obtain ⟨⟨f, y⟩, rfl⟩ := surjective x
    exact mem_iUnion.mpr ⟨f, y, hx, rfl⟩
  apply hp
  change IsPreconnected D
  rw [he]
  refine isPreconnected_iUnion ⟨tip t, mem_iInter.mpr fun f ↦ ?_⟩ (fun f ↦ ?_)
  · exact ⟨t.val, show line f t.val ∈ D from (line_tip f t).symm ▸ ht, line_tip f t⟩
  refine IsPreconnected.image ?_ _ (continuous_line f).continuousOn
  by_cases h : p ∈ range (line (Y := Y) f)
  · obtain ⟨y, rfl⟩ := h
    rw [show line f ⁻¹' D = ({y} : Set Y)ᶜ by
      ext; simp only [D, mem_preimage, mem_compl_iff, mem_singleton_iff, (line_injective f).eq_iff]]
    exact by_contra fun h ↦ hn ⟨y, h⟩
  rw [show line f ⁻¹' D = univ by
    exact eq_univ_of_forall fun y h' ↦ h ⟨y, h'⟩]
  exact isPreconnected_univ

end TopologyByExample.TipProduct

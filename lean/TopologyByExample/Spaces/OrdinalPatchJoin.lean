/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchBlocks

/-!
# Neighbourhoods at and below the apex

At a point below the apex the topology is read from a single block.
The tails of the sequence of blocks are neighbourhoods at the apex.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.Construction

open Set Filter Topology

namespace Blocks

variable {a : OmegaOne} {L : Ladder a} {K : OmegaOne → Set OmegaOne}
  {B : ℕ → Set OmegaOne} (h : Blocks L K B)

include h

theorem in_gap (j : ℕ) : join a B ∩ (Iic (L.seq j) ∩ L.gap j) = B j := by
  rw [← inter_assoc, h.through]
  refine Subset.antisymm ?_ (fun y hy ↦ ⟨mem_iUnion₂.mpr ⟨j, le_rfl, hy⟩, h.gap j hy⟩)
  intro y hy
  obtain ⟨k, hk, hy'⟩ := mem_iUnion₂.mp hy.1
  rcases hk.eq_or_lt with rfl | hkj
  · exact hy'
  exact ((hy.2 k hkj).not_ge (h.bounded k hy')).elim

theorem join_coherent (x) (hx : x < a) (hm : x ∈ join a B) :
    𝓝[join a B] x = 𝓝[K x] x := by
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hm.resolve_left hx.ne)
  have hn : Iic (L.seq j) ∩ L.gap j ∈ 𝓝[join a B] x :=
    mem_nhdsWithin_of_mem_nhds (((OmegaOne.isOpen_Iic _).inter (L.gap_open j)).mem_nhds
      ⟨h.bounded j hj, h.gap j hj⟩)
  rw [← nhdsWithin_inter_of_mem' hn, h.in_gap j]
  exact h.coherent _ x hj

theorem eventually_above {b : OmegaOne} (hb : b < a) :
    ∀ᶠ j in atTop, ∀ y ∈ B j, b < y := by
  obtain ⟨n, hn⟩ := (L.tends.eventually (Ioi_mem_nhds hb)).exists
  exact (eventually_gt_atTop n).mono fun _ hj _ hy ↦
    (mem_Ioi.mp hn).trans (h.gap _ hy n hj)

theorem eventually_join {P : OmegaOne → Prop} (ha : P a)
    (he : ∀ᶠ j in atTop, ∀ y ∈ B j, P y) : ∀ᶠ y in 𝓝[join a B] a, P y := by
  obtain ⟨n, hn⟩ := eventually_atTop.1 he
  have hgt : ∀ᶠ y in 𝓝[join a B] a, L.seq n < y :=
    mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds (L.below n))
  filter_upwards [eventually_mem_nhdsWithin, hgt] with y hy hy'
  rcases hy with rfl | hy
  · exact ha
  obtain ⟨j, hj⟩ := mem_iUnion.mp hy
  apply hn j _ y hj
  exact le_of_not_gt fun hlt ↦
    hy'.not_ge ((show y ≤ L.seq j from h.bounded _ hj).trans (L.inc.monotone hlt.le))

end Blocks

end TopologyByExample.OrdinalPatches.Construction

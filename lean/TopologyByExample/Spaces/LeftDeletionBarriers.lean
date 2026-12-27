/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionMesh
public import TopologyByExample.Spaces.LeftDeletionShells

/-!
# A countable deletion intercepting sequences

From each finite grid delete only the points lying below the
distinguished point and in the corresponding dyadic window.
The only possible extra limit point is the distinguished point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

open TopologyByExample.LeftDeletion.Dyadic

namespace Mesh

variable (M : Mesh) {a b p t : ℝ}

/-- The mesh points needed to stop upper approximants from passing
a given left gap. -/
def block (p a : ℝ) : Set ℝ :=
  {y | a < y ∧ ∃ n, y ∈ M.grid n ∧ y ∈ window p n}

theorem block_below : M.block p a ⊆ Iio p := by
  rintro y ⟨-, _, -, h⟩
  exact h.2

theorem block_finite (h : b < p) : (M.block p a ∩ Iio b).Finite := by
  obtain ⟨N, hn⟩ := eventually_atTop.mp
    (radius_tendsto.eventually (gt_mem_nhds (sub_pos.mpr h)))
  have hf : (⋃ n ∈ Iio N, (M.grid n : Set ℝ)).Finite :=
    (finite_Iio N).biUnion fun n _ ↦ (M.grid n).finite_toSet
  apply hf.subset
  rintro y ⟨⟨-, n, hy, ht⟩, he⟩
  have hu : p - radius n < b := ht.1.trans_lt he
  exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge fun hl ↦ by linarith [hn n hl], hy⟩

theorem block_closed : IsClosed (insert p (M.block p a)) := by
  rw [← isOpen_compl_iff]
  apply isOpen_iff_mem_nhds.mpr
  intro y hy
  have h : y ≠ p := fun he ↦ hy (by simp [he])
  rcases h.lt_or_gt with hl | hr
  · obtain ⟨b, hb, hp⟩ := exists_between hl
    have hm : y ∉ M.block p a ∩ Iio b := fun h' ↦ hy (mem_insert_of_mem _ h'.1)
    refine mem_of_superset (inter_mem (gt_mem_nhds hb)
      (((M.block_finite hp).isClosed.isOpen_compl).mem_nhds hm)) ?_
    rintro x ⟨hx, hx'⟩ (rfl | hx'')
    · exact hp.not_gt hx
    exact hx' ⟨hx'', hx⟩
  refine mem_of_superset (lt_mem_nhds hr) ?_
  rintro x hx (rfl | hx')
  · exact lt_irrefl _ hx
  exact hx.not_gt (M.block_below hx')

theorem block_hole (I : Rule) (p a : ℝ) : Hole I p (M.block p a) := by
  refine ⟨I.countable ?_, M.block_below, M.block_closed⟩
  have hc := countable_iUnion fun n ↦ (M.grid n).finite_toSet.countable
  apply hc.mono
  rintro _ ⟨-, n, hn, -⟩
  exact mem_iUnion.mpr ⟨n, hn⟩

/-- Every sufficiently near parameter on the left contributes one
of the deleted points. -/
theorem hits (ht : t ∈ segment) (ha : a < t) (hl : p - radius 0 < t) (hp : t < p) :
    ∃ n, M.step n t ∈ M.block p a := by
  obtain ⟨n, hn⟩ := shell_cover (show t ∈ window p 0 from ⟨hl.le, hp⟩)
  have hr : t < p - radius (n + 2) := shell_gap p n hn
  exact ⟨n, ha.trans (M.above n t), n, M.mem n t ht,
    hn.1.trans (M.above n t).le, by linarith [M.bound n t]⟩

end Mesh

end TopologyByExample.LeftDeletion

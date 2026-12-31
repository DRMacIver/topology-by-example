/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Blocks.Trace
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Density of accessible intervals in an edge trace

Choose a point of the trace away from the finitely many constant wall
values. At the first cell covering that point, some subinterval of the
edge is exposed. This gives access from that cell. In particular two
different blocks cannot share any interval of an edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.FixedPointIndex.Cells

variable {X : Type} [TopologicalSpace X] [T2Space X] (C : Cells X)
  {B D : Set C.H} (e : C.low.E) {U : Set ℝ}

theorem density (hb : B ∈ C.blocks) (ho : IsOpen U) (hn : U.Nonempty)
    (hu : U ⊆ Ioo (0 : ℝ) 1) (ht : U ⊆ C.low.edge e ⁻¹' C.body B) :
    ∃ i ∈ B, (U ∩ reach (C.low.edge e) (C.disk i).wall).Nonempty := by
  obtain ⟨u, hu'⟩ := hn
  have hinf := infinite_of_mem_nhds u (ho.mem_nhds hu')
  obtain ⟨_, ⟨x, hx, rfl⟩, hn⟩ := (hinf.image ((C.low.inj e).mono hu)).exists_notMem_finite
    C.finite_exceptional
  have hb' := C.low_base (C.low.on_edge e (Ioo_subset_Icc_self (hu hx))) (ht hx)
  obtain ⟨i, hi, hw, he⟩ := C.base_wall hb'
  have hvar : (range (C.disk i).wall).Nontrivial := by
    by_contra h
    exact hn (mem_iUnion₂.mpr ⟨i, not_nontrivial_iff.mp h, hw⟩)
  have := (C.disk i).boundary_connected
  have := (C.disk i).boundary_local
  let A := C.body (C.below B i)
  let V := U ∩ (C.low.edge e ⁻¹' A)ᶜ
  have hv : IsOpen V := ho.inter
    ((C.compact_body _).isClosed.preimage (C.low.edge e).continuous).isOpen_compl
  have hs : V ⊆ Ioo (0 : ℝ) 1 := inter_subset_left.trans hu
  have hr := C.low.runs e (C.compact_body _).isClosed (C.wall_subset hb hi hvar) hvar hv hs
    (disjoint_compl_left.mono_left inter_subset_right) ⟨x, ⟨hx, he⟩, hw⟩
  obtain ⟨y, hy, hy'⟩ := hr.reached hs
  exact ⟨i, hi, y, hy.1, hy'⟩

theorem same_of_interval (hb : B ∈ C.blocks) (hd : D ∈ C.blocks)
    (ho : IsOpen U) (hn : U.Nonempty) (hu : U ⊆ Ioo (0 : ℝ) 1)
    (hB : U ⊆ C.low.edge e ⁻¹' C.body B) (hD : U ⊆ C.low.edge e ⁻¹' C.body D) : B = D := by
  obtain ⟨i, hi, hi'⟩ := C.density e hb ho hn hu hB
  obtain ⟨j, hj, x, ⟨-, h₁⟩, h₂⟩ := C.density e hd (ho.inter (open_reach _ _)) hi'
    (inter_subset_left.trans hu) (inter_subset_left.trans hD)
  have he : C.overlap i j := ⟨e, x, h₁, h₂⟩
  have hj' : j ∈ B := C.block_closed hb hi (Relation.EqvGen.rel _ _ (Or.inr he))
  exact (C.block_eq hb hj').symm.trans (C.block_eq hd hj)

assert_standard_axioms finite_frontier
assert_standard_axioms same_of_interval

end TopologyByExample.FixedPointIndex.Cells

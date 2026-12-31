/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Stroke

/-!
# The open region of a face move

Remove the protected graph and the anchors. The interior of the
starting edge, and the face interior beyond it, are all available.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Steps
open scoped Topology

variable {S O U V B : Set Pt} {a b x y : Pt} {h r t u : ℝ} {i j k : Axis}

namespace Tiling

variable (A : Tiling S h) {C D : Set A.E} {e d : A.E} {p q : A.N}

variable {w : Pt}

theorem incident (v : A.N) : ∃ d : A.E, A.pt v ∈ A.bar d := by
  obtain ⟨i, hi | hi⟩ := v.property
  · exact ⟨⟨(i, v.val), hi⟩, A.bar_left _⟩
  let d : A.E := ⟨(i, A.s⁻¹ i v.val), hi⟩
  refine ⟨d, ?_⟩
  have he : A.head d = v := Subtype.ext (A.s.forward_back i v.val)
  exact he ▸ A.bar_right d

theorem graph_point (v : A.N) : A.pt v ∈ A.graph univ := by
  obtain ⟨d, hd⟩ := A.incident v
  exact mem_biUnion (mem_univ d) hd

theorem open_rail (hr : A.Room O p q) (he : e ∉ C) (ht : t ∈ Ioo (0 : ℝ) 1) :
    A.path e t ∈ A.free O C := by
  have hn (v : A.N) : A.path e t ≠ A.pt v := by
    intro he'
    have hl : Lattice h (A.path e t) := he'.symm ▸ A.lattice v
    exact rail_off (A.lattice _) _ A.pos ht (hl _)
  have hb : A.path e t ∈ A.bar e :=
    (A.bar_eq e).symm ▸ mem_image_of_mem _ (show t ∈ Icc (0 : ℝ) 1 from ⟨ht.1.le, ht.2.le⟩)
  refine ⟨hr.covers _ (A.bar_subset e hb) (hn p) (hn q), fun h ↦ ?_⟩
  obtain ⟨d, hd, hx⟩ := mem_iUnion₂.mp h
  exact he ((A.bar_unique ht hx).symm ▸ hd)

theorem open_tile (hr : A.Room O p q) (hx : x ∈ S) (hn : ∀ d : A.E, x ∉ A.bar d) :
    x ∈ A.free O C := by
  have hv (v : A.N) : x ≠ A.pt v := by
    obtain ⟨d, hd⟩ := A.incident v
    exact fun he ↦ hn _ (he ▸ hd)
  refine ⟨hr.covers _ hx (hv _) (hv _), fun h ↦ ?_⟩
  obtain ⟨d, -, hd⟩ := mem_iUnion₂.mp h
  exact hn _ hd

/-- Open support contained in the unit-mesh ball of the initial vertex. -/
def strip (O : Set Pt) (C : Set A.E) (e : A.E) :=
  A.free O C ∩ ball (A.pt (A.foot e)) h

theorem stroke_free (hs : A.Stroke e C w) (hr : A.Room O p q) (he : e ∉ C)
    (ht : t ∈ Ioo (0 : ℝ) 1) (hu : u ∈ Ico (0 : ℝ) 1) :
    A.path e t + u • w ∈ A.strip O C e ∩ S := by
  rcases hu.1.eq_or_lt with hu' | hu'
  · rw [← hu', zero_smul, add_zero]
    have hb : A.path e t ∈ A.bar e :=
      (A.bar_eq e).symm ▸ mem_image_of_mem _ (show t ∈ Icc (0 : ℝ) 1 from ⟨ht.1.le, ht.2.le⟩)
    exact ⟨⟨A.open_rail hr he ht, mem_ball.mpr (by
      rw [dist_comm]; exact rail_lt _ _ A.pos ⟨ht.1.le, ht.2⟩)⟩, A.bar_subset _ hb⟩
  obtain ⟨hd, hm, hx⟩ := hs.away _ ht _ ⟨hu', hu.2⟩
  exact ⟨⟨A.open_tile hr hm hx, mem_ball.mpr ((dist_comm ..).trans_lt hd)⟩, hm⟩

end Tiling

end TopologyByExample.FixedPointIndex.Cubical

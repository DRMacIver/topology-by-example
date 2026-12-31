/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.StrokeFree
public import TopologyByExample.Theorems.FixedPointCubical.AlongEdge
public import TopologyByExample.Theorems.FixedPointCubical.AcrossFace

/-!
# Clear the last remaining side of a marked square

Inside the open mesh ball at the first endpoint use the straightening
chart of the vertex model. Carry the edge toward the protected sides.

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

theorem stroke_ends (hs : A.Stroke e C w) (ht : t ∈ Icc (0 : ℝ) 1)
    (hn : t ∉ Ioo (0 : ℝ) 1) (hu : u ∈ Icc (0 : ℝ) 1) :
    A.path e t + u • w ∈ A.graph C := by
  rcases ht.1.eq_or_lt with h | h
  · rw [← h]
    exact (hs.ends _ hu).1
  rcases ht.2.eq_or_lt with h' | h'
  · rw [h']
    exact (hs.ends _ hu).2
  exact (hn ⟨h, h'⟩).elim

theorem stroke_target (hs : A.Stroke e C w) (hc : A.Clear B C)
    (ht : t ∈ Icc (0 : ℝ) 1) (hu : u ∈ Icc (0 : ℝ) 1)
    (hn : A.path e t + u • w ∉ Bᶜ) : t ∈ Ioo (0 : ℝ) 1 ∧ u < 1 := by
  have he : A.path e t + u • w ∉ A.graph C := by
    intro h
    obtain ⟨d, hd, hx⟩ := mem_iUnion₂.mp h
    exact hn (hc _ hd hx)
  refine ⟨by_contra fun h ↦ he (A.stroke_ends hs ht h hu), ?_⟩
  exact hu.2.lt_of_ne fun h ↦ he (h ▸ hs.far _ ht)

theorem clear_face (ho : A.Room O p q) (hb : IsCompact B) (hc : A.Possible O B C)
    (he : e ∉ C) {f : A.F} (hf : A.s.onEdge e.val f.val) (hd : A.Others e f C) :
    A.Possible O B (insert e C) := by
  obtain ⟨g, hg, hh⟩ := hc
  obtain ⟨w, hw⟩ := A.stroke hd hf
  have hm := A.mem (A.foot e)
  obtain ⟨m, b, hi, ht⟩ := A.sphere.without id_sheet _ hm
  let c := A.pt (A.foot e)
  let M : Apex := ⟨m, b, hi, ht ▸ (A.carried.wall.model _).here.mp hm⟩
  have hu : IsOpen (A.strip O C e) := (A.open_free ho.open_region C).inter isOpen_ball
  have hv := (hb.image g.continuous).isClosed.isOpen_compl
  have hr (x) (hx : x ∈ A.strip O C e) : x ∈ S ↔ M.mask.wall (dir c x) := by
    have hd' : dist (A.foot e).val.val x < h := (dist_comm ..).trans_lt (mem_ball.mp hx.2)
    exact (A.carried.eval hd').symm.trans (iff_of_eq (congrFun ht _))
  have hz (t) (ht : t ∈ Icc (0 : ℝ) 1) (hn : t ∉ Ioo (0 : ℝ) 1) : A.path e t ∉ A.strip O C e := by
    intro hx
    exact hx.1.2 (by simpa using A.stroke_ends hw ht hn (show (0 : ℝ) ∈ Icc 0 1 from
      ⟨le_rfl, zero_le_one⟩))
  obtain ⟨u, hf, hv'⟩ := Slide.across M hu hv hr (rail_continuous _ _ _) w
    (fun _ hx _ hy ↦ A.stroke_free hw ho he hx hy) hz
    (fun _ hx _ hy ↦ A.stroke_target hw hh hx hy)
  exact A.cleared hg hh (hf.mono inter_subset_left) (by rw [A.bar_eq]; exact hv')

end Tiling

end TopologyByExample.FixedPointIndex.Cubical

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinCone.Disk
import TopologyByExample.Theorems.SparseTwin017

/-!
# Connected sectors in the split disk

At a split point the radius and the direction together give a closed map with
connected nonempty fibres. The sector including its central arc is the preimage
of a rectangle in these coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.TwinCone

open FilippovDiskConstructions

private def position (z : Disk) : ℂ := (proj z).val

private theorem continuous_position : Continuous position :=
  continuous_subtypeVal.comp continuous_proj

private theorem lift_position {q : ℂ} (hq : q ∈ Metric.closedBall (0 : ℂ) 1) :
    q ∈ range position := by
  by_cases h : q ∈ centres
  · exact ⟨liftOn centres_sub ⟨q, h⟩ oneS1, rfl⟩
  · exact ⟨liftOff ⟨q, hq⟩ h, rfl⟩

private theorem position_fibres : HasConnectedFibers position := by
  intro q
  by_cases h : q ∈ centres
  · let p : centres := ⟨q, h⟩
    have he : position ⁻¹' {q} = range (liftOn centres_sub p) := by
      ext z
      constructor
      · intro hz
        exact ⟨z.val.2 p, (eq_liftOn centres_sub (z := z) (p := p) hz).symm⟩
      · rintro ⟨u, rfl⟩
        exact rfl
    rw [he]
    have := pathConnectedSpace_S1
    exact isPreconnected_range (continuous_liftOn centres_sub p)
  · apply Set.Subsingleton.isPreconnected
    intro x hx y hy
    change position x = q at hx
    change position y = q at hy
    exact eq_of_proj_eq_of_notMem (Subtype.ext (hx.trans hy.symm)) (fun hx' ↦ h (hx ▸ hx'))

private def polar (p : centres) (z : Disk) : ℝ × S1 :=
  (dist (position z) p.val, z.val.2 p)

private theorem continuous_polar (p : centres) : Continuous (polar p) :=
  (continuous_position.dist continuous_const).prodMk
    ((continuous_apply p).comp (continuous_snd.comp continuous_subtypeVal))

private theorem ray_dist (p : centres) (u : S1) {t : ℝ} (ht : 0 < t) :
    dist ((t : ℂ) * u.val + p.val) p.val = t := by
  rw [dist_eq_norm, add_sub_cancel_right, norm_mul, Complex.norm_real,
    Real.norm_of_nonneg ht.le, norm_eq_of_mem_sphere u, mul_one]

private theorem polar_eq (p : centres) (z : Disk) (u : S1) {t : ℝ} (ht : 0 < t) :
    polar p z = (t, u) ↔ position z = (t : ℂ) * u.val + p.val := by
  constructor
  · intro h
    have hd : dist (position z) p.val = t := congrArg Prod.fst h
    have hu : z.val.2 p = u := congrArg Prod.snd h
    rw [← hd, ← hu, dist_eq_norm]
    exact (sub_add_cancel (position z) p.val).symm.trans
      (congrArg (· + p.val) (z.property p).symm)
  · intro h
    have hd : dist (position z) p.val = t := h.symm ▸ ray_dist p u ht
    have hn : position z ≠ p.val := dist_pos.mp (hd.symm ▸ ht)
    refine Prod.ext hd ?_
    change z.val.2 p = u
    rw [coord_eq_unitDir z p hn]
    symm
    apply unitDir_eq_of_eq
    change (‖position z - p.val‖ : ℂ) * u.val = position z - p.val
    rw [← dist_eq_norm, hd, h, add_sub_cancel_right]

private theorem polar_fibres (p : centres) : HasConnectedFibers (polar p) := by
  rintro ⟨t, u⟩
  by_cases ht : 0 < t
  · have he : polar p ⁻¹' {(t, u)} = position ⁻¹' {(t : ℂ) * u.val + p.val} :=
      Set.ext fun z ↦ polar_eq p z u ht
    rw [he]
    exact position_fibres _
  · have uniq (z : Disk) (hz : polar p z = (t, u)) : z = liftOn centres_sub p u := by
      have hd : dist (position z) p.val = t := congrArg Prod.fst hz
      have hu : z.val.2 p = u := congrArg Prod.snd hz
      have hp : position z = p.val := dist_le_zero.mp (hd.trans_le (not_lt.mp ht))
      exact (eq_liftOn centres_sub hp).trans (congrArg (liftOn centres_sub p) hu)
    exact Set.Subsingleton.isPreconnected fun x hx y hy ↦ (uniq x hx).trans (uniq y hy).symm

private theorem sector_preconnected (p : centres) {A : Set S1} (hA : IsPreconnected A)
    {r : ℝ} (hr : Metric.ball p.val r ⊆ Metric.ball (0 : ℂ) 1) :
    IsPreconnected (sectorNbhd p A r) := by
  have he : sectorNbhd p A r = polar p ⁻¹' (Ico 0 r ×ˢ A) :=
    Set.ext fun _ ↦ ⟨fun h ↦ ⟨⟨dist_nonneg, h.1⟩, h.2⟩, fun h ↦ ⟨h.1.2, h.2⟩⟩
  rw [he]
  apply isPreconnected_preimage_of_connectedFibers (continuous_polar p).isClosedMap
    (polar_fibres p) (isPreconnected_Ico.prod hA)
  rintro ⟨t, u⟩ ⟨⟨ht, htr⟩, _⟩
  rcases ht.eq_or_lt with rfl | ht
  · refine ⟨liftOn centres_sub p u, Prod.ext ?_ ?_⟩
    · exact dist_self p.val
    · classical
      change (if h : p = p then u else _) = u
      simp
  · have hb : (t : ℂ) * u.val + p.val ∈ Metric.ball p.val r :=
      Metric.mem_ball.mpr ((ray_dist p u ht).trans_lt htr)
    obtain ⟨z, hz⟩ := lift_position (Metric.ball_subset_closedBall (hr hb))
    exact ⟨z, (polar_eq p z u ht).mpr hz⟩

/-- Inverse images of balls at unsplit points and small sectors at split points
form a basis of connected neighbourhoods. -/
public theorem diskLocal : LocallyConnectedSpace Disk := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro z U hU
  obtain ⟨W, hWU, hW, hz⟩ := mem_nhds_iff.mp hU
  have hb := exists_basic_nbhd_subset hW hz
  by_cases h : position z ∈ centres
  · let p : centres := ⟨position z, h⟩
    obtain ⟨A, r, hA, hzA, hr, hs⟩ := hb.2 p rfl
    obtain ⟨B, hB, hzB, hBA, hcon⟩ := exists_open_pathConnected_arc hA hzA
    obtain ⟨s, hs', hball⟩ := Metric.isOpen_iff.mp Metric.isOpen_ball p.val (centres_sub h)
    have hzV : z ∈ sectorNbhd p B (min r s) := ⟨Metric.mem_ball_self (lt_min hr hs'), hzB⟩
    refine ⟨_, (isOpen_sectorNbhd _ hB _).mem_nhds hzV,
      sector_preconnected p hcon.isConnected.isPreconnected
        ((Metric.ball_subset_ball (min_le_right r s)).trans hball), ?_⟩
    exact fun _ hw ↦ hWU (hs ⟨Metric.ball_subset_ball (min_le_left r s) hw.1, hBA hw.2⟩)
  · obtain ⟨r, hr, hs⟩ := hb.1 h
    let V := Metric.ball (position z) r ∩ Metric.closedBall (0 : ℂ) 1
    have hv : IsPreconnected V :=
      ((convex_ball _ _).inter (convex_closedBall _ _)).isPreconnected
    refine ⟨position ⁻¹' V, ?_, isPreconnected_preimage_of_connectedFibers
      continuous_position.isClosedMap position_fibres hv (fun _ hq ↦ lift_position hq.2),
      fun _ hw ↦ hWU (hs hw.1)⟩
    exact Filter.mem_of_superset ((Metric.isOpen_ball.preimage continuous_position).mem_nhds
      (Metric.mem_ball_self hr : position z ∈ Metric.ball (position z) r))
      (fun w hw ↦ ⟨hw, (proj w).property⟩)

/-- The unsplit origin is approached by points over nonzero points of the disk. -/
public theorem origin_accum : origin ∈ closure ({origin}ᶜ : Set Disk) := by
  apply mem_closure_iff.mpr
  intro W hW ho
  obtain ⟨r, hr, hs⟩ := (exists_basic_nbhd_subset hW ho).1 (by simp [origin, liftOff, centres])
  obtain ⟨q, ⟨hb, hn, _⟩, hq⟩ := planeSector_inter_ball_nonempty
    (p := (0 : ℂ)) (A := univ) ⟨oneS1, trivial⟩ hr (Metric.mem_ball_self zero_lt_one)
  obtain ⟨z, hz⟩ := lift_position (Metric.ball_subset_closedBall hq)
  refine ⟨z, hs ?_, ?_⟩
  · change position z ∈ Metric.ball (0 : ℂ) r
    rwa [hz]
  · intro he
    exact hn (hz.symm.trans (congrArg position (show z = origin from he)))

end TopologyByExample.TwinCone

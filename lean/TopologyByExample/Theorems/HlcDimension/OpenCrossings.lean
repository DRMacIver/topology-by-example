/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Interlace
import Mathlib.Tactic.TypeStar

/-!
# Keeping a prescribed point in one crossing

First add the point to one of the two closed connections without
touching the other. Then thicken the two closed sets to disjoint
connected open neighborhoods in the domain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

open Metric

variable {X : Type*} [MetricSpace X]

namespace Domain

variable {d : Domain X}

variable {K L R : Set X} {x : X}

private theorem Arm.grow (hk : d.Arm K) (hr : IsClosed R) (hc : IsConnected R)
    (hs : R ⊆ d.area) (hm : (K ∩ R).Nonempty) : d.Arm (K ∪ R) := by
  obtain ⟨z, hz, he⟩ := hk.start
  exact ⟨hk.closed.union hr, hk.connected.union hm hc, union_subset hk.sub hs,
    z, Or.inl hz, he⟩

variable [LocallyConnectedSpace X]

private theorem through_point (h : Hereditary X) (hs : d.Split) (hx : x ∈ d.area) :
    ∃ K L, d.Arm K ∧ d.Arm L ∧ (K ∩ d.goal).Nonempty ∧ (L ∩ d.goal).Nonempty ∧
      Disjoint K L ∧ x ∈ K := by
  obtain ⟨K, L, hk, hl, hkq, hlq, hd⟩ := hs
  by_cases hxl : x ∈ L
  · exact ⟨L, K, hl, hk, hlq, hkq, hd.symm, hxl⟩
  let D := connectedComponentIn (d.area \ L) x
  have hx' : x ∈ d.area \ L := ⟨hx, hxl⟩
  have hxd : x ∈ D := mem_connectedComponentIn hx'
  have ho : IsOpen D := (d.area_open.sdiff hl.closed).connectedComponentIn
  have hc : IsConnected D := isConnected_connectedComponentIn_iff.mpr hx'
  have hsub : D ⊆ d.area \ L := connectedComponentIn_subset _ _
  by_cases hm : (D ∩ K).Nonempty
  · obtain ⟨p, hp, hpk⟩ := hm
    obtain ⟨W, hw, hwc, hxw, hpw, hws⟩ := closed_pair ho hc hxd hp
    obtain ⟨q, hq, hq'⟩ := hkq
    have hws' := hws.trans hsub
    exact ⟨_, L, hk.grow hw hwc (hws'.trans sdiff_subset) ⟨p, hpk, hpw⟩, hl,
      ⟨q, Or.inl hq, hq'⟩, hlq, hd.union_left (disjoint_left.mpr fun _ e ↦ (hws' e).2),
      Or.inr hxw⟩
  obtain ⟨p, hp, hcl⟩ := component_touches d.area_open d.connected hl.closed
    (by obtain ⟨a, ha⟩ := hl.connected.1; exact ⟨a, hl.sub ha, ha⟩) hx'
  obtain ⟨W, hw, hwc, hxw, hpw, hws⟩ := h.closed_bridge ho hc (subset_closure hxd) hcl
  have hsub' : W ⊆ d.area := hws.trans
    (insert_subset hx (insert_subset hp.1 (hsub.trans sdiff_subset)))
  have hd' : Disjoint W K := by
    refine disjoint_left.mpr fun z hz hz' ↦ ?_
    rcases hws hz with rfl | rfl | e
    · exact hm ⟨_, hxd, hz'⟩
    · exact disjoint_left.mp hd hz' hp.2
    · exact hm ⟨_, e, hz'⟩
  obtain ⟨q, hq, hq'⟩ := hlq
  exact ⟨_, K, hl.grow hw hwc hsub' ⟨p, hp.2, hpw⟩, hk, ⟨q, Or.inl hq, hq'⟩,
    hkq, hd.symm.union_left hd', Or.inr hxw⟩

private theorem thicken (hk : d.Arm K) (he : (K ∩ d.goal).Nonempty)
    {V : Set X} (hv : IsOpen V) (hs : K ⊆ V) :
    ∃ U, d.Crossing U ∧ K ⊆ U ∧ U ⊆ V := by
  obtain ⟨x, hx, hx'⟩ := hk.start
  obtain ⟨y, hy, hy'⟩ := he
  have hc := hk.connected.2.subset_connectedComponentIn hx (subset_inter hk.sub hs)
  exact ⟨_, ⟨(d.area_open.inter hv).connectedComponentIn,
    isConnected_connectedComponentIn_iff.mpr ⟨hk.sub hx, hs hx⟩,
    (connectedComponentIn_subset _ _).trans inter_subset_left,
    ⟨x, hc hx, hx'⟩, y, hc hy, hy'⟩, hc, (connectedComponentIn_subset _ _).trans inter_subset_right⟩

/-- Two disjoint open connected crossings, one containing the specified point. -/
theorem open_crossings (h : Hereditary X) (hn : NoLocalCuts X) (hx : x ∈ d.area) :
    ∃ U V, d.Crossing U ∧ d.Crossing V ∧ Disjoint U V ∧ x ∈ U := by
  obtain ⟨K, L, hk, hl, hkq, hlq, hd, hxk⟩ := through_point h (d.split h hn) hx
  obtain ⟨P, Q, hp, hq, hkp, hlq', hdis⟩ := normal_separation hk.closed hl.closed hd
  obtain ⟨U, hu, hku, hup⟩ := thicken hk hkq hp hkp
  obtain ⟨V, hv, -, hvq⟩ := thicken hl hlq hq hlq'
  exact ⟨U, V, hu, hv, hdis.mono hup hvq, hku hxk⟩

end Domain

end TopologyByExample.HlcDimension

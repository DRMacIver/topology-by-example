/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay
public import Mathlib.Topology.Sober

/-!
# Generic points in the space with two wings

An irreducible closed set meeting an open wing has a generic point on that
wing. A set avoiding both wings can instead be tested on the open band of
the whole base or on one of the caps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DoubleRay

open Space

variable {X W : Type} [TopologicalSpace X] [TopologicalSpace W] {q : Link W X}

private theorem generic_of_open {F U : Set (Space q)} {z : Space q}
    (hi : IsIrreducible F) (hc : IsClosed F) (hz : z ∈ F)
    (ho : IsOpen U) (hzu : z ∈ U) (hs : ∀ y ∈ F, y ∈ U → z ⤳ y) :
    IsGenericPoint z F := by
  apply (isGenericPoint_iff_forall_closed hc hz).mpr
  intro T ht hzt x hx
  by_contra hn
  obtain ⟨y, hy, hyu, hyt⟩ := hi.2 _ _ ho ht.isOpen_compl ⟨z, hz, hzu⟩ ⟨x, hx, hn⟩
  exact hyt ((hs y hy hyu).mem_closed ht hzt)

private theorem irreducible_trace {F : Set (Space q)} (hi : IsIrreducible F)
    (h : ¬ ∃ b y, wing b y ∈ F) {x : X} (hx : base x ∈ F) :
    IsIrreducible (base ⁻¹' F) := by
  refine ⟨⟨x, hx⟩, ?_⟩
  rintro U V hu hv ⟨u, huf, hu'⟩ ⟨v, hvf, hv'⟩
  obtain ⟨z, hz, hzu, hzv⟩ := hi.2 _ _ (band_open hu) (band_open hv)
    ⟨base u, huf, base_mem_band.mpr hu'⟩ ⟨base v, hvf, base_mem_band.mpr hv'⟩
  cases z with
  | base a => exact ⟨a, hz, base_mem_band.mp hzu, base_mem_band.mp hzv⟩
  | wing b y => exact (h ⟨b, y, hz⟩).elim
  | pole b i => exact (pole_notMem_band hzu).elim

/-- Quasi-sobriety of the base and the wings gives quasi-sobriety of the whole space. -/
theorem quasiSober [QuasiSober X] [QuasiSober W] : QuasiSober (Space q) := by
  constructor
  intro F hi hc
  by_cases h : ∃ b y, wing b y ∈ F
  · obtain ⟨b, y, hy⟩ := h
    have ht := hi.preimage (wing_emb b) ⟨_, hy, mem_range_self y⟩
    obtain ⟨w, hw⟩ := QuasiSober.sober ht (hc.preimage (wing_cont b))
    refine ⟨wing b w, generic_of_open hi hc hw.mem (wing_emb b).isOpen_range
      (mem_range_self w) ?_⟩
    rintro _ hz ⟨v, rfl⟩
    exact (hw.specializes hz).map (wing_cont b)
  obtain ⟨z, hz⟩ := hi.nonempty
  cases z with
  | wing b x => exact (h ⟨b, x, hz⟩).elim
  | pole b i =>
    have hp : pole (q := q) b i ∈ cap b := pole_mem_cap.mpr rfl
    refine ⟨pole b i, generic_of_open hi hc hz (cap_open b) hp ?_⟩
    rintro _ hy (⟨y, rfl⟩ | ⟨j, rfl⟩)
    · exact (h ⟨b, y, hy⟩).elim
    · exact spec_pole hp j
  | base x =>
    obtain ⟨a, ha⟩ := QuasiSober.sober (irreducible_trace hi h hz) (hc.preimage base_cont)
    refine ⟨base a, generic_of_open hi hc ha.mem (band_open isOpen_univ)
      (base_mem_band.mpr (mem_univ a)) ?_⟩
    intro z hzf hzb
    cases z with
    | wing b y => exact (h ⟨b, y, hzf⟩).elim
    | pole b i => exact (pole_notMem_band hzb).elim
    | base y => exact (ha.specializes hzf).map base_cont

end TopologyByExample.DoubleRay

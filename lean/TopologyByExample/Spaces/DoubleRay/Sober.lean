/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Sober

/-!
# Generic points in the double ray construction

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

variable {X : Type} [TopologicalSpace X]

private theorem generic_of_open {F U : Set (Space X)} {z : Space X}
    (hi : IsIrreducible F) (hc : IsClosed F) (hz : z ∈ F)
    (ho : IsOpen U) (hzu : z ∈ U) (hs : ∀ y ∈ F, y ∈ U → z ⤳ y) :
    IsGenericPoint z F := by
  apply (isGenericPoint_iff_forall_closed hc hz).mpr
  intro T ht hzt x hx
  by_contra hn
  obtain ⟨y, hy, hyu, hyt⟩ := hi.2 _ _ ho ht.isOpen_compl ⟨z, hz, hzu⟩ ⟨x, hx, hn⟩
  exact hyt ((hs y hy hyu).mem_closed ht hzt)

/-- Over a Hausdorff base each irreducible closed set has a generic point. -/
theorem quasiSober [T2Space X] : QuasiSober (Space X) := by
  constructor
  intro F hi hc
  by_cases h : ∃ (b : Bool) (x : X), wing b x ∈ F
  · obtain ⟨b, x, hx⟩ := h
    refine ⟨wing b x, generic_of_open hi hc hx (wing_emb b).isOpen_range (mem_range_self x) ?_⟩
    rintro _ hy ⟨y, rfl⟩
    have he : x = y := (hi.isPreirreducible.preimage (wing_emb b)).subsingleton hx hy
    exact specializes_of_eq (congrArg (wing b) he)
  obtain ⟨z, hz⟩ := hi.nonempty
  cases z with
  | wing b x => exact (h ⟨b, x, hz⟩).elim
  | pole b i =>
    have hp : pole (X := X) b i ∈ cap b := pole_mem_cap.mpr rfl
    refine ⟨pole b i, generic_of_open hi hc hz (cap_open b) hp ?_⟩
    rintro _ hy (⟨x, rfl⟩ | ⟨j, rfl⟩)
    · exact (h ⟨b, x, hy⟩).elim
    · exact spec_pole hp j
  | base x =>
    refine ⟨base x, generic_of_open hi hc hz (band_open isOpen_univ)
      (base_mem_band.mpr (mem_univ x)) ?_⟩
    intro z hzf hzb
    cases z with
    | wing b y => exact (h ⟨b, y, hzf⟩).elim
    | pole b i => exact (pole_notMem_band hzb).elim
    | base y =>
      suffices he : x = y from specializes_of_eq (congrArg base he)
      by_contra hne
      obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hne
      obtain ⟨w, hw, hwu, hwv⟩ := hi.2 _ _ (band_open hu) (band_open hv)
        ⟨base x, hz, base_mem_band.mpr hx⟩ ⟨base y, hzf, base_mem_band.mpr hy⟩
      cases w with
      | base u => exact disjoint_left.mp hd (base_mem_band.mp hwu) (base_mem_band.mp hwv)
      | wing b u => exact (h ⟨b, u, hw⟩).elim
      | pole b i => exact pole_notMem_band hwu

end TopologyByExample.DoubleRay

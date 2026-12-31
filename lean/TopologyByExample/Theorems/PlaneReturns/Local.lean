/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.MetricSpace.ProperSpace.Lemmas
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Local density on a compact set

An open condition on a parameter and a point can be enforced on
a compact set by arbitrarily small parameter changes if this holds
locally in a neighbourhood of the initial parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.PlaneReturns
variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {A B : Set X} {K : Set Y} {x : X}

theorem closure_inter_mem (ha : IsOpen A) (ha' : closure A ∈ 𝓝 x)
    (hb : closure B ∈ 𝓝 x) : closure (A ∩ B) ∈ 𝓝 x := by
  filter_upwards [ha', interior_mem_nhds.mpr hb] with y hy hy'
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨z, ⟨hz, hz'⟩, hza⟩ := mem_closure_iff_nhds.mp hy _
    (inter_mem (interior_mem_nhds.mpr hu) (isOpen_interior.mem_nhds hy'))
  obtain ⟨w, ⟨hw, hw'⟩, hwb⟩ := mem_closure_iff_nhds.mp (interior_subset hz') _
    (inter_mem (isOpen_interior.mem_nhds hz) (ha.mem_nhds hza))
  exact ⟨w, interior_subset hw, hw', hwb⟩

theorem open_all {P : X → Y → Prop} (ho : IsOpen {p : X × Y | P p.1 p.2})
    (hk : IsCompact K) : IsOpen {x | ∀ y ∈ K, P x y} := by
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  exact hk.eventually_forall_of_forall_eventually (P := P)
    (fun y hy ↦ ho.eventually_mem (show (x, y) ∈ _ from hx y hy))

/-- Combine local approximations without losing any conditions already met
on a compact subset. -/
theorem local_to_compact {P : X → Y → Prop} (ho : IsOpen {p : X × Y | P p.1 p.2})
    (hk : IsCompact K)
    (h : ∀ y ∈ K, ∃ S ∈ 𝓝[K] y, IsCompact S ∧ closure {z | ∀ w ∈ S, P z w} ∈ 𝓝 x) :
    closure {z | ∀ w ∈ K, P z w} ∈ 𝓝 x := by
  suffices ∃ S, K ⊆ S ∧ IsCompact S ∧ closure {z | ∀ w ∈ S, P z w} ∈ 𝓝 x by
    obtain ⟨S, hs, -, hn⟩ := this
    exact mem_of_superset hn (closure_mono (fun z hz w hw ↦ hz w (hs hw)))
  refine hk.induction_on ?_ ?_ ?_ ?_
  · exact ⟨∅, Subset.rfl, isCompact_empty, by simp⟩
  · rintro A B hab ⟨S, hs, hS, hn⟩
    exact ⟨S, hab.trans hs, hS, hn⟩
  · rintro A B ⟨S, hs, hS, hn⟩ ⟨T, ht, hT, hn'⟩
    refine ⟨S ∪ T, union_subset_union hs ht, hS.union hT, ?_⟩
    apply mem_of_superset (closure_inter_mem (open_all ho hS) hn hn')
    apply closure_mono
    rintro z ⟨hz, hz'⟩ w (hw | hw)
    · exact hz _ hw
    exact hz' _ hw
  intro y hy
  obtain ⟨S, hs, hc, hS⟩ := h y hy
  exact ⟨S, hs, S, Subset.rfl, hc, hS⟩

end TopologyByExample.FixedPointIndex.PlaneReturns

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceChange
public import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Analysis.Convex.Topology
import TauCetiPlane.AlgebraicTopology.Singular.InvarianceOfDomain

/-!
# Topology of planar levels

A subset locally given by a real coordinate line is locally connected.
Any continuously and injectively parametrized open arc it contains is
relatively open in it, by one-dimensional invariance of domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Metric Complex

variable {X : Type*} [TopologicalSpace X] {K : Set X} {e : Chart X} {x : X}

/-- The portion of the set in this chart is the horizontal axis of the chart. -/
def Flat (K : Set X) (e : Chart X) : Prop :=
  ∀ y ∈ e.source, y ∈ K ↔ (e y).im = 0

theorem Flat.real (h : Flat K e) (hx : x ∈ K) (he : x ∈ e.source) :
    ((e x).re : ℂ) = e x :=
  Complex.ext rfl ((h x he).mp hx).symm

theorem Flat.on_axis (h : Flat K e) {t : ℝ} (ht : (t : ℂ) ∈ e.target) :
    e.symm t ∈ K := by
  exact (h _ (e.map_target ht)).mpr (by rw [e.right_inv ht, ofReal_im])

theorem Flat.connected (h : ∀ x ∈ K, ∃ e : Chart X, x ∈ e.source ∧ Flat K e) :
    LocallyConnectedSpace K := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro x U hU
  obtain ⟨V, hV, hVU⟩ := (mem_nhds_subtype K x U).mp hU
  obtain ⟨e, he, h⟩ := h x x.property
  let a := (e x).re
  have hn : ofReal ⁻¹' (e.target ∩ e.symm ⁻¹' V) ∈ 𝓝 a := by
    apply continuous_ofReal.continuousAt.preimage_mem_nhds
    rw [show (a : ℂ) = e x from h.real x.property he]
    exact inter_mem (e.open_target.mem_nhds (e.map_source he)) (e.tendsto_symm he hV)
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp hn
  let f := fun t : ℝ ↦ e.symm ↑t
  have hf : ContinuousOn f (ball a r) :=
    e.continuousOn_symm.comp continuous_ofReal.continuousOn (fun _ ht ↦ (hs ht).1)
  have hfK : f '' ball a r ⊆ K := image_subset_iff.mpr fun _ ht ↦ h.on_axis (hs ht).1
  refine ⟨Subtype.val ⁻¹' (f '' ball a r), ?_, ?_, ?_⟩
  · have hc : ContinuousAt (fun y : K ↦ (e y).re) x :=
      (continuous_re.continuousAt.comp (e.continuousAt he)).comp continuous_subtypeVal.continuousAt
    filter_upwards [continuous_subtypeVal.continuousAt (e.open_source.mem_nhds he),
      hc (ball_mem_nhds a hr)] with y hy hy'
    exact ⟨(e y).re, hy', by unfold f; rw [h.real y.property hy, e.left_inv hy]⟩
  · rw [← IsInducing.subtypeVal.isPreconnected_image, image_preimage_eq_of_subset
      (by rwa [Subtype.range_val])]
    exact (convex_ball a r).isPreconnected.image _ hf
  exact (preimage_mono (image_subset_iff.mpr fun _ ht ↦ (hs ht).2)).trans hVU

theorem Flat.open_arc {γ : ℝ → X} (h : Flat K e) (hc : Continuous γ) (hi : Injective γ)
    (hs : ∀ t, γ t ∈ K) {t : ℝ} (he : γ t ∈ e.source) :
    ∀ᶠ y in 𝓝 (γ t), y ∈ K → y ∈ range γ := by
  let g := fun s : ℝ ↦ (e (γ s)).re
  let U := γ ⁻¹' e.source
  have hg : ContinuousOn g U :=
    continuous_re.comp_continuousOn (e.continuousOn.comp hc.continuousOn fun _ hu ↦ hu)
  have hgi : InjOn g U := by
    intro a ha b hb heq
    exact hi (e.injOn ha hb (Complex.ext heq
      (((h _ ha).mp (hs a)).trans ((h _ hb).mp (hs b)).symm)))
  have ho := (e.open_source.preimage hc).image_of_continuousOn_of_injOn
    (E := ℝ) (F := ℝ) hg hgi rfl
  have hne : g '' U ∈ 𝓝 (e (γ t)).re := ho.mem_nhds (mem_image_of_mem g he)
  filter_upwards [e.open_source.mem_nhds he,
    (continuous_re.continuousAt.comp (e.continuousAt he)) hne] with y hy hy'
  obtain ⟨s, hs', heq⟩ := hy'
  intro hyk
  exact ⟨s, e.injOn hs' hy (Complex.ext heq
    (((h _ hs').mp (hs s)).trans ((h _ hy).mp hyk).symm))⟩

end TopologyByExample.FixedPointIndex.Surface

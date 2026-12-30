/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RealChartPunctures.Detour
public import TopologyByExample.Theorems.EuclideanCharts
public import Mathlib.Topology.DiscreteSubset
import all TopologyByExample.Theorems.EuclideanCharts
import Mathlib.Topology.Piecewise
import Mathlib.Tactic.TypeStar

/-!
# Removing a puncture from a compact family

Cut out a neighbourhood of the preimage of the puncture. Compactness
gives a single short interval of coordinates missed by its boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Punctures

variable {X : Type*} [TopologicalSpace X] {U : Set X}

private theorem adjust (hu : IsPathConnected U) {e : OpenPartialHomeomorph X ℝ}
    {V : Set X} (hv : IsOpen V) (hs : V ⊆ e.source)
    {x : X} (hx : x ∈ V) (ht : ∀ y ∈ V, y ≠ x → y ∈ U)
    {C : Set ℝ} (hc : IsClosed C) (hn : e x ∉ C) :
    ∃ q : ℝ → X, ContinuousOn q (e '' V) ∧ MapsTo q (e '' V) U ∧
      EqOn q e.symm (e '' V ∩ C) := by
  have he : ContinuousOn e.symm (e '' V) :=
    e.continuousOn_symm.mono (image_subset_iff.mpr fun _ hy ↦ e.map_source (hs hy))
  have hf : ∀ z ∈ e '' V, z ≠ e x → e.symm z ∈ U := by
    rintro _ ⟨y, hy, rfl⟩ hne
    rw [e.left_inv (hs hy)]
    exact ht y hy fun h ↦ hne (congrArg e h)
  have hm := ((e.isOpen_image_of_subset_source hv hs).inter hc.isOpen_compl).mem_nhds
    (show e x ∈ e '' V ∩ Cᶜ from ⟨mem_image_of_mem _ hx, hn⟩)
  obtain ⟨a, b, hab, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hm
  obtain ⟨l, hal, hl⟩ := exists_between hab.1
  obtain ⟨r, hr, hrb⟩ := exists_between hab.2
  obtain ⟨q, hq, hm, hg⟩ := detour hu he hf (hsub ⟨hal, hl.trans hab.2⟩).1
    (hsub ⟨hab.1.trans hr, hrb⟩).1 hl hr
  refine ⟨q, hq, hm, fun z hz ↦ hg ⟨hz.1, fun hn ↦ ?_⟩⟩
  exact (hsub ⟨hal.trans hn.1, hn.2.trans hrb⟩).2 hz.2

/-- One new map misses the prescribed point and meets no new points outside the subspace. -/
theorem one (hu : IsPathConnected U) (ho : IsOpen U) (hd : IsDiscrete Uᶜ)
    {x : X} (hx : x ∉ U) (he : LocalModels.At x ℝ)
    {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {f : K → X} (hf : Continuous f) {A : Set K} (ha : IsClosed A) (hm : MapsTo f A U) :
    ∃ g : K → X, Continuous g ∧ EqOn g f A ∧
      ∀ z, g z ∈ U ∨ (g z = f z ∧ f z ≠ x) := by
  classical
  obtain ⟨W, hw, h₁⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  obtain ⟨e, he⟩ := he
  let V := e.source ∩ W
  have hv : IsOpen V := e.open_source.inter hw
  have hxv : x ∈ V := ⟨he, (show x ∈ W ∩ Uᶜ by rw [h₁]; exact rfl).1⟩
  have hs : V ⊆ e.source := inter_subset_left
  have ht (y : X) (hy : y ∈ V) (hne : y ≠ x) : y ∈ U := by
    by_contra hh
    exact hne (show y ∈ ({x} : Set X) from h₁ ▸ (show y ∈ W ∩ Uᶜ from ⟨hy.2, hh⟩))
  have hx' : IsClosed ({x} : Set X) :=
    isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr hx) hd ho.isClosed_compl
  have hsub : f ⁻¹' {x} ⊆ f ⁻¹' V ∩ Aᶜ := by
    intro z hz
    change f z = x at hz
    exact ⟨show f z ∈ V from hz.symm ▸ hxv, fun h ↦ hx (hz ▸ hm h)⟩
  obtain ⟨L, hl, h₀, h₂⟩ := normal_exists_closure_subset (hx'.preimage hf)
    ((hv.preimage hf).inter ha.isOpen_compl) hsub
  let u := e ∘ f
  have hu' : ContinuousOn u (closure L) :=
    e.continuousOn.comp hf.continuousOn fun _ hz ↦ hs (h₂ hz).1
  have hm' : MapsTo u (closure L) (e '' V) := fun _ hz ↦ mem_image_of_mem _ (h₂ hz).1
  have hc : IsClosed (u '' frontier L) :=
    (isClosed_frontier.isCompact.image_of_continuousOn (hu'.mono frontier_subset_closure)).isClosed
  have hn : e x ∉ u '' frontier L := by
    rintro ⟨z, hz, heq⟩
    exact hz.2 ((hl.subset_interior_iff.mpr Subset.rfl) (h₀ (e.injOn (hs (h₂ hz.1).1) he heq)))
  obtain ⟨q, hq, hqu, hqe⟩ := adjust hu hv hs hxv ht hc hn
  refine ⟨L.piecewise (q ∘ u) f, continuous_piecewise ?_
    (hq.comp hu' hm') hf.continuousOn, ?_, ?_⟩
  · intro z hz
    exact (hqe ⟨hm' hz.1, mem_image_of_mem _ hz⟩).trans (e.left_inv (hs (h₂ hz.1).1))
  · intro z hz
    exact piecewise_eq_of_notMem L _ _ (fun h ↦ (h₂ (subset_closure h)).2 hz)
  intro z
  by_cases hz : z ∈ L
  · rw [piecewise_eq_of_mem L _ _ hz]
    exact .inl (hqu (hm' (subset_closure hz)))
  exact .inr ⟨piecewise_eq_of_notMem L _ _ hz, fun h ↦ hz (h₀ h)⟩

end Punctures

end TopologyByExample.LineBridges

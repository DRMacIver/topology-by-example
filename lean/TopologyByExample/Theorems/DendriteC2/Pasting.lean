/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Orient

/-!
# Continuity across a null family of edges

For a map preserving the edge correspondence, continuity on the closed
branch set and on every closed edge suffices. At each point only finitely
many edges in the two null families need separate treatment.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory

namespace TopologyByExample.DendriteC2

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {f : X → Y} {x : X} {U : Set Y}

/-- Near any point, the values on a closed set vary continuously there
if the map is continuous on that closed set. -/
private theorem on_closed {S : Set X} (hc : IsClosed S) (h : ContinuousOn f S)
    (ho : IsOpen U) (hx : f x ∈ U) :
    ∀ᶠ z in 𝓝 x, z ∈ S → f z ∈ U := by
  by_cases hxs : x ∈ S
  · obtain ⟨V, hv, hV, hs⟩ := continuousOn_iff.mp h x hxs U ho hx
    exact mem_of_superset (hv.mem_nhds hV) fun z hz hz' ↦ hs ⟨hz, hz'⟩
  · exact mem_of_superset (hc.isOpen_compl.mem_nhds hxs) fun _ h h' ↦ (h h').elim

variable [ClosedEnds X] [Tree Y]

/-- A map continuous on the closed branch set and each closed edge is
continuous when it matches the closed edges according to a bijection. -/
theorem continuous_paste (h : (branches X).Nonempty) (σ : Edge X ≃ Edge Y)
    (hc : ContinuousOn f (closure (branches X)))
    (he : ∀ e : Edge X, ContinuousOn f (closure e.val))
    (hm : ∀ e, MapsTo f (closure e.val) (closure (σ e).val)) :
    Continuous f := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  by_cases hx : x ∈ closure (branches X)
  · refine tendsto_nhds.mpr fun U hu hxu ↦ ?_
    obtain ⟨V, hv, hxv, t, ht, ht'⟩ := null_edges (f x) hu hxu
    obtain ⟨W, hw, hxw, hwv⟩ := continuousOn_iff.mp hc x hx V hv hxv
    obtain ⟨D, hd, hxd, s, hs, hs'⟩ := null_edges x hw hxw
    let r := s ∪ σ ⁻¹' t
    have hr : r.Finite := hs.union (ht.preimage σ.injective.injOn)
    have hev : ∀ᶠ z in 𝓝 x, ∀ e ∈ r, z ∈ closure e.val → f z ∈ U :=
      (eventually_all_finite hr).mpr fun e _ ↦ on_closed isClosed_closure (he e) hu hxu
    filter_upwards [hd.mem_nhds hxd, on_closed isClosed_closure hc hu hxu, hev] with z hz h₁ h₂
    by_cases hzs : z ∈ closure (branches X)
    · exact h₁ hzs
    let e := edgeAt (show z ∈ regular X from hzs)
    have hze : z ∈ closure e.val := subset_closure (mem_edgeAt hzs)
    by_cases her : e ∈ r
    · exact h₂ e her hze
    have hes : e ∉ s := fun h ↦ her (.inl h)
    have het : σ e ∉ t := fun h ↦ her (.inr h)
    obtain ⟨a, ha, hae⟩ := e.incident h
    have haw := hs' e hes ⟨z, hze, hz⟩ hae
    exact ht' (σ e) het ⟨f a, hm e hae, hwv ⟨haw, subset_closure ha⟩⟩ (hm e hze)
  · let e := edgeAt (show x ∈ regular X from hx)
    have hxe : x ∈ e.val := mem_edgeAt hx
    exact (he e x (subset_closure hxe)).continuousAt
      (mem_of_superset (e.isOpen.mem_nhds hxe) subset_closure)

end TopologyByExample.DendriteC2

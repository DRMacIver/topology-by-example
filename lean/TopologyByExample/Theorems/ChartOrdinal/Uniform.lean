/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartOrdinal.LargeClosed
public import TopologyByExample.Theorems.CompleteProperties
public import Mathlib.Order.Filter.Cocardinal
import Mathlib.Topology.UniformSpace.Separation

/-!
# The cocountable filter and compatible uniformities

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartOrdinal

open UniformSpace
open scoped Uniformity

variable {X Y : Type*} [TopologicalSpace X] [T1Space X] [UniformSpace Y]
  (h : ClosedIntersection X)

include h

/-- A continuous map into a uniform space has arbitrarily small
oscillation off a countable subset of its domain. -/
theorem ClosedIntersection.uniform {f : X → Y} (hf : Continuous f)
    {U : Set (Y × Y)} (hu : U ∈ 𝓤 Y) :
    ∃ D : Set X, D.Countable ∧ ∀ x ∉ D, ∀ y ∉ D, (f x, f y) ∈ U := by
  obtain ⟨V,hv,hs⟩ := comp_mem_uniformity_sets hu
  obtain ⟨W,hw,ht⟩ := comp_mem_uniformity_sets hv
  refine h.square (R := fun x y ↦ (f x, f y) ∈ W) (S := fun x y ↦ (f x, f y) ∈ V)
    ?_ (fun _ y _ a b ↦ ht ⟨f y,a,b⟩) (fun _ y _ a b ↦ hs ⟨f y,a,b⟩)
  obtain ⟨A,⟨ha,ho⟩,hsub⟩ := uniformity_hasBasis_open.mem_iff.mp hw
  intro x
  obtain ⟨L,R,hl,hr,hx,hx',hLR⟩ := isOpen_prod_iff.mp ho (f x) (f x)
    (refl_mem_uniformity ha)
  refine ⟨f ⁻¹' (L ∩ R), (hl.inter hr).preimage hf, ⟨hx,hx'⟩, ?_⟩
  exact fun p hp q hq ↦ hsub (hLR (show (f p,f q) ∈ L ×ˢ R from ⟨hp.1,hq.2⟩))

/-- For an uncountable domain the cocountable filter thus has Cauchy
image in every uniform space. -/
theorem ClosedIntersection.cauchy [Uncountable X] {f : X → Y} (hf : Continuous f) :
    Cauchy (map f cocountable) := by
  have : (cocountable : Filter X).NeBot := ⟨fun hb ↦ not_countable_univ (by
    have hh : (∅ : Set X) ∈ cocountable := hb.symm ▸ mem_bot
    simpa only [compl_empty] using mem_cocountable.mp hh)⟩
  refine uniformity_hasBasis_open.cauchy_iff.mpr ⟨inferInstance, ?_⟩
  intro U hu
  obtain ⟨D,hD,he⟩ := h.uniform hf hu.1
  have hd : Dᶜ ∈ cocountable := mem_cocountable.mpr (by rwa [compl_compl])
  refine ⟨f '' Dᶜ, image_mem_map hd, ?_⟩
  rintro _ ⟨x,hx,rfl⟩ _ ⟨y,hy,rfl⟩
  exact he x hx y hy

/-- In a Dieudonné complete domain the cocountable filter converges. -/
theorem ClosedIntersection.limit [Uncountable X] [hd : DieudonneCompleteSpace X] :
    ∃ x : X, cocountable ≤ 𝓝 x := by
  obtain ⟨u, ht, hc⟩ := hd.out
  cases ht
  let := u
  have he := h.cauchy (continuous_id (X := X))
  rw [Filter.map_id] at he
  have := he.1
  exact cauchy_iff_exists_le_nhds.mp he

end TopologyByExample.ChartOrdinal

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Maps.Proper.Basic

/-!
# Fibres of composite maps

Conditions on the fibres of a composite `g ∘ f`, given the same condition on the fibres of `f`
and of `g`.

* Finite fibres always compose, and totally disconnected fibres compose when `f` is continuous.
* Compact fibres compose when `f` is closed and continuous.
* Connected fibres compose when `f` is open or closed.
* If `g` is injective and surjective, the fibres of `g ∘ f` are those of `f`, so every condition
  passes from `f` to `g ∘ f`.

Connected and compact fibres do not compose without such an assumption on `f`: the identity from
the discrete to the indiscrete two-point space, followed by the map to a point, is a composite of
maps with compact connected fibres whose only fibre is disconnected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set

namespace TopologyByExample.MapFibres

variable {X Y Z : Type*} {f : X → Y} {g : Y → Z}

/-- If `g` is a bijection, a condition on the fibres of `f` holds of the fibres of `g ∘ f`. -/
theorem comp_of_bijective {p : Set X → Prop} (hg : Bijective g) (hf : ∀ y, p (f ⁻¹' {y})) (z : Z) :
    p (g ∘ f ⁻¹' {z}) := by
  obtain ⟨y, rfl⟩ := hg.surjective z
  have : g ⁻¹' {g y} = {y} := by
    ext y'
    exact hg.injective.eq_iff
  rw [preimage_comp, this]
  exact hf y

/-- The fibres of an injective map are finite. -/
theorem finite_of_injective (hf : Injective f) (y : Y) : (f ⁻¹' {y}).Finite :=
  (subsingleton_singleton.preimage hf).finite

/-- Finite fibres compose. -/
theorem finite_comp (hg : ∀ z, (g ⁻¹' {z}).Finite) (hf : ∀ y, (f ⁻¹' {y}).Finite) (z : Z) :
    (g ∘ f ⁻¹' {z}).Finite :=
  (hg z).preimage' fun y _ ↦ hf y

/-- The fibres of an injective map are compact. -/
theorem isCompact_of_injective [TopologicalSpace X] (hf : Injective f) (y : Y) :
    IsCompact (f ⁻¹' {y}) :=
  (subsingleton_singleton.preimage hf).isCompact

/-- The fibres of an injective map are totally disconnected. -/
theorem isTotallyDisconnected_of_injective [TopologicalSpace X] (hf : Injective f) (y : Y) :
    IsTotallyDisconnected (f ⁻¹' {y}) :=
  fun _ ht _ ↦ (subsingleton_singleton.preimage hf).anti ht

/-- The fibres of a bijection are connected. -/
theorem isConnected_of_bijective [TopologicalSpace X] (hf : Bijective f) (y : Y) :
    IsConnected (f ⁻¹' {y}) :=
  ⟨hf.surjective y, (subsingleton_singleton.preimage hf.injective).isPreconnected⟩

/-- A map whose fibres are connected and totally disconnected is a bijection. -/
theorem bijective_of_isConnected_of_isTotallyDisconnected [TopologicalSpace X]
    (hc : ∀ y, IsConnected (f ⁻¹' {y})) (ht : ∀ y, IsTotallyDisconnected (f ⁻¹' {y})) :
    Bijective f :=
  ⟨fun _ b hab ↦ ht (f b) _ Subset.rfl (hc (f b)).isPreconnected hab rfl,
    fun y ↦ (hc y).nonempty⟩

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- Compact fibres compose when the first map is continuous and closed. -/
theorem isCompact_comp (hfc : Continuous f) (hfcl : IsClosedMap f)
    (hg : ∀ z, IsCompact (g ⁻¹' {z})) (hf : ∀ y, IsCompact (f ⁻¹' {y})) (z : Z) :
    IsCompact (g ∘ f ⁻¹' {z}) :=
  (isProperMap_iff_isClosedMap_and_compact_fibers.2 ⟨hfc, hfcl, hf⟩).isCompact_preimage (hg z)

/-- Totally disconnected fibres compose when the first map is continuous. -/
theorem isTotallyDisconnected_comp (hfc : Continuous f)
    (hg : ∀ z, IsTotallyDisconnected (g ⁻¹' {z})) (hf : ∀ y, IsTotallyDisconnected (f ⁻¹' {y}))
    (z : Z) : IsTotallyDisconnected (g ∘ f ⁻¹' {z}) := by
  intro t ht htc x hx x' hx'
  have hsub : (f '' t).Subsingleton :=
    hg z _ (image_subset_iff.2 ht) (htc.image f hfc.continuousOn)
  exact hf (f x') t (fun a ha ↦ hsub (mem_image_of_mem f ha) (mem_image_of_mem f hx')) htc hx hx'

/-- The preimage of a preconnected set is preconnected under an open map with connected fibres. -/
theorem isPreconnected_preimage_of_isOpenMap (hfo : IsOpenMap f)
    (hf : ∀ y, IsConnected (f ⁻¹' {y})) {s : Set Y} (hs : IsPreconnected s) :
    IsPreconnected (f ⁻¹' s) := by
  rintro u v hu hv huv ⟨a, has, hau⟩ ⟨b, hbs, hbv⟩
  have hcover : s ⊆ f '' u ∪ f '' v := fun y hy ↦ by
    obtain ⟨x, rfl⟩ := (hf y).nonempty
    exact (huv hy).imp (mem_image_of_mem f) (mem_image_of_mem f)
  obtain ⟨y, hys, ⟨x, hxu, hx⟩, x', hxv, hx'⟩ := hs _ _ (hfo u hu) (hfo v hv) hcover
    ⟨f a, has, mem_image_of_mem f hau⟩ ⟨f b, hbs, mem_image_of_mem f hbv⟩
  have hfs : f ⁻¹' {y} ⊆ f ⁻¹' s := preimage_mono (singleton_subset_iff.2 hys)
  obtain ⟨c, hc, hcuv⟩ := (hf y).isPreconnected u v hu hv (hfs.trans huv)
    ⟨x, hx, hxu⟩ ⟨x', hx', hxv⟩
  exact ⟨c, hfs hc, hcuv⟩

/-- The preimage of a preconnected set is preconnected under a closed map with connected
fibres. -/
theorem isPreconnected_preimage_of_isClosedMap (hfc : IsClosedMap f)
    (hf : ∀ y, IsConnected (f ⁻¹' {y})) {s : Set Y} (hs : IsPreconnected s) :
    IsPreconnected (f ⁻¹' s) := by
  rw [isPreconnected_closed_iff] at hs ⊢
  rintro u v hu hv huv ⟨a, has, hau⟩ ⟨b, hbs, hbv⟩
  have hcover : s ⊆ f '' u ∪ f '' v := fun y hy ↦ by
    obtain ⟨x, rfl⟩ := (hf y).nonempty
    exact (huv hy).imp (mem_image_of_mem f) (mem_image_of_mem f)
  obtain ⟨y, hys, ⟨x, hxu, hx⟩, x', hxv, hx'⟩ := hs _ _ (hfc u hu) (hfc v hv) hcover
    ⟨f a, has, mem_image_of_mem f hau⟩ ⟨f b, hbs, mem_image_of_mem f hbv⟩
  have hfs : f ⁻¹' {y} ⊆ f ⁻¹' s := preimage_mono (singleton_subset_iff.2 hys)
  obtain ⟨c, hc, hcuv⟩ := isPreconnected_closed_iff.1 (hf y).isPreconnected u v hu hv
    (hfs.trans huv) ⟨x, hx, hxu⟩ ⟨x', hx', hxv⟩
  exact ⟨c, hfs hc, hcuv⟩

/-- Connected fibres compose when the first map is open. -/
theorem isConnected_comp_of_isOpenMap (hfo : IsOpenMap f) (hg : ∀ z, IsConnected (g ⁻¹' {z}))
    (hf : ∀ y, IsConnected (f ⁻¹' {y})) (z : Z) : IsConnected (g ∘ f ⁻¹' {z}) := by
  obtain ⟨y, hy⟩ := (hg z).nonempty
  obtain ⟨x, hx⟩ := (hf y).nonempty
  exact ⟨⟨x, (congrArg g hx).trans hy⟩,
    isPreconnected_preimage_of_isOpenMap hfo hf (hg z).isPreconnected⟩

/-- Connected fibres compose when the first map is closed. -/
theorem isConnected_comp_of_isClosedMap (hfc : IsClosedMap f) (hg : ∀ z, IsConnected (g ⁻¹' {z}))
    (hf : ∀ y, IsConnected (f ⁻¹' {y})) (z : Z) : IsConnected (g ∘ f ⁻¹' {z}) := by
  obtain ⟨y, hy⟩ := (hg z).nonempty
  obtain ⟨x, hx⟩ := (hf y).nonempty
  exact ⟨⟨x, (congrArg g hx).trans hy⟩,
    isPreconnected_preimage_of_isClosedMap hfc hf (hg z).isPreconnected⟩

end TopologyByExample.MapFibres

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CylinderHeights
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.DenselyOrdered
import Mathlib.Topology.Order.Compact

/-!
# Forced segments of paths in a mapping cylinder

A path from the top to the base must traverse its entire
generating interval when the labels are totally disconnected.
We use only the initial part of the path up to its first visit
to the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.IsMappingCylinder

variable {K X : Type*} [TopologicalSpace K] [TopologicalSpace X]
  {q : I × K → X} (h : IsMappingCylinder q)

/-- The height vanishes on the base and nowhere else. -/
theorem height_on_base {s : K} : h.height (q (0, s)) = 0 := h.height_eq _

/-- Each path from the top of a generating interval to the base
contains the whole generating interval. -/
theorem interval_subset_range [T2Space X] [TotallyDisconnectedSpace K]
    (h : IsMappingCylinder q) {s : K} {p : I → X} (hp : Continuous p)
    (hp₀ : p 0 = q (1, s)) (hp₁ : p 1 ∈ cylinderBase q) (a : I) :
    q (a, s) ∈ range p := by
  let f := h.height ∘ p
  have hf : Continuous f := h.continuous_height.comp hp
  have h₀ : f 0 = 1 := (congrArg h.height hp₀).trans (h.height_eq _)
  have h₁ : f 1 = 0 := h.height_eq_zero_iff.mpr hp₁
  obtain ⟨u, hu, hmin⟩ :=
    (isClosed_eq hf (continuous_const (y := (0 : I)))).isCompact.exists_isLeast
      ⟨1, h₁⟩
  have hu' : f u = 0 := hu
  have hu₀ : (0 : I) < u := lt_of_le_of_ne unitInterval.nonneg'
    (fun he ↦ zero_ne_one (hu'.symm.trans ((congrArg f he.symm).trans h₀)))
  have ht : EqOn p (fun t ↦ q (f t, s)) (Iio u) := by
    have hc : IsPreconnected (p '' Iio u) := isPreconnected_Iio.image p hp.continuousOn
    have hn : ∀ x ∈ p '' Iio u, h.height x ≠ 0 := by
      rintro _ ⟨t, ht, rfl⟩ he
      exact (not_le_of_gt ht) (hmin he)
    intro t ht
    obtain ⟨⟨b, r⟩, hr⟩ := h.quotient.surjective (p t)
    have hb : b = f t := (h.height_eq (b, r)).symm.trans (congrArg h.height hr)
    have hs := h.label_eq_of_isPreconnected hc hn ⟨t, ht, hr.symm⟩ ⟨0, hu₀, hp₀⟩
    exact hr.symm.trans (congrArg q (Prod.ext hb hs))
  have he : EqOn p (fun t ↦ q (f t, s)) (Iic u) := by
    rw [← closure_Iio' (show (Iio u).Nonempty from ⟨0, hu₀⟩)]
    exact ht.closure hp (h.quotient.continuous.comp (hf.prodMk continuous_const))
  obtain ⟨t, ht', hat⟩ := isPreconnected_Iic.intermediate_value
    (self_mem_Iic (a := u)) (show (0 : I) ∈ Iic u from hu₀.le) hf.continuousOn
    (show a ∈ Icc (f u) (f 0) by rw [hu', h₀]; exact ⟨unitInterval.nonneg', unitInterval.le_one'⟩)
  exact ⟨t, (he ht').trans (congrArg (fun v ↦ q (v, s)) hat)⟩

/-- Every point below the top obstructs at least one path to
the base if that base has more than one point. -/
theorem not_isPathConnected_compl_of_ne_one [T2Space X] [TotallyDisconnectedSpace K]
    (h : IsMappingCylinder q) (hb : (cylinderBase q).Nontrivial) {a : I} (ha : a ≠ 1) (s : K) :
    ¬IsPathConnected ({q (a, s)}ᶜ : Set X) := by
  obtain ⟨x, hx, hn⟩ := hb.exists_ne (q (a, s))
  have ht : q (1, s) ≠ q (a, s) :=
    fun e ↦ ha (congrArg Prod.fst (h.unique _ _ one_ne_zero e)).symm
  intro hc
  obtain ⟨p, hp⟩ := hc.joinedIn _ ht _ hn
  obtain ⟨t, he⟩ := h.interval_subset_range p.continuous p.source
    (by rwa [p.target]) a
  exact hp t he


/-- Sliding towards the base does not pass through a top endpoint
unless the initial point is that endpoint. -/
theorem slide_ne_top (h : IsMappingCylinder q) {s : K} {x : X} (hx : x ≠ q (1, s)) (t : I) :
    h.slide t x ≠ q (1, s) := by
  obtain ⟨⟨a, r⟩, rfl⟩ := h.quotient.surjective x
  rw [h.slide_apply]
  intro he
  have he' := h.unique (1, s) (min t a, r) one_ne_zero he.symm
  have h₁ : 1 = min t a := congrArg Prod.fst he'
  have ha : a = 1 :=
    le_antisymm unitInterval.le_one' (h₁.le.trans (min_le_right t a))
  exact hx (congrArg q (Prod.ext ha (congrArg Prod.snd he').symm))

/-- Removing a top endpoint preserves path connectedness when
the base is path connected. -/
theorem isPathConnected_compl_top (h : IsMappingCylinder q) (hb : IsPathConnected (cylinderBase q))
    (s : K) : IsPathConnected ({q (1, s)}ᶜ : Set X) := by
  have hb' : cylinderBase q ⊆ {q (1, s)}ᶜ := by
    intro x hx he
    have hz := h.height_eq_zero_iff.mpr hx
    rw [show x = _ from mem_singleton_iff.mp he, h.height_eq] at hz
    exact one_ne_zero hz
  obtain ⟨x, hx⟩ := hb.nonempty
  refine ⟨x, hb' hx, fun y hy ↦ ?_⟩
  exact ((hb.joinedIn x hx _ (h.slide_zero_mem y)).mono hb').trans
    ⟨⟨⟨fun t ↦ h.slide t y, h.continuous_slide.comp (continuous_id.prodMk continuous_const)⟩,
      rfl, h.slide_one y⟩, h.slide_ne_top hy⟩

/-- Intrinsic characterisation of the top in a mapping cylinder
with nondegenerate path connected base. -/
theorem isPathConnected_compl_iff [T2Space X] [TotallyDisconnectedSpace K]
    (h : IsMappingCylinder q) (hb : IsPathConnected (cylinderBase q))
    (hn : (cylinderBase q).Nontrivial) (x : X) :
    IsPathConnected ({x}ᶜ : Set X) ↔ h.height x = 1 := by
  obtain ⟨⟨t, s⟩, rfl⟩ := h.quotient.surjective x
  rw [h.height_eq]
  constructor
  · exact fun hp ↦ Classical.byContradiction fun ht ↦
      h.not_isPathConnected_compl_of_ne_one hn ht s hp
  · intro ht
    rw [show t = 1 from ht]
    exact h.isPathConnected_compl_top hb s

end TopologyByExample.IsMappingCylinder

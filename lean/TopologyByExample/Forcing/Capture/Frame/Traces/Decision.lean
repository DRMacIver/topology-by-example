/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Dense
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Deciding a trace on all sufficiently late tuples

A rectangle ensures a set if all sufficiently late distinct tuples in it
belong to the set. The countable chain condition and the meeting property
allow one to pass from densely many such rectangles to the whole rectangle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V] {c : Construction V}
  {A B m p q t α β : ZFSet.{u}}

/-- Above a fixed threshold the rectangle lies inside the test. -/
def Inside (c : Construction V) (m p A α : ZFSet.{u}) : Prop :=
  ∀ t, Late c m α t → On m t p → t ∈ A

/-- A rectangle ensures a test on all sufficiently late tuples. -/
def Ensures (c : Construction V) (m p A : ZFSet.{u}) : Prop :=
  ∃ α ∈ aleph1In V, Inside c m p A α

/-- Every rectangle has a refinement ensuring the set or its complement. -/
def Resolved (c : Construction V) (m A : ZFSet.{u}) : Prop :=
  ∀ p, ZFSet.IsFunc m c.J p → ∃ q, ZFSet.IsFunc m c.J q ∧ Below m q p ∧
    (Ensures c m q A ∨ Ensures c m q (neg (tuples V c.X m) A))

/-- Inclusion past a prescribed threshold is first-order. -/
theorem def_inside (c : Construction V) (hm : m ∈ V) : Definable3 V (Inside c m) := by
  have h : Definable3 V fun p A α ↦ ∀ t ∈ V, Late c m α t → On m t p → t ∈ A := by
    zfdef [def_late c, definable_on]
  exact h.of_iff fun _ _ ↦ ⟨fun h t ht ↦ h t (trans (tuples_mem _ c.mem_X _ hm) ht.1) ht,
    fun h t _ ht ↦ h t ht⟩

/-- Eventual inclusion is first-order. -/
theorem def_ensures (c : Construction V) (hm : m ∈ V) : Definable2 V (Ensures c m) := by
  have h1 := aleph1In_mem (M := V)
  unfold Ensures
  zfdef [def_inside c hm]

/-- Density of deciding rectangles is first-order. -/
theorem def_resolved (c : Construction V) (hm : m ∈ ZFSet.omega) :
    Definable1 V (Resolved c m) := by
  have hj := c.forest.mem
  have hv := trans (omega_mem (M := V)) hm
  have ht := tuples_mem _ c.mem_X _ hv
  have h : Definable1 V fun A ↦ ∀ p ∈ V, ZFSet.IsFunc m c.J p → ∃ q ∈ V,
      ZFSet.IsFunc m c.J q ∧ Below m q p ∧
      (Ensures c m q A ∨ Ensures c m q (neg (tuples V c.X m) A)) := by
    zfdef [definable_below, def_ensures c hv, def_neg, neg_mem]
  refine h.of_iff fun _ _ ↦ ⟨fun h p hp ↦ ?_, fun h p _ hp ↦ ?_⟩
  · obtain ⟨q, -, h⟩ := h _ (func_mem hm hj hp) hp
    exact ⟨q, h⟩
  obtain ⟨q, hq, h⟩ := h p hp
  exact ⟨q, func_mem hm hj hq, hq, h⟩

/-- An inclusion beyond a threshold holds beyond every larger threshold. -/
theorem Inside.later (h : Inside c m p A α) (hle : α ⊆ β) : Inside c m p A β :=
  fun _ ht ↦ h _ (ht.earlier hle)

/-- One may restrict the rectangle. -/
theorem Ensures.below (h : Ensures c m p A) (hle : Below m q p) : Ensures c m q A := by
  obtain ⟨_, hα, h⟩ := h
  exact ⟨_, hα, fun _ ht ho ↦ h _ ht (ho.mono hle)⟩

/-- One may enlarge the test. -/
theorem Ensures.mono (h : Ensures c m p A) (hs : A ⊆ B) : Ensures c m p B := by
  obtain ⟨_, hα, h⟩ := h
  exact ⟨_, hα, fun _ ht ho ↦ hs (h _ ht ho)⟩

/-- Two simultaneous guarantees have a common threshold. -/
theorem Ensures.inter (h : Ensures c m p A) (h' : Ensures c m p B) :
    Ensures c m p (A ∩ B) := by
  obtain ⟨α, hα, h⟩ := h
  obtain ⟨β, hβ, h'⟩ := h'
  obtain ⟨δ, hδ, h₁, h₂⟩ := exists_mem_aleph1In_above hα hβ
  exact ⟨_, hδ, fun _ ht ho ↦ ZFSet.mem_inter.mpr
    ⟨h.later (sub_stage hδ h₁) _ ht ho, h'.later (sub_stage hδ h₂) _ ht ho⟩⟩

/-- A dense family of guarantees below a rectangle yields the same guarantee
on that rectangle. -/
theorem dense_ensures (c : Construction V) (hm : m ∈ ZFSet.omega)
    (hp : ZFSet.IsFunc m c.J p) (ha : A ∈ V)
    (h : ∀ q, ZFSet.IsFunc m c.J q → Below m q p →
      ∃ r, ZFSet.IsFunc m c.J r ∧ Below m r q ∧ Ensures c m r A) :
    Ensures c m p A := by
  have hv := trans (omega_mem (M := V)) hm
  have hd : Definable1 V fun r ↦ Ensures c m r A := by zfdef [def_ensures c hv]
  obtain ⟨E, he, hc, he', α, hα, hcover⟩ := cover_dense c hm hp hd h
  have hi : Definable2 V fun r ξ ↦ Inside c m r A ξ := by zfdef [def_inside c hv]
  obtain ⟨β, hβ, hb⟩ := exists_countable_bound he hc hi fun _ h ↦ (he' _ h).2
  obtain ⟨δ, hδ, h₁, h₂⟩ := exists_mem_aleph1In_above hα hβ
  refine ⟨_, hδ, fun t ht ho ↦ ?_⟩
  obtain ⟨d, hd, htd⟩ := hcover _ (ht.earlier (sub_stage hδ h₁)) ho
  obtain ⟨ξ, hξ, h⟩ := hb d hd
  exact h.later (sub_stage hδ (sub_stage hδ h₂ hξ)) _ ht htd

/-- If no refinement ensures the test, its complement holds on the whole rectangle. -/
theorem Resolved.omit (h : Resolved c m A) (hm : m ∈ ZFSet.omega)
    (hp : ZFSet.IsFunc m c.J p) (ha : A ∈ V)
    (hn : ∀ q, ZFSet.IsFunc m c.J q → Below m q p → ¬ Ensures c m q A) :
    Ensures c m p (neg (tuples V c.X m) A) := by
  refine dense_ensures c hm hp (neg_mem _ (tuples_mem _ c.mem_X _ (trans omega_mem hm)) _ ha)
    fun q hq hle ↦ ?_
  obtain ⟨r, hr, hrq, h⟩ := h _ hq
  exact ⟨_, hr, hrq, h.resolve_left (hn _ hr (hrq.trans hle))⟩

end TopologyByExample.Forcing.CaptureTraces

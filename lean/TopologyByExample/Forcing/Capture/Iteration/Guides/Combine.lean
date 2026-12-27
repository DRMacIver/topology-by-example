/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Guides.Consistent
public import TopologyByExample.Forcing.Capture.Iteration.Guides.Lift

/-!
# Combining countably many lifted requests

Number the steps injectively by natural numbers. An input to the new
scheme is a step number and an input to the corresponding old scheme.
Unused numbers and malformed inputs give the trivial request.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureGuides

open TransitiveModel

open Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {S X B Ω π I α β γ D C U A g b z t l k : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}

open CaptureVertices

/-- Every request on each earlier level follows from a request at `β`. -/
def Covers (S π β b C : ZFSet.{u}) : Prop :=
  ∀ α g, ZFSet.pair α g ∈ C → α ⊆ β ∧
    Refines S (row b) (fun u l ↦ row g u (down π β α l))

/-- Covering is preserved by further refinements. -/
theorem Covers.refine (h : Covers S π β b C) (he : Stronger S g b) : Covers S π β g C :=
  fun _ _ hx ↦ ⟨(h _ _ hx).1, Refines.trans he (h _ _ hx).2⟩

namespace Context

variable (K : Context V S X B Ω π P I) {e i x u : ZFSet.{u}}

private def bad (S B Ω π β e x z : ZFSet.{u}) : Prop :=
  ∃ α ∈ Ω, ∃ g ∈ B, x = ZFSet.pair α g ∧ ∃ i ∈ ZFSet.omega, ZFSet.pair x i ∈ e ∧
    ∃ u ∈ S, ∃ l ∈ ZFSet.omega, z = ZFSet.pair (ZFSet.pair i u) l ∧ ¬ row g u (down π β α l)

include K

private theorem bad_test (hβ : β ∈ Ω) (hα : α ∈ Ω) (hg : g ∈ B) (he : α ⊆ β)
    (hc : ZFSet.pair α g ∈ C) (hf : ZFSet.IsFunc C ZFSet.omega e) :
    Test S B (bad S B Ω π β e (ZFSet.pair α g)) := by
  obtain ⟨i, hi, hu⟩ := hf.2 _ hc
  have hi' := (ZFSet.pair_mem_prod.mp (hf.1 hi)).2
  have h := K.frame.alg
  have hiS := h.nat hi'
  have hω := K.frame.naturals
  obtain ⟨b, hb, hr⟩ := K.levels.code K.frame K.stored hβ hα he hg
  have ht : Unary S B (fun z ↦ ∃ u ∈ S, ∃ l ∈ ZFSet.omega,
      z = ZFSet.pair (ZFSet.pair i u) l ∧ ¬ row b u l) := by
    trace_def h [binary_row h hb]
  refine ht.test.of_iff fun z _ ↦ ?_
  constructor
  · rintro ⟨u, hu, l, hl, h', hn⟩
    exact ⟨α, hα, g, hg, rfl, i, hi', hi, u, hu, l, hl, h', mt (hr _ hu l hl).mpr hn⟩
  rintro ⟨α', _, g', _, eq, j, -, hj, u, hu', l, hl, hz, hn⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
  obtain rfl := hu _ hj
  exact ⟨u, hu', l, hl, hz, mt (hr _ hu' l hl).mp hn⟩

omit K in
private theorem collect (h : Domain S)
    (he : IsInjection C ZFSet.omega e)
    (hb : ∀ z ∈ S, z ∈ b ↔ ¬ ∃ x ∈ C, bad S B Ω π β e x z)
    (hz : z ∈ S) :
    (∃ y ∈ ZFSet.prod C S, ∀ l ∈ ZFSet.omega, holds π β y l → row b z l) ∨
      (∀ l ∈ ZFSet.omega, row b z l) := by
  by_cases hv : ∃ α g, ZFSet.pair α g ∈ C ∧ ∃ i ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair α g) i ∈ e ∧ ∃ u ∈ S, z = ZFSet.pair i u
  · obtain ⟨α, g, hg, i, hi, h', u, hu, rfl⟩ := hv
    refine .inl ⟨inst α g u, ZFSet.pair_mem_prod.mpr ⟨hg, hu⟩, fun l hl hy ↦
      (hb _ (h.pair hz (h.nat hl))).mpr ?_⟩
    rintro ⟨x, hx, α', -, g', -, rfl, j, -, hj, v, -, k, -, eq, hn⟩
    obtain ⟨e', rfl⟩ := ZFSet.pair_inj.mp eq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he.2 _ hg _ hx _ hi h' hj)
    exact hn (holds_inst.mp hy)
  refine .inr fun l hl ↦ (hb _ (h.pair hz (h.nat hl))).mpr ?_
  rintro ⟨x, hx, α, -, g, -, rfl, i, hi, he, u, hu, k, -, eq, _⟩
  exact hv ⟨α, g, hx, i, hi, he, u, hu, (ZFSet.pair_inj.mp eq).1⟩

/-- A countable consistent family gives a single scheme at any common higher level. -/
theorem combine (hC : C ∈ V) (hc : IsCountableIn V C)
    (hcons : Consistent S B Ω π P C) (hβ : β ∈ Ω) (ha : ∀ α ∈ dom C, α ⊆ β) :
    ∃ b ∈ B, Scheme S B P (row b) ∧ Covers S π β b C := by
  obtain ⟨e, he, hff, hfi⟩ := hc
  have hd : Definable2 V (bad S B Ω π β e) := by
    have hS := K.stored.domain
    have hB := K.stored.tests
    have hΩ := K.levels.indices
    have hπ := K.levels.mem
    have hb := trans hΩ hβ
    have hω := omega_mem (M := V)
    unfold bad row down
    zfdef [def_app (V := V), app_mem (V := V)]
  let b := ZFSet.sep (fun z ↦ ¬ ∃ x ∈ C, bad S B Ω π β e x z) S
  have h := K.frame.alg
  have hb : b ∈ B := h.neg (K.stored.union hC ⟨e, he, hff, hfi⟩ hd (by
    intro x hx
    obtain ⟨α, hα, g, hg, rfl⟩ := ZFSet.mem_prod.mp (hcons.sub hx)
    exact K.bad_test hβ hα hg (ha _ (mem_dom.mpr ⟨_, hx⟩)) hx hff))
  have hb' : ∀ z ∈ S, z ∈ b ↔ ¬ ∃ x ∈ C, bad S B Ω π β e x z :=
    fun _ hz ↦ ZFSet.mem_sep.trans (and_iff_right hz)
  refine ⟨b, hb, ⟨binary_row h hb, fun t ht ↦ ?_⟩, fun α g hg ↦ ?_⟩
  · let s : Set ZFSet.{u} := {z | z ∈ t ∧ ¬ ∀ l ∈ ZFSet.omega, row b z l}
    have hs : s.Finite := ht.1.subset fun _ hz ↦ hz.1
    have hex : ∀ z ∈ s, ∃ y ∈ ZFSet.prod C S, ∀ l ∈ ZFSet.omega, holds π β y l → row b z l :=
      fun z hz ↦ (collect h.toDomain ⟨hff, hfi⟩ hb' (ht.2 hz.1)).resolve_right hz.2
    choose! f hf hh using hex
    have hm : ∀ y ∈ f '' s, y ∈ ZFSet.prod C S := by
      rintro _ ⟨z, hz, rfl⟩
      exact hf z hz
    refine K.positive.mono (hcons.joint _ (hs.image f) hm β hβ (by
      intro y hy
      obtain ⟨α, -, g, -, hx, u, -, rfl⟩ := hcons.cases (hm y hy)
      rw [level_inst]
      exact ha _ (mem_dom.mpr ⟨_, hx⟩))) ?_
    intro l hl h' z hz
    by_cases hz' : ∀ l ∈ ZFSet.omega, row b z l
    · exact hz' l hl
    exact hh z ⟨hz, hz'⟩ l hl (h' _ ⟨z, ⟨hz, hz'⟩, rfl⟩)
  · obtain ⟨hα, hg'⟩ := hcons.step hg
    refine ⟨ha _ (mem_dom.mpr ⟨_, hg⟩), fun u hu ↦ ?_⟩
    obtain ⟨i, hi, -⟩ := hff.2 _ hg
    have hi' := (ZFSet.pair_mem_prod.mp (hff.1 hi)).2
    have hu' := h.pair (h.nat hi') hu
    refine ⟨_, hu', fun l hl h' ↦ ?_⟩
    by_contra hn
    exact (hb' _ (h.pair hu' (h.nat hl))).mp h'
      ⟨_, hg, α, hα, g, hg', rfl, i, hi', hi, u, hu, l, hl, rfl, hn⟩

end Context

end TopologyByExample.Forcing.CaptureGuides

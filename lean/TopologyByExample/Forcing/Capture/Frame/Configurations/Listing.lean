/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Maps
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Patches
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Listing configurations from a parameter and constants

Start with the constant vertex maps and the selections by finite patches.
Close this countable collection under forming finite sets pointwise. The
resulting maps, applied to a fixed configuration, enumerate every configuration
whose vertices lie in its support or the prescribed constants.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

open Capture.Trace (Binary Listing Constants row Expr)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S A D f a : ZFSet.{u}}

namespace Base

variable (h : Base V X S)
include h

/-- The initial maps select every required vertex. -/
theorem initial_maps (hsec : Sections V X) (hd : Constants V X (tests V X S) D) :
    ∃ K, Maps V X S K ∧ ∀ a ∈ S, ∀ x ∈ X, x ∈ D ∨ x ∈ supp X a →
      ∃ f ∈ K, apply f a = x := by
  have alg := h.algebra hsec
  obtain ⟨B, hb, hb'⟩ := h.maps patches_mem patches_count h.def_pick
    (fun _ hc ↦ h.pick_test hsec hc) (fun C _ a _ ↦ h.pick_unique C a)
  have hdv := h.test_mem hd.test
  have hc : Definable3 V fun x _ y ↦ y = x := by zfdef
  obtain ⟨C, hc, hc'⟩ := h.maps hdv hd.count hc
    (fun x hx ↦ by
      have hs := h.vertex (hd.sub hx)
      trace_def alg)
    (fun _ hx _ _ ↦ ⟨_, ⟨h.vertex (hd.sub hx), rfl⟩, fun _ h ↦ h.2⟩)
  refine ⟨_, hb.union hc, fun a ha x _ he ↦ ?_⟩
  rcases he with hx | hx
  · obtain ⟨f, hf, h⟩ := hc' _ hx
    exact ⟨_, ZFSet.mem_union.mpr (.inr hf), h _ ha⟩
  obtain ⟨P, hp, he⟩ := h.selected ha hx
  obtain ⟨f, hf, hh⟩ := hb' _ hp
  have hff := ((mem_funsIn h.mem_S h.mem_S).mp (hb.sub hf)).2
  exact ⟨_, ZFSet.mem_union.mpr (.inl hf), he _ (apply_mem_codomain hff ha) (hh _ ha)⟩

/-- Closure under pointwise finite sets gives every required configuration. -/
theorem all_maps (hsec : Sections V X) (hd : Constants V X (tests V X S) D) :
    ∃ A, Maps V X S A ∧ ∀ a ∈ S, ∀ u ∈ S, (∀ x ∈ supp X u, x ∈ D ∨ x ∈ supp X a) →
      ∃ f ∈ A, apply f a = u := by
  obtain ⟨K, hk, hi⟩ := h.initial_maps hsec hd
  obtain ⟨A, ha, hs, hb⟩ := h.close_maps hsec hk
  refine ⟨A, ha, fun a haa ↦ h.ind
    (fun u ↦ (∀ x ∈ supp X u, x ∈ D ∨ x ∈ supp X a) → ∃ f ∈ A, apply f a = u)
    (fun x hx h' ↦ ?_) (fun u hu ih h' ↦ ?_)⟩
  · obtain ⟨f, hf, he⟩ := hi _ haa _ hx (h' x (by rw [supp_atom hx]; exact Set.mem_singleton x))
    exact ⟨_, hs hf, he⟩
  obtain ⟨n, g, -, hg, hgu⟩ := enumerate_set hu.1
  choose F hF he using fun i ↦ ih _ (hg i) fun x hx ↦
    h' _ ((h.members hu x).mpr ⟨_, hg i, hx⟩)
  have hf : Small A (ZFSet.range F) :=
    ⟨(Set.finite_range F).subset (fun _ h ↦ ZFSet.mem_range.mp h), fun f h ↦ by
      obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp h
      exact hF i⟩
  obtain ⟨f, hf, hh⟩ := hb _ hf
  refine ⟨_, hf, ?_⟩
  ext x
  rw [hh.mem haa, ← hgu, ZFSet.mem_range]
  constructor
  · rintro ⟨G, hG, rfl⟩
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hG
    exact ⟨_, (he i).symm⟩
  rintro ⟨i, rfl⟩
  exact ⟨_, ZFSet.mem_range.mpr ⟨i, rfl⟩, he i⟩

/-- An internal sequence of measurable maps gives a listing. -/
theorem maps_listing (hsec : Sections V X) (ha : Maps V X S A) (hf : f ∈ V)
    (hff : ZFSet.IsFunc ZFSet.omega A f) :
    Listing S (tests V X S) fun a i u ↦ i ∈ ZFSet.omega ∧ row (apply f i) a u := by
  have alg := h.algebra hsec
  refine ⟨?_, fun a haa i hi ↦ ?_⟩
  · intro e he
    have h₀ := expr_internal h.mem_S (he 0)
    have h₁ := expr_internal h.mem_S (he 1)
    have h₂ := expr_internal h.mem_S (he 2)
    have hd : Definable2 V fun i z ↦ e 1 z = i ∧ row (apply f i) (e 0 z) (e 2 z) := by
      unfold row
      zfdef [h₀.defn, h₀.mem, h₁.defn, h₁.mem, h₂.defn, h₂.mem]
    have hp := h.closed.indexed h.mem_S omega_mem isCountableIn_omega hd fun i hi ↦ by
      have hm := ha.meas _ (apply_mem_codomain hff hi)
      exact alg.conj (alg.eq (he 1) (.const (h.domain.nat hi)))
        (hm (fun | 0 => e 0 | _ => e 2) (fun j ↦ by cases j <;> [exact he 0; exact he 2]))
    refine Capture.Trace.Test.of_iff hp fun z _ ↦ ?_
    exact ⟨fun ⟨i, hi, he, hr⟩ ↦ by simp only [he]; exact ⟨hi, hr⟩,
      fun ⟨hi, hr⟩ ↦ ⟨_, hi, rfl, hr⟩⟩
  have hfun := ((mem_funsIn h.mem_S h.mem_S).mp (ha.sub (apply_mem_codomain hff hi))).2
  exact ⟨_, ⟨apply_mem_codomain hfun haa, hi, pair_apply_mem_of_isFunc hfun haa⟩,
    fun _ hx ↦ ((row_iff hfun haa).mp hx.2.2).symm⟩

/-- The uniform listing required for the configuration frame. -/
theorem list (hsec : Sections V X) (D : ZFSet.{u}) (hd : Constants V X (tests V X S) D) :
    ∃ E, Listing S (tests V X S) E ∧
      ∀ a ∈ S, ∀ u ∈ S, (∀ x ∈ supp X u, x ∈ D ∨ x ∈ supp X a) →
        ∃ i ∈ ZFSet.omega, E a i u := by
  obtain ⟨A, ha, h'⟩ := h.all_maps hsec hd
  obtain ⟨g, hg, -⟩ := h' _ h.domain.empty _ h.domain.empty fun x hx ↦ by
    obtain ⟨_, hy, -⟩ := (h.members Small.empty x).mp hx
    exact (ZFSet.notMem_empty _ hy).elim
  obtain ⟨f, hf, hr⟩ := exists_funsIn_ran_eq_of_isCountableIn ha.mem ha.mem
    (fun _ h ↦ h) ha.count hg
  obtain ⟨hf, hff⟩ := (mem_funsIn omega_mem ha.mem).mp hf
  refine ⟨_, h.maps_listing hsec ha hf hff, fun a haa u hu he ↦ ?_⟩
  obtain ⟨g, hg, hga⟩ := h' _ haa _ hu he
  have hfun := ((mem_funsIn h.mem_S h.mem_S).mp (ha.sub hg)).2
  rw [← hr] at hg
  obtain ⟨i, hi, rfl⟩ := (CohenSymmetry.range_iff hff).mp hg
  exact ⟨_, hi, hi, (row_iff hfun haa).mpr hga⟩

end Base

end TopologyByExample.Forcing.CaptureFrame

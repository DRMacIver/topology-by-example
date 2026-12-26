/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Stored

/-!
# Countable families of binary tests

An internal sequence of measurable relations can be queried uniformly
by making the index into an extra parameter. The result is false at
indices outside the specified domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture.Trace.Stored

open TransitiveModel


open Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B D : ZFSet.{u}}
  (h : Stored V S B) (a : Algebra S B)
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

include h a

/-- A countable union of binary tests with an internal definition. -/
theorem binary_union (hd : D ∈ V) (hc : IsCountableIn V D) (hr : Definable3 V R)
    (ht : ∀ p ∈ D, Binary S B (R p)) :
    Binary S B fun z y ↦ ∃ p ∈ D, R p z y := by
  let U p w := ∃ z ∈ S, ∃ y ∈ S, w = ZFSet.pair z y ∧ R p z y
  have hs := h.domain
  have hu : Definable2 V U := by unfold U; zfdef [hr]
  have hv (p) (hp : p ∈ D) : Test S B (U p) := by
    have h' := ht p hp
    have hU : Unary S B (U p) := by unfold U; trace_def a [h']
    exact hU.test
  refine Read.of_iff a.toDomain (binary_row a (h.union hd hc hu hv)) fun ρ hρ ↦ ?_
  rw [row, ZFSet.mem_sep, and_iff_right (a.pair (hρ 0) (hρ 1))]
  refine exists_congr fun p ↦ and_congr_right fun _ ↦ ⟨?_, fun h ↦
    ⟨_, hρ 0, _, hρ 1, rfl, h⟩⟩
  rintro ⟨z, -, y, -, he, hh⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact hh

/-- Allow the index to vary with the other arguments. -/
theorem binary_family (hd : D ∈ V) (hc : IsCountableIn V D) (hs : D ⊆ S)
    (hr : Definable3 V R) (ht : ∀ k ∈ D, Binary S B (R k)) :
    Ternary S B fun t k z ↦ k ∈ D ∧ R k t z := by
  let P k x z := ∃ t ∈ S, x = ZFSet.pair t k ∧ R k t z
  have hv := h.domain
  have hp : Definable3 V P := by unfold P; zfdef [hr]
  have hb := h.binary_union a hd hc hp fun k hk ↦ by
    have hk' := hs hk
    unfold P
    trace_def a [ht k hk]
  have hu : Ternary S B fun t k z ↦ ∃ j ∈ D, P j (ZFSet.pair t k) z := by
    trace_def a [hb]
  refine Read.of_iff a.toDomain hu fun ρ hρ ↦ ⟨?_,
    fun h ↦ ⟨_, h.1, _, hρ 0, rfl, h.2⟩⟩
  rintro ⟨j, hj, t, _, he, hr'⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hj, hr'⟩

end TopologyByExample.Forcing.Capture.Trace.Stored

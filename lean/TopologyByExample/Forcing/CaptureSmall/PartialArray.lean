/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.CountableTests
public import TopologyByExample.Forcing.CaptureSmall.MakeArray

/-!
# Filling an array of partial functions

The columns are specified separately by measurable partial graphs.
One test recognizes their domains and one array agrees with all the
specified values. Off those domains we use the empty configuration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Germ

open TransitiveModel


open PartitionForcing Capture.Trace

open Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Complete any internally defined sequence of partial graphs. -/
theorem array_of_partial (h : Stored V S B) (a : Algebra S B) (hω : ZFSet.omega ∈ B)
    (hr : Definable3 V R) (ht : ∀ k ∈ ZFSet.omega, Binary S B (R k))
    (hu : ∀ k ∈ ZFSet.omega, ∀ t ∈ S, ∀ y ∈ S, R k t y → ∀ z ∈ S, R k t z → y = z) :
    Binary S B (fun t k ↦ ∃ y ∈ S, k ∈ ZFSet.omega ∧ R k t y) ∧
    ∃ f, Array S B f ∧ ∀ t ∈ S, ∀ k ∈ ZFSet.omega, ∀ y ∈ S, R k t y → atLetter f t k = y := by
  have hb := h.binary_family a omega_mem isCountableIn_omega (fun _ hk ↦ a.nat hk) hr ht
  let P t k y := k ∈ ZFSet.omega ∧ R k t y
  let G t k y := P t k y ∨ (¬ ∃ z ∈ S, P t k z) ∧ y = ∅
  have hp : Ternary S B P := hb
  have he : ∅ ∈ S := a.nat ZFSet.omega_zero
  refine ⟨by trace_def a [hp], ?_⟩
  have hg : Listing S B G := by
    refine ⟨by unfold G; trace_def a [hp], fun t ht k hk ↦ ?_⟩
    by_cases hn : ∃ z ∈ S, P t k z
    · obtain ⟨z, hz, hh⟩ := hn
      refine ⟨z, ⟨hz, .inl hh⟩, fun y hy ↦ ?_⟩
      exact hu k hk t ht y hy.1 (hy.2.resolve_right fun e ↦ e.1 ⟨_, hz, hh⟩).2 z hz hh.2
    exact ⟨_, ⟨he, .inr ⟨hn, rfl⟩⟩, fun y hy ↦ (hy.2.resolve_left fun e ↦ hn ⟨_, hy.1, e⟩).2⟩
  obtain ⟨f, hf, hv⟩ := array_of_listing a hω hg
  refine ⟨f, hf, fun t ht k hk y hy hh ↦ ?_⟩
  exact (hg.unique t ht k hk).unique
    ⟨hf.name ht hk, hv t ht k hk⟩ ⟨hy, .inl ⟨hk, hh⟩⟩

end TopologyByExample.Forcing.CaptureSmall.Germ

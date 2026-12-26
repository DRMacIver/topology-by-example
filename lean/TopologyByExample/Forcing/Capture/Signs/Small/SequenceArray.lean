/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.MakeArray
public import TopologyByExample.Forcing.Capture.Frame.Start.Fixed
public import TopologyByExample.Forcing.Internal.Selector

/-!
# Internal sequences as constant arrays

A graph with countable domain is a test. Every internal sequence
of configurations can therefore be used as an array that ignores
the outer parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Germ

open TransitiveModel


open PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B Y f : ZFSet.{u}}

/-- A sequence given by a test, with the same value at every parameter. -/
theorem array_of_graph (a : Algebra S B) (hω : ZFSet.omega ∈ B)
    (hf : f ∈ B) (h : ZFSet.IsFunc ZFSet.omega Y f) (hy : Y ⊆ S) :
    ∃ g, Germ.Array S B g ∧ ∀ x ∈ S, ∀ k ∈ ZFSet.omega,
      ZFSet.pair k (atLetter g x k) ∈ f := by
  have hl : Listing S B fun _ i j ↦ ZFSet.pair i j ∈ f := by
    refine ⟨by trace_def a, fun _ _ i hi ↦ ?_⟩
    obtain ⟨j, hj, he⟩ := h.2 i hi
    exact ⟨_, ⟨hy (ZFSet.pair_mem_prod.mp (h.1 hj)).2, hj⟩, fun _ h ↦ he _ h.2⟩
  exact array_of_listing a hω hl

/-- Make all the choices for a sequence in the model, and read them through an array. -/
theorem array_of_choice (h : Stored V S B) (a : Algebra S B)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hp : Definable2 V P)
    (he : ∀ i ∈ ZFSet.omega, ∃ y ∈ S, P i y) :
    ∃ g, Germ.Array S B g ∧ ∀ x ∈ S, ∀ k ∈ ZFSet.omega, P k (atLetter g x k) := by
  obtain ⟨f, hf, hh, hw⟩ := exists_selector_of_definable omega_mem h.domain hp he
  have hb : f ∈ B := by
    refine h.countable a hf (CaptureStart.graph_countable omega_mem isCountableIn_omega hf hh)
      (fun z hz ↦ ?_)
    obtain ⟨k, hk, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hh.1 hz)
    exact a.pair (a.nat hk) hy
  obtain ⟨g, hg, hv⟩ := array_of_graph a (h.real a omega_mem fun _ hk ↦ hk) hb hh (fun _ hy ↦ hy)
  refine ⟨g, hg, fun x hx k hk ↦ ?_⟩
  simpa only [apply_eq_of_mem (isFunction_of_isFunc hh) (hv x hx k hk)] using hw k hk

end TopologyByExample.Forcing.CaptureSmall.Germ

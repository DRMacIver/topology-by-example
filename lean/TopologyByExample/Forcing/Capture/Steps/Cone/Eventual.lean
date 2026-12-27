/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.AbsoluteValue.Basic
public import Mathlib.Algebra.Order.Archimedean.Basic
public import Mathlib.Order.Filter.AtTopBot.Basic
public import TopologyByExample.Forcing.Capture.Steps.Cone.Filter
public import TopologyByExample.Forcing.Model.Naturals

/-!
# Transferring eventual statements through a generic cone

A ground sequence of Borel tests commutes with eventual truth on
the natural numbers. Both quantifiers in the tail assertion are over
the same countable ground set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureStart CaptureVertices Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X n : ZFSet.{u}}
  {G : Set ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

theorem eventually_nat_iff {P : ZFSet.{u} → Prop} :
    (∀ᶠ i in atTop, P (zfNat i)) ↔ ∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, k ⊆ i → P i := by
  rw [Filter.eventually_atTop]
  constructor
  · rintro ⟨k, hk⟩
    refine ⟨_, zfNat_mem_omega k, fun i hi h ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    exact hk _ (zfNat_subset_iff.mp h)
  rintro ⟨k, hk, h⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  exact ⟨k, fun i hi ↦ h _ (zfNat_mem_omega i) (zfNat_subset_iff.mpr hi)⟩

end TopologyByExample.Forcing.PositiveCone

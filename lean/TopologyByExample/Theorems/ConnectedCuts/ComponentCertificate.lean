/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.ComponentChain

/-!
# Certificates indexed by natural numbers

Enumerate the tests before the terminal countable stage, permitting
repetitions. Pulling back strict ordinal comparison gives a well-founded
dependency relation on the natural numbers with the same survivors at
every enumerated stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Components

open scoped Ordinal

variable {X : Type*} [TopologicalSpace X] {Y : Set X} {x y : X}

theorem pullback_system (Y : Set X) (x : X) {a : Ordinal.{0}} {r : ℕ → Ordinal.{0}}
    (hr : Iio a = range r) :
    System Y x (fun i j ↦ r i < r j) (tests Y x ∘ r) := by
  refine ⟨InvImage.wf r wellFounded_lt, fun i ↦ ?_⟩
  have he : before Y (fun i j ↦ r i < r j) (tests Y x ∘ r) i = stage Y x (r i) := by
    ext z
    constructor
    · intro hz
      refine ⟨hz.1, fun b hb ↦ ?_⟩
      have hi : r i < a := show r i ∈ Iio a from hr.symm ▸ mem_range_self i
      obtain ⟨j, rfl⟩ := (show b ∈ range r from hr ▸ (show b ∈ Iio a from hb.trans hi))
      exact hz.2 j hb
    exact fun hz ↦ ⟨hz.1, fun j hj ↦ hz.2 (r j) hj⟩
  rw [he]
  exact (tests_system Y x).test (r i)

/-- Exact countable certificate, suitable for coding by a sequence of bits. -/
theorem certificate_iff [SecondCountableTopology X] (hx : x ∈ Y) (hy : y ∈ Y) :
    y ∉ connectedComponentIn Y x ↔
      ∃ (R : ℕ → ℕ → Prop) (p : ℕ → Set X × Set X), Certificate Y x y R p := by
  constructor
  · intro hn
    obtain ⟨a, ha, he⟩ := component_at_countable hx
    have hbad : ∃ b < a, y ∉ (tests Y x b).1 := by
      by_contra! h
      exact hn (he ▸ (show y ∈ stage Y x a from ⟨hy, h⟩))
    obtain ⟨b, hb, hny⟩ := hbad
    obtain ⟨r, hr⟩ := (Cardinal.countable_Iio_of_lt_omega_one ha).exists_eq_range ⟨b, hb⟩
    obtain ⟨i, rfl⟩ := (show b ∈ range r from hr ▸ (show b ∈ Iio a from hb))
    exact ⟨_, _, pullback_system Y x hr, i, hny⟩
  rintro ⟨_, _, h⟩
  exact h.separates hx

end Components

end TopologyByExample.ConnectedCuts

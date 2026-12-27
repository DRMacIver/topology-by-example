/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Certificate
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# A transfinite descent by clopen choices

At each ordinal choose a nontrivial split of the remaining points if
possible. The survivors at limit ordinals are intersections. Thus the
construction uses only one clopen test at each successor stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Components

open Order
open scoped Ordinal

variable {X : Type*} [TopologicalSpace X]

/-- Recursively split what remains of the original subspace. -/
def tests (Y : Set X) (x : X) : Ordinal.{0} → Set X × Set X :=
  wellFounded_lt.fix fun a old ↦ chooseTest x
    {z | z ∈ Y ∧ ∀ b, ∀ h : b < a, z ∈ (old b h).1}

/-- Survivors just before the specified test. -/
def stage (Y : Set X) (x : X) : Ordinal.{0} → Set X :=
  before Y (· < ·) (tests Y x)

theorem tests_eq (Y : Set X) (x : X) (a : Ordinal.{0}) :
    tests Y x a = chooseTest x (stage Y x a) := by
  rw [tests, WellFounded.fix_eq]
  rfl

theorem tests_system (Y : Set X) (x : X) : System Y x (· < ·) (tests Y x) where
  wf := wellFounded_lt
  test a := by
    change Test x (stage Y x a) (tests Y x a)
    rw [tests_eq]
    exact (chooseTest_spec x _).1

theorem stage_zero (Y : Set X) (x : X) : stage Y x 0 = Y := by
  ext z
  simp [stage, before]

theorem stage_succ (Y : Set X) (x : X) (a : Ordinal.{0}) :
    stage Y x (succ a) = stage Y x a ∩ (tests Y x a).1 := by
  ext z
  constructor
  · exact fun h ↦ ⟨⟨h.1, fun b hb ↦ h.2 b (hb.trans (lt_succ a))⟩, h.2 a (lt_succ a)⟩
  rintro ⟨⟨hz, hp⟩, ha⟩
  refine ⟨hz, fun b hb ↦ ?_⟩
  rcases lt_succ_iff_eq_or_lt.mp hb with rfl | h
  · exact ha
  exact hp b h

theorem stage_limit (Y : Set X) (x : X) {a : Ordinal.{0}} (ha : IsSuccLimit a) :
    stage Y x a = ⋂ b < a, stage Y x b := by
  ext z
  constructor
  · exact fun hz ↦ mem_iInter₂.mpr fun b hb ↦
      ⟨hz.1, fun c hc ↦ hz.2 c (hc.trans hb)⟩
  intro hm
  have h := mem_iInter₂.mp hm
  exact ⟨(h 0 ha.pos).1, fun b hb ↦ (h (succ b) (ha.succ_lt hb)).2 b (lt_succ b)⟩

theorem stage_closed (Y : Set X) (x : X) (a : Ordinal.{0}) :
    IsClosed (Subtype.val ⁻¹' stage Y x a : Set Y) :=
  (tests_system Y x).relative_closed a

theorem stage_clopen (Y : Set X) (x : X) (a : Ordinal.{0}) :
    IsClopen (Subtype.val ⁻¹' stage Y x (succ a) : Set (stage Y x a)) := by
  rw [stage_succ]
  have he : (Subtype.val ⁻¹' (stage Y x a ∩ (tests Y x a).1) : Set (stage Y x a)) =
      Subtype.val ⁻¹' (tests Y x a).1 := by
    ext z
    exact and_iff_right z.property
  rw [he]
  exact ((tests_system Y x).test a).clopen

theorem stage_anti (Y : Set X) (x : X) : Antitone (stage Y x) :=
  fun _ _ h _ hz ↦ ⟨hz.1, fun b hb ↦ hz.2 b (lt_of_lt_of_le hb h)⟩

end Components

end TopologyByExample.ConnectedCuts

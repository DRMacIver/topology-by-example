/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Pi

/-!
# Countable tightness and shrinking the local π-base

From the countable open family at a point of the closure, choose a point in
each open set, or a smaller open set with closure contained in it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel FarRelationRows TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I T x v D : ZFSet.{u}}

/-- Local π-base in `T` at `x`, with the closure containment used for
decreasing systems of closed sets. -/
def LocalFamily (V : Set ZFSet.{u}) [TransitiveModel V] (I v x T D : ZFSet.{u}) :=
  D ∈ ctbl V (opens V I v) ∧ (∀ W ∈ D, ∃ y ∈ T, y ∈ W) ∧
    ∀ U ∈ opens V I v, x ∈ U → ∃ W ∈ D, ∀ y ∈ T, y ∈ closure V I v W → y ∈ U

namespace System

variable (S : System V I)
include S

theorem tight (hv : v ∈ finSubsetsIn V I) (hT : T ∈ V) (hx : x ∈ closure V I v T) :
    ∃ C ∈ ctbl V T, x ∈ closure V I v C := by
  obtain ⟨D, hd, ht, hp⟩ := S.piFamily hv hT hx
  obtain ⟨hd, -, hc⟩ := (mem_ctbl (opens_mem S.mem (mem_of_mem_finSubsetsIn S.mem hv))).mp hd
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable hd hT (P := fun W y ↦ y ∈ W)
    (by zfdef) ht
  refine ⟨ran f, (mem_ctbl hT).mpr ⟨ran_mem hf, ran_subset_of_isFunc hff,
    isCountableIn_ran hd hc hf hff⟩, mem_closure.mpr ⟨(mem_closure.mp hx).1, fun U hu h ↦ ?_⟩⟩
  obtain ⟨W, hw, h⟩ := hp U hu h
  exact ⟨_, (in_range hff).mpr ⟨W, hw, rfl⟩, h _ (apply_mem_codomain hff hw) (he W hw)⟩

theorem localFamily (hv : v ∈ finSubsetsIn V I) (hT : T ∈ V) (hx : x ∈ closure V I v T) :
    ∃ D, LocalFamily V I v x T D := by
  have hO := opens_mem S.mem (mem_of_mem_finSubsetsIn S.mem hv)
  have hX := tuples_mem S.mem
  obtain ⟨D, hd, ht, hp⟩ := S.piFamily hv hT hx
  obtain ⟨hd, hs, hc⟩ := (mem_ctbl hO).mp hd
  have hm : Definable2 V (fun y W ↦ y ∈ closure V I v W) := by
    simp only [closure, ZFSet.mem_sep]
    zfdef
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable hd hO
    (P := fun U W ↦ (∃ y ∈ T, y ∈ W) ∧ ∀ y ∈ T, y ∈ closure V I v W → y ∈ U)
    (by zfdef [hm]) fun U hu ↦ by
      obtain ⟨y, hy, hyu⟩ := ht U hu
      obtain ⟨W, hw, hyw, hs⟩ := S.regular (hs hu) hyu
      exact ⟨W, hw, ⟨y, hy, hyw⟩, fun _ _ hy ↦ hs hy⟩
  refine ⟨ran f, (mem_ctbl hO).mpr ⟨ran_mem hf, ran_subset_of_isFunc hff,
    isCountableIn_ran hd hc hf hff⟩, fun W hw ↦ ?_, fun U hu h ↦ ?_⟩
  · obtain ⟨U, hu, rfl⟩ := (in_range hff).mp hw
    exact (he U hu).1
  · obtain ⟨W, hw, h⟩ := hp U hu h
    exact ⟨_, (in_range hff).mpr ⟨W, hw, rfl⟩, fun y hy h' ↦ h y hy ((he W hw).2 y hy h')⟩

end System

end TopologyByExample.Forcing.CompactPoints.Joint

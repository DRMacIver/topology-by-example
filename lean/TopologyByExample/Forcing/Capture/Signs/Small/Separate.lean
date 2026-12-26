/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.MeetServices
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Stored

/-!
# Countably many bits distinguish the configurations

The elementary images generate the configuration algebra. Since that
algebra separates all points, the elementary images already do so.
Code their membership tests by one measurable relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Origin

open CaptureVertices CaptureFrame

variable {c : Construction V} {Y L A D T P K q p F e i j k t : ZFSet.{u}}

open CaptureTraces

variable {x y z : ZFSet.{u}}

/-- A sequence of tests separating the configurations. -/
def Separates (S A : ZFSet.{u}) := ∀ x ∈ S, ∀ y ∈ S,
  (∀ i ∈ ZFSet.omega, row A i x ↔ row A i y) → x = y

theorem separated (h : Base V X S) (a : Algebra S (tests V X S))
    (hx : x ∈ S) (hy : y ∈ S)
    (he : ∀ U ∈ seeds V X S, x ∈ U ↔ y ∈ U) : x = y := by
  have hh := a.eq .var (.const hx)
  have hr : ∀ U ∈ generated V S (seeds V X S), x ∈ U ↔ y ∈ U := by
    intro U hu
    refine h.seed_basis.induction (P := fun A ↦ x ∈ A ↔ y ∈ A) he ?_ ?_ hu
    · intro A _ ha
      rw [mem_neg, mem_neg, ha, and_iff_right hx, and_iff_right hy]
    intro C _ _ _ hc
    rw [ZFSet.mem_sUnion, ZFSet.mem_sUnion]
    exact exists_congr fun A ↦ and_congr_right (hc A)
  exact (ZFSet.mem_sep.mp ((hr _ (h.tests_sub_generated hh)).mp
    (ZFSet.mem_sep.mpr ⟨hx, rfl⟩))).2.symm

theorem separators (h : Base V c.X S) (a : Algebra S (tests V c.X S))
    (hs : Stored V S (tests V c.X S)) :
    ∃ A ∈ tests V c.X S, Separates S A := by
  obtain ⟨e, hev, he⟩ := h.seeds_count
  let R U z := ∃ x ∈ S, z = ZFSet.pair (apply e U) x ∧ x ∈ U
  have hS := h.mem_S
  have hd : Definable2 V R := by unfold R; zfdef [def_app, app_mem]
  have hr : ∀ U ∈ seeds V c.X S, Test S (tests V c.X S) (R U) := by
    intro U hu
    have hi := a.nat (apply_mem_codomain he.1 hu)
    have ht := h.seeds_sub (sections c) hu
    have hh : Unary S (tests V c.X S) (R U) := by unfold R; trace_def a
    exact hh.test
  let A := ZFSet.sep (fun z ↦ ∃ U ∈ seeds V c.X S, R U z) S
  have ha : A ∈ tests V c.X S := hs.union h.seeds_mem h.seeds_count hd hr
  have hiff U (hu : U ∈ seeds V c.X S) x (hx : x ∈ S) :
      row A (apply e U) x ↔ x ∈ U := by
    refine ⟨fun hx ↦ ?_, fun h' ↦ ZFSet.mem_sep.mpr
      ⟨a.pair (a.nat (apply_mem_codomain he.1 hu)) hx, U, hu, _, hx, rfl, h'⟩⟩
    obtain ⟨_, U', hu', x', -, hh, h'⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨hi, rfl⟩ := ZFSet.pair_inj.mp hh
    exact (he.apply_inj hu hu' hi).symm ▸ h'
  refine ⟨A, ha, fun x hx y hy hh ↦ separated h a hx hy fun U hu ↦ ?_⟩
  rw [← hiff _ hu _ hx, ← hiff _ hu _ hy]
  exact hh _ (apply_mem_codomain he.1 hu)

end Origin

end TopologyByExample.Forcing.CaptureSmall

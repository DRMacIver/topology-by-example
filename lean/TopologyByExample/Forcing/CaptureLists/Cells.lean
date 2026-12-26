/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureRank.Frame

/-!
# Encoding tuple arrays as configuration tests

Number the letters in each finite alphabet. A Borel array on tuples
can then be recorded by a single configuration test, taking a
countable union over all rows, coordinates and letter numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLists

open TransitiveModel CaptureVertices CaptureTraces CaptureFrame
open PartitionForcing CaptureEvents
open Capture.Trace (Alphabet Budget Numbering Large)
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X Y H S A B U J K L E F T m n p q r z t x y a b i j k l s u v : ZFSet.{u}}
  {R G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {c w d : ℕ → ℕ}

open Capture.Trace (entry)

/-- The configuration coding a particular entry of a tuple array. -/
def cell (T Y H : ZFSet.{u}) (R G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (z w : ZFSet.{u}) : Prop :=
  ∃ l ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, ∃ a ∈ ZFSet.omega,
    z = ZFSet.pair l (ZFSet.pair j a) ∧ ∃ y ∈ Y, ZFSet.pair j y ∈ H ∧ G j y a ∧
      ∃ t ∈ T, R l (ZFSet.pair j y) t ∧ w = ZFSet.pair (ZFSet.pair t (ZFSet.pair j a)) l

/-- Read a cell at a fixed index. -/
theorem cell_iff (hl : l ∈ ZFSet.omega) (hj : j ∈ ZFSet.omega) (ha : a ∈ ZFSet.omega) :
    cell T Y H R G (ZFSet.pair l (ZFSet.pair j a)) v ↔
      ∃ y ∈ Y, ZFSet.pair j y ∈ H ∧ G j y a ∧ ∃ t ∈ T, R l (ZFSet.pair j y) t ∧
        v = ZFSet.pair (ZFSet.pair t (ZFSet.pair j a)) l := by
  constructor
  · rintro ⟨l', -, j', -, a', -, eq, hh⟩
    obtain ⟨rfl, heq⟩ := ZFSet.pair_inj.mp eq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact hh
  exact fun h ↦ ⟨l, hl, j, hj, a, ha, rfl, h⟩

/-- Each cell, viewed as a set of configurations, is measurable. -/
theorem cell_test (h : Base V X S) (hs : Sections V X) (hm : m ∈ ZFSet.omega)
    (hg : Numbering V Y H c G) (hr : ∀ l ∈ ZFSet.omega, ∀ p ∈ H, Test V X m (R l p))
    (hl : l ∈ ZFSet.omega) (hj : j ∈ ZFSet.omega) (ha : a ∈ ZFSet.omega) :
    Capture.Trace.Test S (tests V X S)
      (cell (tuples V X m) Y H R G (ZFSet.pair l (ZFSet.pair j a))) := by
  have ha' := h.algebra hs
  by_cases hex : ∃ y ∈ Y, ZFSet.pair j y ∈ H ∧ G j y a
  · obtain ⟨y, hy, hh, hga⟩ := hex
    have ht := h.lift_tuples hs hm (hr _ hl _ hh)
    have hls := ha'.toDomain.nat hl
    have hjs := ha'.toDomain.nat hj
    have has := ha'.toDomain.nat ha
    have hu : Capture.Trace.Unary S (tests V X S) fun w ↦ ∃ t ∈ S,
        t ∈ ZFSet.sep (R l (ZFSet.pair j y)) (tuples V X m) ∧
        w = ZFSet.pair (ZFSet.pair t (ZFSet.pair j a)) l := by trace_def ha'
    refine hu.test.of_iff fun w _ ↦ ?_
    rw [cell_iff hl hj ha]
    constructor
    · rintro ⟨t, -, ht', hw⟩
      obtain ⟨ht₁, ht₂⟩ := ZFSet.mem_sep.mp ht'
      exact ⟨y, hy, hh, hga, t, ht₁, ht₂, hw⟩
    rintro ⟨y', -, -, hga', t, ht₁, ht₂, hw⟩
    obtain rfl := hg.inj _ hj _ _ _ hga hga'
    exact ⟨t, h.tuples_sub hm ht₁, ZFSet.mem_sep.mpr ⟨ht₁, ht₂⟩, hw⟩
  have hf : Capture.Trace.Unary S (tests V X S) fun w ↦ w ≠ w := by trace_def ha'
  refine hf.test.of_iff fun w _ ↦ ?_
  rw [cell_iff hl hj ha]
  exact ⟨fun h ↦ (h rfl).elim, fun ⟨y, hy, hh, hg, _⟩ ↦ (hex ⟨y, hy, hh, hg⟩).elim⟩

end TopologyByExample.Forcing.CaptureLists

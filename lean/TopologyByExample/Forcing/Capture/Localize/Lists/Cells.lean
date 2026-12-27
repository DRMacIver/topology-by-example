/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Numbering
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Algebra
public import TopologyByExample.Forcing.Capture.Frame.Configurations.TupleTests

/-!
# Encoding tuple arrays as configuration tests

Number the letters in each finite alphabet. A joint test in the row
and tuple parameters then suffices for each coordinate and number,
even when the set of rows is uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLists

open TransitiveModel CaptureVertices CaptureTraces CaptureFrame
open PartitionForcing
open Capture.Trace (Alphabet Budget Numbering Large)
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X Y H S A B U J K L E F T m n p q r z t x y a b i j k l s u v : ZFSet.{u}}
  {R G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {c w d : ℕ → ℕ}

variable {D : ZFSet.{u}}

/-- An array of partial words whose letter tests are jointly measurable
in a tuple and a row from a fixed domain of configurations. -/
structure JointRows (V : Set ZFSet.{u}) [TransitiveModel V] (X S m D H : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The row domain belongs to the model. -/
  mem : D ∈ V
  /-- Rows can be used as configurations. -/
  sub : D ⊆ S
  /-- Letter membership is an internal predicate. -/
  defn : Definable3 V R
  /-- The graph at each letter is a configuration test. -/
  test : ∀ p ∈ H,
    ZFSet.pairSep (fun t l ↦ R l p t) (tuples V X m) D ∈ tests V X S
  /-- At most one letter is selected in each column of the row. -/
  unique : ∀ l ∈ D, ∀ t ∈ tuples V X m, ∀ j ∈ ZFSet.omega, ∀ x y,
    ZFSet.pair j x ∈ H → ZFSet.pair j y ∈ H →
    R l (ZFSet.pair j x) t → R l (ZFSet.pair j y) t → x = y

/-- The configuration coding a particular entry of a tuple array. -/
def cell (T D Y H : ZFSet.{u}) (R G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (z w : ZFSet.{u}) : Prop :=
  ∃ j ∈ ZFSet.omega, ∃ a ∈ ZFSet.omega, z = ZFSet.pair j a ∧
    ∃ y ∈ Y, ZFSet.pair j y ∈ H ∧ G j y a ∧ ∃ t ∈ T, ∃ l ∈ D,
      R l (ZFSet.pair j y) t ∧ w = ZFSet.pair (ZFSet.pair t z) l

/-- Read a cell at a fixed index. -/
theorem cell_iff (hj : j ∈ ZFSet.omega) (ha : a ∈ ZFSet.omega) :
    cell T D Y H R G (ZFSet.pair j a) v ↔
      ∃ y ∈ Y, ZFSet.pair j y ∈ H ∧ G j y a ∧ ∃ t ∈ T, ∃ l ∈ D, R l (ZFSet.pair j y) t ∧
        v = ZFSet.pair (ZFSet.pair t (ZFSet.pair j a)) l := by
  constructor
  · rintro ⟨j', -, a', -, eq, hh⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
    exact hh
  exact fun h ↦ ⟨j, hj, a, ha, rfl, h⟩

/-- Each cell, viewed as a set of configurations, is measurable. -/
theorem cell_test (h : Base V X S) (hs : Sections V X) (hm : m ∈ ZFSet.omega)
    (hg : Numbering V Y H c G) (hr : JointRows V X S m D H R)
    (hj : j ∈ ZFSet.omega) (ha : a ∈ ZFSet.omega) :
    Capture.Trace.Test S (tests V X S)
      (cell (tuples V X m) D Y H R G (ZFSet.pair j a)) := by
  have ha' := h.algebra hs
  by_cases hex : ∃ y ∈ Y, ZFSet.pair j y ∈ H ∧ G j y a
  · obtain ⟨y, hy, hh, hga⟩ := hex
    let Q := ZFSet.pairSep (fun t l ↦ R l (ZFSet.pair j y) t) (tuples V X m) D
    have ht : Q ∈ tests V X S := hr.test _ hh
    have hjs := ha'.toDomain.nat hj
    have has := ha'.toDomain.nat ha
    have hu : Capture.Trace.Unary S (tests V X S) fun w ↦ ∃ t ∈ S, ∃ l ∈ S,
        ZFSet.pair t l ∈ Q ∧
        w = ZFSet.pair (ZFSet.pair t (ZFSet.pair j a)) l := by trace_def ha'
    refine hu.test.of_iff fun w _ ↦ ?_
    rw [cell_iff hj ha]
    constructor
    · rintro ⟨t, -, l, -, ht', hw⟩
      obtain ⟨ht₁, hl, ht₂⟩ := pair_mem_pairSep.mp ht'
      exact ⟨y, hy, hh, hga, t, ht₁, l, hl, ht₂, hw⟩
    rintro ⟨y', -, -, hga', t, ht₁, l, hl, ht₂, hw⟩
    obtain rfl := hg.inj _ hj _ _ _ hga hga'
    exact ⟨t, h.tuples_sub hm ht₁, l, hr.sub hl,
      pair_mem_pairSep.mpr ⟨ht₁, hl, ht₂⟩, hw⟩
  have hf : Capture.Trace.Unary S (tests V X S) fun w ↦ w ≠ w := by trace_def ha'
  refine hf.test.of_iff fun w _ ↦ ?_
  rw [cell_iff hj ha]
  exact ⟨fun h ↦ (h rfl).elim, fun ⟨y, hy, hh, hg, _⟩ ↦ (hex ⟨y, hy, hh, hg⟩).elim⟩

end TopologyByExample.Forcing.CaptureLists

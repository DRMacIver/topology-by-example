/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Algebra
public import TopologyByExample.Forcing.Capture.Frame.Configurations.TupleTests
public import TopologyByExample.Forcing.Capture.Steps.Cone.Filter

/-!
# Countable quantifiers on jointly Borel cone predicates

The code of a binary test supplies a single ground definition of the
predicates under the quantifier. Each section is a test on cone letters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureFrame Filter
open Capture.Trace (Binary code row row_code)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X n S I i : ZFSet.{u}} {G : Set ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop} (C : PositiveCone V X n)
  (hg : IsGeneric C.poset G) (h : Base V X S) (hs : Sections V X)

include C h in
/-- Restriction to cone letters of a section at an old parameter. -/
theorem binary_test (hr : Binary S (tests V X S) R) (hi : i ∈ S) :
    Test V X n (R i) := by
  have hp : Capture.Trace.Unary S (tests V X S) (R i) := hr.app (.const hi) (.var 0)
  exact (h.read_tuples C.arity hp.test).of_iff fun _ hz ↦
    ZFSet.mem_sep.trans (and_iff_right (h.tuples_sub C.arity hz))

include hg h

/-- Inside the generic filter a countable existential has a fixed witness. -/
theorem eventually_ex_test (hi : I ∈ V) (hc : IsCountableIn V I) (hu : I ⊆ S)
    (hr : Binary S (tests V X S) R) :
    (∀ᶠ z in C.filter hg, ∃ i ∈ I, R i z) ↔ ∃ i ∈ I, ∀ᶠ z in C.filter hg, R i z := by
  have hc' := h.test_mem (A := code S R) hr.test
  have he i (hi : i ∈ I) z (hz : z ∈ tuples V X n) :
      row (code S R) i z ↔ R i z :=
    row_code h.domain (hu hi) (h.tuples_sub C.arity hz)
  have ht i (hi : i ∈ I) : Test V X n (row (code S R) i) :=
    (C.binary_test h hr (hu hi)).of_iff fun z hz ↦ (he _ hi _ hz).symm
  rw [← C.eventually_congr hg (R := fun z ↦ ∃ i ∈ I, row (code S R) i z)
      (fun z hz ↦ exists_congr fun i ↦ and_congr_right fun hi ↦ he i hi z hz),
    C.eventually_ex hg hi hc (by unfold row; zfdef) ht]
  exact exists_congr fun i ↦ and_congr_right fun hi ↦ C.eventually_congr hg (he i hi)

include hs in
/-- Simultaneous truth of a countable family presented by one test. -/
theorem eventually_all_test (hi : I ∈ tests V X S) (hc : IsCountableIn V I)
    (hr : Binary S (tests V X S) R) :
    (∀ᶠ z in C.filter hg, ∀ i ∈ I, R i z) ↔ ∀ i ∈ I, ∀ᶠ z in C.filter hg, R i z := by
  let a := h.algebra hs
  have hp : Binary S (tests V X S) fun _ z ↦ ∃ i ∈ I, ¬ R i z := by trace_def a [hr]
  have hn : Binary S (tests V X S) fun i z ↦ ¬ R i z := by trace_def a [hr]
  have he := C.eventually_not hg (C.binary_test h hp a.empty)
  rw [C.eventually_ex_test hg h (h.test_mem hi) hc (h.test_sub hi) hn] at he
  simp only [not_exists, not_and, not_not] at he
  rw [he]
  exact forall_congr' fun i ↦ forall_congr' fun hi' ↦ by
    rw [C.eventually_not hg (C.binary_test h hr (h.test_sub hi hi')), not_not]

end TopologyByExample.Forcing.PositiveCone

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Letters.ConfigurationReading
public import TopologyByExample.Forcing.Capture.Signs.Letters.OracleTransfer
public import TopologyByExample.Forcing.Capture.Signs.Tests.Grading

/-!
# Reading arrays of probes on a positive cone

Put the cone letter next to the configuration parameter. Each probe in
the generic extension is approximated by the resulting joint probe array
in the sense of all arithmetic tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureFrame CaptureSmall CaptureSmall.Language
open CaptureSmall.Program CaptureSmall.Walsh CaptureEvents Filter
open Capture.Trace (Frame Stored Binary Ternary Read code row row_code binary_row unpack
  unpack_pair)

variable {M : CTM.{u}} {X n S E e t : ZFSet.{u}} {C : PositiveCone M.carrier X n}

/-- The individual comparisons of the numerical input are read from one table. -/
def ExamReading (C : PositiveCone M.carrier X n) (S E e : ZFSet.{u}) :=
  ∀ t ∈ S, ∀ y ∈ S, ∀ x : C.poset.Generics,
    ∀ᶠ z in C.filter x.property, row e (ZFSet.pair t z) y ↔ row (eval S E x.val) t y

/-- A jointly Borel array of names of probes has a single reading. -/
theorem read_exam (C : PositiveCone M.carrier X n) (h : Base M.carrier X S)
    (hs : Sections M.carrier X) (hc : TraceCCC M.carrier X)
    (he : Named C.poset S (tests M.carrier X S) E) :
    ∃ e ∈ tests M.carrier X S, C.ExamReading S E e := by
  obtain ⟨g, hg, hr⟩ := C.read_config h hs hc he
  let R w y := row g (ZFSet.pair (unpack w).1 y) (unpack w).2
  have a := h.algebra hs
  have hb : Binary S (tests M.carrier X S) R := by unfold R; trace_def a [binary_row a hg]
  refine ⟨code S R, hb.test, fun t ht y hy x ↦ ?_⟩
  have hv := hr _ (a.pair ht hy) x
  rw [← he.toCode.eval_iff] at hv
  have hh : ∀ᶠ z in C.filter x.property, row g (ZFSet.pair t y) z ↔ row (eval S E x.val) t y := by
    by_cases hh : row (eval S E x.val) t y
    · exact (hv.mp hh).mono fun _ he ↦ iff_of_true he hh
    have hn := (C.eventually_not x.property (C.row_test h hs hg (a.pair ht hy))).mpr
      (mt hv.mpr hh)
    exact hn.mono fun _ he ↦ iff_of_false he hh
  filter_upwards [C.eventually_tuple x.property, hh] with z hz he
  rw [row_code h.domain (a.pair ht (h.tuples_sub C.arity hz)) hy]
  simpa only [R, unpack_pair] using he

private def bits (e t : ZFSet.{u}) := oracle (input e t ∅ t ∅)

private theorem bits_apply (e t i : ZFSet.{u}) :
    bits e t i = Program.bit ((unpack i).1 = ∅ ∧ row e t (unpack i).2) := by
  simp [bits, oracle, signal, input, Program.positive]

variable {F : Frame M.carrier S X (tests M.carrier X S)}

private theorem bits_visible (he : e ∈ tests M.carrier X S) (ht : t ∈ S) :
    (language F).Visible fun z ↦ bits e (ZFSet.pair t z) := by
  let m := language F
  refine ⟨fun _ _ ↦ total m _, ?_⟩
  let P z i := (unpack i).1 = ∅ ∧ row e (ZFSet.pair t z) (unpack i).2
  have ha := m.alg
  have hK := m.known
  have ht' : t ∈ m.space := ht
  have hp : Binary m.space m.tests P := by unfold P; trace_def ha [binary_row ha he]
  have hh : Ternary m.space m.tests fun z i y ↦ i ∈ m.objects ∧
      ((P z i ∧ y = ∅) ∨ (¬ P z i ∧ y = zfNat 1)) := by
    have hz := ha.nat (zfNat_mem_omega 1)
    trace_def ha [hp]
  refine Read.of_iff ha.toDomain hh fun ρ _ ↦ and_congr_right fun _ ↦ ?_
  rw [bits_apply]
  unfold P Program.bit
  rw [show zfNat.{u} 1 = insert ∅ ∅ from rfl]
  split <;> grind

/-- The generic reading is correct for any arithmetic test on the probe array. -/
theorem ExamReading.arith (hr : C.ExamReading S E e)
    (h : Base M.carrier X S) (hs : Stored M.carrier S (tests M.carrier X S))
    (he : e ∈ tests M.carrier X S) (ht : t ∈ S) (x : C.poset.Generics)
    {P : Exam ℕ → Prop}
    (hp : (language F).Arith fun _ f (_ : ℕ) ↦ P ((language F).realAt f 0)) :
    (∀ᶠ z in C.filter x.property, P (exam e (ZFSet.pair t z))) ↔ P (exam (eval S E x.val) t) := by
  let m := language F
  let b := bits (eval S E x.val) t
  have hb : m.Total b := total m _
  have hh i (hi : i ∈ m.objects) :
      ∀ᶠ z in C.filter x.property, bits e (ZFSet.pair t z) i = b i := by
    filter_upwards [hr _ ht _ (m.sub (m.domain.projections hi).2) x] with z hz
    unfold b
    rw [bits_apply, bits_apply, hz]
  have hf := C.eventually_arith x.property h hs (bits_visible (F := F) he ht) hb hh
    (P := fun f (_ : ℕ) ↦ P (m.realAt f 0)) hp 0
  have hh' (d i : ZFSet.{u}) : m.realAt (bits d i) 0 = exam d i := exam_read m d i ∅ ∅
  exact (Filter.eventually_congr (Eventually.of_forall fun z ↦
    iff_of_eq (congrArg P (hh' e (ZFSet.pair t z)).symm))).trans
      (hf.trans (iff_of_eq (congrArg P (hh' (eval S E x.val) t))))

end TopologyByExample.Forcing.PositiveCone

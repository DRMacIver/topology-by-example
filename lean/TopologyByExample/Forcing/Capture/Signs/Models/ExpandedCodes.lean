/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Models.CutEvents
public import TopologyByExample.Forcing.Capture.Signs.Models.ExamCodes
public import TopologyByExample.Forcing.Capture.Iteration.Pure.AugmentedFamily

/-!
# Expanding an exam at all significant variables

First apply the selection of variables to the entire family at the
upper cut. This supplies open codes for the full raw list and for
all the required rational coefficient comparisons.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Capture.Trace CaptureEvents CaptureFrame CaptureTraces
open ForcingPoset Germ Program Language Walsh CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {j f : ZFSet.{u}}
  {J : C.Iter f j} {P : ForcingPoset M.carrier} {X S T A F U V t : ZFSet.{u}} {r : ℕ}

/-- The polynomial sequence in the designated row, as a function of the generic point. -/
def examRow (P : ForcingPoset M.carrier) (S F t : ZFSet.{u}) (r : ℕ) (y : P.Generics) :=
  matrix (exam (eval S F y.val) t) r

/-- Include the significant variables from every column of a given row. -/
theorem ExamCodes.expand (h : ExamCodes J.augmented X S T A F) (b : Base M.carrier X S)
    (hs : Sections M.carrier X) (hc : Stored M.carrier S (tests M.carrier X S)) (r : ℕ) :
    ∃ U V, Changed J.augmented S (tests M.carrier X S) chooseHeavy r A F U V := by
  let m := language (b.frame hs)
  let := numerical (b.frame hs) hc
  obtain ⟨a, k, hk, he⟩ := compile_heavy (b.frame hs) hc
  exact he.at_index (m := m) known_heavy hc hk J.augmentedFamily (insert_mem J.mem J.mem)
    (ZFSet.mem_insert j j) h.labels.code.mem h.table.mem r

/-- One open code computes the comparisons at all rational arguments. -/
theorem ExamCodes.comparisons (h : ExamCodes P X S T A F) (b : Base M.carrier X S)
    (hs : Sections M.carrier X)
    (hsec : ∀ y : P.Generics, Sections (M.extend _ y.property).carrier X)
    (hc : Changed P S (tests M.carrier X S) chooseHeavy r A F U V) (ht : t ∈ S)
    (n : ℕ) (s : Finset ℕ) :
    CutEvents P S V (fun q ↦ ZFSet.pair t (entry (r, n, s) q))
      (fun y ↦ examRow P S F t r y n (s.image (selectVar id (examRow P S F t r y)))) := by
  let m := language (b.frame hs)
  exact ⟨hc.coefficients, fun q ↦ b.domain.pair ht (m.arg ((r, n, s), q)), fun y q ↦
    hc.coefficients.eval_iff.symm.trans
      ((hc.result b hs hsec h.labels h.table y).compare t ht r n s q)⟩

end TopologyByExample.Forcing.CaptureSmall

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Letters.JointMove
public import TopologyByExample.Forcing.Capture.Signs.Letters.FixedBasis
public import TopologyByExample.Forcing.Capture.Signs.Letters.ArithmeticQuantifier

/-!
# Reading a generic change of basis

Each coordinate of the map into the old basis stabilizes on a condition.
Simultaneous injectivity is a countable arithmetic test, so it too holds on
a condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone.FixedBasis

open TransitiveModel CaptureTraces CaptureFrame CaptureSmall CaptureSmall.Germ
open CaptureSmall.Language CaptureEvents Filter
open Capture.Trace (Stored unpack)

variable {M : CTM.{u}} {X n S T A t : ZFSet.{u}} {C : PositiveCone M.carrier X n}
  (B : C.FixedBasis S T A) (h : Base M.carrier X S) (hs : Sections M.carrier X)
  (ha : Stored M.carrier S (tests M.carrier X S)) (ht : t ∈ S) (x : C.poset.Generics)
  (hi : Function.Injective (seq (eval S A x.val) t))

include h hs ha ht hi

/-- All positions in a generic input list are represented without repetition. -/
theorem eventually_injective :
    ∀ᶠ z in C.filter x.property, Function.Injective (jointSlots B.v B.f t z) := by
  let m := language (h.frame hs)
  let P t z (p : ℕ × ℕ) := jointSlots B.v B.f t z p.1 = jointSlots B.v B.f t z p.2 → p.1 = p.2
  have hp : m.Arith fun w _ ↦ P (unpack w).1 (unpack w).2 := by
    have hb := jointSlots_code (m := m) B.basis B.array
    exact (Arith.eq (hb.pull Simple.id.fst) (hb.pull Simple.id.snd)).imp
      (Arith.eq Simple.id.fst.fn Simple.id.snd.fn)
  suffices hh : ∀ᶠ z in C.filter x.property, ∀ p, P t z p from
    hh.mono fun _ hz i j ↦ hz (i, j)
  refine C.eventually_arith_all x.property h hs ha (P := P) hp ht fun p ↦ ?_
  filter_upwards [B.reads t ht p.1 x, B.reads t ht p.2 x] with z h₁ h₂
  unfold P jointSlots
  rw [h₁, h₂]
  intro he
  exact hi ((seq_slot (B.lists t ht p.1 x)).symm.trans
    ((congrArg (seq B.v t) he).trans (seq_slot (B.lists t ht p.2 x))))

/-- At each position, the embedding eventually gives the actual label. -/
theorem eventually_move (i : ℕ) :
    ∀ᶠ z in C.filter x.property,
      seq B.v t (jointMove B.v B.f t z i) = seq (eval S A x.val) t i := by
  filter_upwards [B.eventually_injective h hs ha ht x hi, B.reads t ht i x] with z hz hv
  rw [jointMove, embed, dite_eq_left hz]
  exact (seq_slot (show atLetter B.f (joinArg t i) z ∈ Set.range (seq B.v t)
    from hv.symm ▸ B.lists _ ht i x)).trans hv

end TopologyByExample.Forcing.PositiveCone.FixedBasis

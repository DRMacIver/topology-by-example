/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Letters.ConfigurationQuantifiers
public import TopologyByExample.Forcing.Capture.Signs.Projections.AlphabetLimits

/-!
# Simultaneous arithmetic tests on cone letters

When the dependence on an index is arithmetic, generic eventuality
commutes with quantification over its type of codes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureFrame CaptureSmall CaptureSmall.Language Filter
open Capture.Trace (Binary Frame Stored unpack)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X n S t : ZFSet.{u}} {G : Set ZFSet.{u}}
  {F : Frame V S X (tests V X S)}

/-- Simultaneous decisions for a family with a joint arithmetic description. -/
theorem eventually_arith_all (C : PositiveCone V X n) (hg : IsGeneric C.poset G)
    (h : Base V X S) (hs : Sections V X) (ha : Stored V S (tests V X S))
    {α : Type*} [Codec (language F) α] {P : ZFSet.{u} → ZFSet.{u} → α → Prop}
    (hp : (language F).Arith fun w _ ↦ P (unpack w).1 (unpack w).2)
    (ht : t ∈ S) (he : ∀ a, ∀ᶠ z in C.filter hg, P t z a) :
    ∀ᶠ z in C.filter hg, ∀ a, P t z a := by
  let m := language F
  obtain ⟨Q, hq, hv⟩ := Arith.bundle_pair (P := P) hp
  let R i z := (∃ a : α, m.write a = i) → Q (ZFSet.pair t i) z
  have ht' : t ∈ m.space := ht
  have hr : Binary m.space m.tests R := by
    unfold R
    trace_def m.alg [m.encoded α, hq]
  have hh : ∀ᶠ z in C.filter hg, ∀ i ∈ m.objects, R i z := by
    refine (C.eventually_all_test hg h hs m.known (Core.countable F ha) hr).mpr fun i _ ↦ ?_
    by_cases hh : ∃ a : α, m.write a = i
    · obtain ⟨a, rfl⟩ := hh
      filter_upwards [C.eventually_tuple hg, he a] with z hz hp
      exact fun _ ↦ (hv _ ht a _ (h.tuples_sub C.arity hz)).mpr hp
    exact Eventually.of_forall fun _ ho ↦ (hh ho).elim
  filter_upwards [C.eventually_tuple hg, hh] with z hz hh a
  exact (hv _ ht a _ (h.tuples_sub C.arity hz)).mp (hh _ (m.written a) ⟨a, rfl⟩)

end TopologyByExample.Forcing.PositiveCone

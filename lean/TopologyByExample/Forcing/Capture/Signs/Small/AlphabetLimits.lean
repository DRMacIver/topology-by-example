/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Decisions

/-!
# Arithmetic limits over a configuration alphabet

The letters can be any configurations. Joint tests are applied to
pairs of a parameter and a letter. To eliminate the letter, group the
parameter together with the finite arithmetic argument and use the
measurability of limits of binary tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Capture.Trace Filter

namespace Language

/-- A filter deciding tests with measurable limits. -/
structure Decides (m : Language.{u}) (D : Filter ZFSet.{u}) : Prop where
  /-- The letters are configurations. -/
  points : ∀ᶠ z in D, z ∈ m.space
  /-- Every unary test has a decision on a filter member. -/
  decide : ∀ Q, Unary m.space m.tests Q → (∀ᶠ z in D, Q z) ∨ ∀ᶠ z in D, ¬ Q z
  /-- Binary tests have measurable limits. -/
  limits : ∀ R, Binary m.space m.tests R →
    Unary m.space m.tests fun t ↦ ∀ᶠ z in D, R t z

variable {m : Language.{u}} {D : Filter ZFSet.{u}} {α : Type*} [Codec m α]
  {P : ZFSet.{u} → ZFSet.{u} → α → Prop}

/-- Use an arithmetic answer on the first component of a pair of configurations. -/
theorem Arith.first {Q : ZFSet.{u} → α → Prop} (h : m.Arith fun t _ ↦ Q t) :
    m.Arith fun t _ ↦ Q (unpack t).1 := by
  obtain ⟨R, hr, he⟩ := h.eval m.blank
  exact Arith.start (R := fun w x ↦ R (unpack w).1 x)
    (hr.app (.left (.var 0)) (.var 1)) fun w hw ↦ he _ (m.alg.projections hw).1

/-- Bundle the two parameters other than the letter into the first argument of a test. -/
theorem Arith.bundle_pair (h : m.Arith fun w _ ↦ P (unpack w).1 (unpack w).2) :
    ∃ Q, Binary m.space m.tests Q ∧ ∀ t ∈ m.space, ∀ a, ∀ z ∈ m.space,
      Q (ZFSet.pair t (m.write a)) z ↔ P t z a := by
  obtain ⟨R, hr, he⟩ := h.eval m.blank
  let Q x z := R (ZFSet.pair (unpack x).1 z) (unpack x).2
  have hq : Binary m.space m.tests Q := by unfold Q; trace_def m.alg [hr]
  refine ⟨Q, hq, fun t ht a z hz ↦ ?_⟩
  simpa only [Q, unpack_pair] using he _ (m.alg.pair ht hz) a

/-- A fixed instance of the arithmetic test receives a decision. -/
theorem Decides.at_arg (hd : m.Decides D)
    (h : m.Arith fun w _ ↦ P (unpack w).1 (unpack w).2) {t} (ht : t ∈ m.space) (a : α) :
    (∀ᶠ z in D, P t z a) ∨ ∀ᶠ z in D, ¬ P t z a := by
  obtain ⟨Q, hq, he⟩ := Arith.bundle_pair (P := P) h
  have hh : Unary m.space m.tests (Q (ZFSet.pair t (m.write a))) :=
    hq.app (.const (m.alg.pair ht (m.arg a))) (.var 0)
  exact (hd.decide _ hh).imp
    (fun hy ↦ (hy.and hd.points).mono fun _ h ↦ (he t ht a _ h.2).mp h.1)
    (fun hn ↦ (hn.and hd.points).mono fun _ h ↦ mt (he t ht a _ h.2).mpr h.1)

/-- The set of affirmative answers is arithmetic in the remaining arguments. -/
theorem Decides.eventual (hd : m.Decides D)
    (h : m.Arith fun w _ ↦ P (unpack w).1 (unpack w).2) :
    m.Arith fun t _ a ↦ ∀ᶠ z in D, P t z a := by
  obtain ⟨Q, hq, he⟩ := Arith.bundle_pair (P := P) h
  refine Arith.start (R := fun t x ↦ ∀ᶠ z in D, Q (ZFSet.pair t x) z)
    ((hd.limits _ hq).app (.pair (.var 0) (.var 1))) fun t ht a ↦ ?_
  exact eventually_congr (hd.points.mono (he t ht a))

end Language

/-- A measurable ultrafilter on the naturals decides configuration tests. -/
theorem Germ.decisions {m : Language.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]
    {U : ZFSet.{u}} (hs : Stored V m.space m.tests) (hu : CaptureGuides.Ultra V U)
    (hm : Measurable m.space m.tests U) : m.Decides (letters hu) where
  points := (natural hu).mono fun _ hl ↦ m.alg.nat hl
  decide Q hq := by
    have he := trans hs.tests hq.test
    have hv := TransitiveModel.inter_mem he omega_mem
    have hh (z) (hz : z ∈ ZFSet.omega) :
        z ∈ ZFSet.sep Q m.space ∩ ZFSet.omega ↔ Q z := by
      rw [ZFSet.mem_inter, and_iff_left hz, ZFSet.mem_sep, and_iff_right (m.alg.nat hz)]
    refine (decides hu hv (fun _ h ↦ (ZFSet.mem_inter.mp h).2)).imp ?_ ?_
    · exact fun h ↦ (h.and (natural hu)).mono fun _ hp ↦ (hh _ hp.2).mp hp.1
    exact fun h ↦ (h.and (natural hu)).mono fun _ hp ↦ mt (hh _ hp.2).mpr hp.1
  limits := hm

end TopologyByExample.Forcing.CaptureSmall

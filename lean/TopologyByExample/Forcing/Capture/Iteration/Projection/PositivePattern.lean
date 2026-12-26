/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Locate.ReadProjection
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Agreement
public import TopologyByExample.Forcing.Capture.Frame.Rank.Thin

/-!
# Patterns preserving positivity of a test

A pattern preserves positivity when every compatible pattern admits
witnesses to the test off any prescribed countable set of vertices.
The definition only quantifies over old sets. In particular, an internal
sequence of tests admits an internal choice of witnessing patterns.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureLocate CaptureRank

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i δ f X m T E F u v p x : ZFSet.{u}} {I : C.Iter f i} {K : C.Iter f δ}

/-- Some condition agreeing with the given pattern forces the test. -/
def Realizes (K : C.Iter f δ) (E v x : ZFSet.{u}) : Prop :=
  ∃ p ∈ K.poset.P, Agree (guide p C.indices) v ∧ CaptureEvents.Forces K.poset E p x

/-- Possible witnesses at a pattern are definable uniformly in the test. -/
theorem def_realizes (K : C.Iter f δ) : Definable3 M.carrier (Realizes K) := by
  have hp := K.poset.P_mem
  unfold Realizes
  zfdef [guideOn_def C.indices_mem, guideOn_internal C.indices_mem, agree_def (V := M.carrier),
    def_forces K.poset]

/-- Every pattern compatible with this one admits a positive set of possible witnesses. -/
def PositiveOn (K : C.Iter f δ) (X m E u : ZFSet.{u}) : Prop :=
  ∀ v ∈ CapturePatterns.patterns M.carrier C.κ C.B wide, Agree u v →
    ¬ Thin M.carrier X m (Realizes K E v)

/-- Thinness of possible witnesses is first-order. -/
theorem def_thin_at (K : C.Iter f δ) (hx : X ∈ M.carrier) (hm : m ∈ M.carrier) :
    Definable2 M.carrier fun E v ↦ Thin M.carrier X m (Realizes K E v) := by
  have ht := tuples_mem _ hx _ hm
  unfold CaptureRank.Thin
  zfdef [definable1_isCountableIn, definable_distinct, definable_avoids, def_realizes K]

/-- The relation for choosing a pattern for each positive test. -/
theorem def_positiveOn (K : C.Iter f δ) (hx : X ∈ M.carrier) (hm : m ∈ M.carrier) :
    Definable2 M.carrier (PositiveOn K X m) := by
  have hp := CapturePatterns.patterns_mem C.sys.coords C.sys.mem wide
  unfold PositiveOn
  zfdef [agree_def (V := M.carrier), def_thin_at K hx hm]

/-- Every Borel test with positive possibilities has a pattern preserving positivity. -/
def Descends (K : C.Iter f δ) (X : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∀ E, Borel K.poset X m E →
    ¬ Thin M.carrier X m (Realizes K E ∅) →
      ∃ u ∈ (C.sys.poset K.mem).P, PositiveOn K X m E u

/-- At the empty cut all guides are empty. -/
theorem descends_zero (I : C.Iter f ∅) (X : ZFSet.{u}) : Descends I X := by
  intro m _ E _ hn
  refine ⟨_, (C.sys.poset I.mem).one_mem_P, fun v _ _ ht ↦ hn ?_⟩
  obtain ⟨D, hd, hs, hc, hh⟩ := ht
  refine ⟨_, hd, hs, hc, fun t ht he ha h ↦ hh t ht he ha ?_⟩
  obtain ⟨p, hp, -, hf⟩ := h
  refine ⟨p, hp, ?_, hf⟩
  have hv := I.mem_iff.mp hp
  intro k a b hk _
  have hm : k ∈ dom (guide p C.indices) := mem_dom.mpr ⟨_, hk⟩
  rw [hv.dom_eq] at hm
  exact (ZFSet.notMem_empty _ (hv.bound hm)).elim

/-- On a suffix reading the projection, all matching witnesses give possible answers
to the old test. -/
theorem Realizes.read (h : Realizes K E v x)
    (ht : T ∈ M.carrier) (he : Code K.poset T E) (hx : x ∈ T)
    (hv : v ∈ (C.sys.tail I.mem).P)
    (hr : Reads I.poset (C.sys.tail I.mem) T (projected K i T E) F v) :
    Realizes I F ∅ x := by
  obtain ⟨p, hp, ha, hf⟩ := h
  exact ⟨_, I.mem_iff.mpr ((K.mem_iff.mp hp).cut I.mem), agree_empty.symm,
    hr.cut ht he hx hv hp ha hf⟩

end TopologyByExample.Forcing.CaptureProjection

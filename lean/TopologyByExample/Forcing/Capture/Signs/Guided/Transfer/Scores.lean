/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.ValueEvent
public import TopologyByExample.Forcing.Capture.Iteration.Pure.AugmentedFamily
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.BoundInduction

/-!
# Uniform comparison codes for scores along an iteration

A pair of internal arrays specifies a basis and an exam at each cut.
Fixing a parameter, a row and a sign set defines scores on all the
augmented orders. Comparisons of each score with rational bounds have
uniform codes, without any assumption on the validity of the rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Program

open TransitiveModel Capture.Trace Language Walsh CaptureIteration CaptureIteration.Plan

/-- Data for interpreting one row at each cut. -/
structure RowData (M : CTM.{u}) where
  /-- Parameter space. -/
  space : ZFSet.{u}
  /-- The array of basis codes, indexed by the cuts. -/
  bases : ZFSet.{u}
  /-- The array of exam codes, indexed by the cuts. -/
  exams : ZFSet.{u}
  /-- Parameter at which to interpret both arrays. -/
  param : ZFSet.{u}
  /-- Row of the exam. -/
  row : ℕ
  space_mem : space ∈ M.carrier
  bases_mem : bases ∈ M.carrier
  exams_mem : exams ∈ M.carrier
  param_mem : param ∈ M.carrier

open Classical in
/-- The signs on a labelled alphabet, specified by a set of positive answers. -/
def assignment (Z z : ZFSet.{u}) : Bool := decide (z ∈ Z)

theorem signs_eq (Z v t : ZFSet.{u}) : signs Z v t = assignment Z ∘ Germ.seq v t := rfl

namespace RowData

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i δ f Z : ZFSet.{u}} {m : Language.{u}} [Numerical m] (T : RowData M)

/-- The interpreted array of variables. -/
def basisAt (I : C.Iter f i) (x : I.augmented.Generics) :=
  CaptureEvents.eval T.space (apply T.bases i) x.val

/-- The interpreted table of tests. -/
def examAt (I : C.Iter f i) (x : I.augmented.Generics) :=
  CaptureEvents.eval T.space (apply T.exams i) x.val

/-- The sequence of columns of the designated row. -/
def tests (I : C.Iter f i) (x : I.augmented.Generics) : ℕ → Series ℕ :=
  matrix (exam (T.examAt I x) T.param) T.row

/-- The value at the prescribed signs in one column, as a field over all cuts. -/
def scores (Z : ZFSet.{u}) (n : ℕ) : Values C f :=
  fun {_} I x ↦ score (T.basisAt I x) (T.examAt I x) T.param Z T.row n

theorem dense (K : C.Iter f δ) (hs : Stored M.carrier m.space m.tests) (hZ : Z ∈ M.carrier)
    (n : ℕ) : DenseBounds K (T.scores Z n) := by
  intro b c h
  obtain ⟨q, hq, hq'⟩ := between.mp h
  obtain ⟨E, hm, hd, he⟩ := score_events K.augmentedFamily (insert_mem K.mem K.mem)
    hs T.space_mem T.bases_mem T.exams_mem T.param_mem hZ T.row n q
  have hi {i} (I : C.Iter f i) (h : i ⊆ δ) : i ∈ insert δ δ :=
    ZFSet.mem_insert_iff.mpr (I.ord.eq_or_mem_of_subset K.ord h)
  exact ⟨_, hq, hq', ⟨⟨E, hm, hd, fun I h ↦ (he _ (hi I h)).1,
    fun I h x ↦ (he _ (hi I h)).2 _ x.property⟩⟩⟩

end RowData

end TopologyByExample.Forcing.CaptureSmall.Program

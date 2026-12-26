/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Germs.CutDiagram
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Stabilize

/-!
# The empty parts of the chart as a family of Boolean events

Uniform coding of the graph gives uniform coding of its gaps. Restrict
to the cuts at or above a starting point in the diagram. The comparison
of generated labels now implies propagation between every two cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureEvents Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {o i j k l f δ Y E A : ZFSet.{u}} {K : C.Iter f δ}
  (L : LabelPlan K o Y E) {J : C.Iter f j} {a : Variable Y J}

/-- For a fixed input order, projection of graph codes is a definable operation. -/
theorem def_result (J : C.Iter f j) :
    Definable3 M.carrier fun B i A ↦ B = L.result i j A := by
  unfold Definable3
  exact L.def_layer.app (.var 0) (.const L.closure.mem) (.var 1) (.const J.mem) (.var 2)

/-- The Boolean complement of the domain at a given cut. -/
def missing (j A i : ZFSet.{u}) := C.neg f i {∅} (presence (L.result i j A))

theorem missing_mem (J : C.Iter f j) (ha : A ∈ M.carrier) :
    ∀ i ∈ M.carrier, L.missing j A i ∈ M.carrier :=
  fun _ hi ↦ C.neg_mem K.book hi (singleton_mem (empty_mem _))
    (presence_mem _ (L.layer_mem L.closure.mem hi J.mem ha))

theorem def_missing (J : C.Iter f j) (ha : A ∈ M.carrier) :
    Definable2 M.carrier fun B i ↦ B = L.missing j A i := by
  have hr : ∀ i ∈ M.carrier, ∀ A ∈ M.carrier, L.result i j A ∈ M.carrier :=
    fun _ hi _ h ↦ L.layer_mem L.closure.mem hi J.mem h
  unfold Definable2 missing
  exact (C.neg_def K.book).app (.var 0) (.var 1) (.const (singleton_mem (empty_mem _)))
    (.app1 def_presence presence_mem (.app2 (L.def_result J) hr (.var 1) (.const ha)))

/-- Restrict the gaps to cuts extending the chosen starting point. -/
def gaps (l j A i : ZFSet.{u}) := ZFSet.sep (fun _ ↦ l ⊆ i) (L.missing j A i)

theorem gaps_mem (J : C.Iter f j) (ha : A ∈ M.carrier) (_hl : l ∈ M.carrier) :
    ∀ i ∈ M.carrier, L.gaps l j A i ∈ M.carrier :=
  fun _ hi ↦ sep_mem_of_definable (by zfdef) (L.missing_mem J ha _ hi)

theorem def_gaps (J : C.Iter f j) (ha : A ∈ M.carrier) (hl : l ∈ M.carrier) :
    Definable2 M.carrier fun B i ↦ B = L.gaps l j A i := by
  refine CaptureTraces.definable_op₁ _ (L.gaps_mem J ha hl) ?_
  have h : Definable2 M.carrier fun z i ↦ z ∈ L.missing j A i ∧ l ⊆ i := by
    zfdef [L.def_missing J ha, L.missing_mem J ha]
  exact h.of_iff fun _ _ ↦ by simp only [gaps, ZFSet.mem_sep]

/-- Gaps as an internal family of one-column codes. -/
def events (J : C.Iter f j) (ha : A ∈ M.carrier) (hl : l ∈ M.carrier) : CutEvents J {∅} where
  atCut := L.gaps l j A
  mem := L.gaps_mem J ha hl
  defn := L.def_gaps J ha hl
  code i hi := by
    let I := J.stage i hi
    have h : Code I.augmented {∅} (L.missing j A i) := by
      rw [missing, I.neg_eq]
      exact opposite_code _ (singleton_mem (empty_mem _)) (L.code I J ha).presence.mem
    refine ⟨L.gaps_mem J ha hl _ I.mem, fun _ he ↦ h.sub (ZFSet.mem_sep.mp he).1, ?_⟩
    intro p q t e hp
    obtain ⟨hp, hh⟩ := ZFSet.mem_sep.mp hp
    exact ZFSet.mem_sep.mpr ⟨h.down e hp, hh⟩

theorem happens_gaps (J : C.Iter f j) (ha : A ∈ M.carrier)
    (I : C.Iter f i) (x : I.augmented.Generics) :
    Happens (L.gaps l j A i) x.val ∅ ↔ l ⊆ i ∧ ¬ ∃ t, Happens (L.result i j A) x.val t := by
  have h : Happens (L.missing j A i) x.val ∅ ↔ ¬ ∃ t, Happens (L.result i j A) x.val t := by
    rw [missing, I.neg_eq, happens_opposite (singleton_mem (empty_mem _))
      (L.code I J ha).presence x.property (ZFSet.mem_singleton.mpr rfl), happens_presence]
  rw [← h]
  constructor
  · rintro ⟨p, hp, h⟩
    exact ⟨(ZFSet.mem_sep.mp h).2, p, hp, (ZFSet.mem_sep.mp h).1⟩
  rintro ⟨hl, p, hp, h⟩
  exact ⟨p, hp, ZFSet.mem_sep.mpr ⟨h, hl⟩⟩

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

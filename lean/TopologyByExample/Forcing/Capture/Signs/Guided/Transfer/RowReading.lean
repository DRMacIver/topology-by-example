/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.ExamValue
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.Scores
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.SmallEvent

/-!
# Reading a bounded row at one cut

Use the named labels and coefficient cuts to obtain arbitrary polynomial
projections. Comparisons with finite rational approximations are read
directly from the exam code by the numerical language.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Program.RowData

open TransitiveModel Capture.Trace Language Walsh ForcingPoset CaptureEvents
open CaptureIteration CaptureIteration.Plan Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i f Y Z : ZFSet.{u}} {T : RowData M} {I : C.Iter f i}
  {m : Language.{u}} [Numerical m] {d : ℕ} {c ε : ℝ}

/-- Each cut has two event codes, one naming a basis into its alphabet. -/
structure BasisAt (T : RowData M) (I : C.Iter f i) (Y : ZFSet.{u}) : Prop where
  basis : CaptureEvents.Code I.augmented T.space (apply T.bases i)
  exam : CaptureEvents.Code I.augmented T.space (apply T.exams i)
  inj : ∀ x, Function.Injective (Germ.seq (T.basisAt I x) T.param)
  pool : ∀ x n, Germ.seq (T.basisAt I x) T.param n ∈ apply Y i

/-- The variables interpreted as an embedding of the positions. -/
def BasisAt.labels (h : T.BasisAt I Y) (x : I.augmented.Generics) : ℕ ↪ ZFSet.{u} :=
  ⟨_, h.inj x⟩

/-- A reading with uniform degree and cost bounds in the whole augmented order. -/
structure Reading (T : RowData M) (I : C.Iter f i) (Y : ZFSet.{u})
    (d : ℕ) (c : ℝ) : Prop extends T.BasisAt I Y where
  read : Walsh.Readings (apply Y i) toBasisAt.labels (T.tests I)
  weight : ∀ x n, Weight (T.tests I x n) d c

namespace Reading

variable (h : T.Reading I Y d c)

theorem score_eq (x : I.augmented.Generics) (n : ℕ) :
    T.scores Z n I x = value (T.tests I x n) (assignment Z ∘ h.labels x) := rfl

include h

/-- Read through any supplied map of germs. -/
theorem project {P : ForcingPoset M.carrier} {W : ZFSet.{u}}
    {a : BoundedLatticeHom I.augmented.completion P.completion}
    (A : GermMap a (apply Y i) W) (x : P.Generics) :
    ∃ u G, Nonempty (Projection A x h.labels (T.tests I) u G) :=
  h.read.exists_projection A x (fun n ↦ .of_forall fun y ↦ h.weight y n)

/-- Small oscillation with a represented predicate of the two readings. -/
theorem small (hs : Stored M.carrier m.space m.tests) (hy : apply Y i ∈ M.carrier)
    (x : I.augmented.Generics) (n : ℕ) (he : 0 < ε) :
    ∃ R : (ℕ ↪ ZFSet.{u}) → Series ℕ → Prop, R (h.labels x) (T.tests I x n) ∧
      (HasValue fun y ↦ R (h.labels y) (T.tests I y n)) ∧
      Oscillation (fun y ↦ carry (h.labels y) (T.tests I y n)) d ε
        (fun y ↦ R (h.labels y) (T.tests I y n)) := by
  refine h.read.small_event hy x n (fun y ↦ h.weight y n) he fun p q ↦ ?_
  refine (trim_value hs T.param_mem (h.exam.name T.space_mem) T.row n p q).of_iff ?_
  intro y
  rw [CaptureEvents.Code.eval_name]
  rfl

end Reading

end TopologyByExample.Forcing.CaptureSmall.Program.RowData

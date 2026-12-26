/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.RowStep
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.RowLimit

/-!
# Evaluation through mixed iterations

An estimate at the given one-step operations and support information
on readings at limits suffice for all the intervals between designated
cuts. A single matching condition can impose the same bound on any
collection of columns.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Capture.Trace CaptureIteration CaptureIteration.Plan CaptureEvents
open CaptureSmall CaptureSmall.Language

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j f δ o Y E s Z p w : ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f j} {K : C.Iter f δ}
  {L : LabelPlan K o Y E} {D : ZFSet.{u} → Prop} {d : ℕ} {c : ℝ}
  {m : Language.{u}} [Numerical m]

/-- A full assignment and the answers of a label plan supply the intervals. -/
theorem CaptureIteration.Plan.LabelPlan.scope (L : LabelPlan K o Y E) (hs : C.Pattern ∅ s)
    (ho : ∀ i, D i → o ⊆ i) (hp : ∀ i k, D i → D (insert k k) → i ⊆ k → D k) :
    TransferScope K s D where
  mixing := L.mixing
  pred := hp
  segment I J hi _ h he := ⟨h, hs.tail (empty_mem _) I.mem (ZFSet.empty_subset _),
    L.sound.cut he, L.answers I J (ho _ hi) h he⟩

namespace CaptureSmall.Program.RowData.Projected

variable {T : RowData M} (B : T.Projected L D d c) (P : TransferScope K s D)

/-- Scores respect every upper bound under pure projection. -/
theorem upper (hs : Stored M.carrier m.space m.tests) (hz : Z ∈ M.carrier)
    (hstep : B.StepEstimate P Z) (hc : T.Covered K s D)
    (hi : D i) (hj : D j) (h : i ⊆ j) (he : j ⊆ δ) (n : ℕ) (b : ℝ) :
    (P.segment I J hi hj h he).Upper (T.scores Z n I) (T.scores Z n J) b :=
  TransferScope.upper (P := P) (T.dense K hs hz n) (steps (B := B) (P := P) hstep n)
    (B.settles P hs hc n) hi hj h he b

/-- A matching product condition imposing a bound on an upper column
imposes that bound at the assigned lower point. -/
theorem of_condition (hs : Stored M.carrier m.space m.tests) (hz : Z ∈ M.carrier)
    (hstep : B.StepEstimate P Z) (hc : T.Covered K s D)
    (hi : D i) (hj : D j) (h : i ⊆ j) (he : j ⊆ δ)
    (x : I.poset.Generics) (hp : p ∈ J.poset.P) (hx : restrict p i ∈ x.val)
    (hm : Matches i j s p C.indices) (hw : w ∈ (C.sys.tail J.mem).P) (hws : w ⊆ s)
    (n : ℕ) (b : ℝ) (hbound : ∀ y : J.augmented.Generics, ZFSet.pair p w ∈ y.val →
      T.scores Z n J y ≤ b) :
    T.scores Z n I ((P.segment I J hi hj h he).point x) ≤ b := by
  let a := P.segment I J hi hj h he
  by_contra! hn
  obtain ⟨q, hq, hq', ⟨F⟩⟩ := T.dense K hs hz n _ _ hn
  refine hq'.not_ge (B.upper P hs hz hstep hc hi hj h he n q x
    ((F.eventually_iff a he x).mpr ⟨p, hp, hx, hm, w, hw, hws, ?_⟩))
  exact (CaptureEvents.forces_iff (F.code J he) (empty_mem _)).mpr
    fun G hg hG ↦ (F.read J he ⟨G, hg⟩).mpr ((hbound ⟨_, hg⟩ hG).trans hq.le)

end CaptureSmall.Program.RowData.Projected

end TopologyByExample.Forcing

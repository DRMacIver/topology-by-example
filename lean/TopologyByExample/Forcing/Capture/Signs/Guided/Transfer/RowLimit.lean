/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.RowProjection
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.AtCuts

/-!
# Settling the score at a limit

Fix a sequence of cuts covering the supports of the basis and exam
at the prescribed pattern. For each final generic find a represented
event of small oscillation. At some cut that event holds on the pure
filter. Thus any upper bound passes through that cut up to the desired
margin, even at signs external to the elementary model of the readings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Program.RowData

open TransitiveModel Capture.Trace Language Walsh ForcingPoset CaptureProjection
open CaptureIteration CaptureIteration.Plan Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j f δ o Y E s Z x : ZFSet.{u}} {T : RowData M} {K : C.Iter f δ} {J : C.Iter f j}
  {L : LabelPlan K o Y E} {D : ZFSet.{u} → Prop} {d : ℕ} {c : ℝ}
  {m : Language.{u}} [Numerical m]

/-- A sequence of cuts suffices to read both input arrays at the assigned pattern. -/
structure CoveredAt (T : RowData M) (J : C.Iter f j) (x : ZFSet.{u})
    (hs : C.Pattern j s) (hc : C.Sound f j) : Prop where
  basis : Determines J x fun a ↦ T.basisAt J (hs.point hc a)
  exam : Determines J x fun a ↦ T.examAt J (hs.point hc a)

/-- At each limit there are enough designated cuts to cover both arrays. -/
def Covered (T : RowData M) (_K : C.Iter f δ) (s : ZFSet.{u}) (D : ZFSet.{u} → Prop) :=
  ∀ {i j} (J : C.Iter f j), D i → D j → i ∈ j → j ⊆ δ →
    (∀ k ∈ j, insert k k ∈ j) → ∀ (hs : C.Pattern j s) (hc : C.Sound f j),
    ∃ x, Cuts M.carrier i j x ∧ (∀ n ∈ ZFSet.omega, D (apply x n)) ∧ T.CoveredAt J x hs hc

/-- Any predicate of the labels and a column of the exam is also determined. -/
theorem CoveredAt.test {hs : C.Pattern j s} {hc : C.Sound f j} (h : T.CoveredAt J x hs hc)
    (r : T.BasisAt J Y) (n : ℕ) (R : (ℕ ↪ ZFSet.{u}) → Series ℕ → Prop) :
    Determines J x fun y ↦ R (r.labels (hs.point hc y)) (T.tests J (hs.point hc y) n) := by
  intro l hl hx a b hab
  have he : r.labels (hs.point hc a) = r.labels (hs.point hc b) :=
    Function.Embedding.ext fun k ↦ congrArg (fun w ↦ Germ.seq w T.param k) (h.basis l hl hx a b hab)
  exact congrArg₂ R he
    (congrArg (fun w ↦ matrix (Program.exam w T.param) T.row n) (h.exam l hl hx a b hab))

namespace Projected

variable (B : T.Projected L D d c)

include B in
/-- With the indicated support information, the limit case of transfer is automatic. -/
theorem settles (P : TransferScope K s D) (hs : Stored M.carrier m.space m.tests)
    (hc : T.Covered K s D) (n : ℕ) : P.Settles (T.scores Z n) := by
  intro i j I J hi hj hij he hl b e hbe
  let a := P.segment I J hi hj (J.ord.isTransitive _ hij) he
  have hsj := a.pattern.tail I.mem J.mem a.sub
  obtain ⟨x, H, hD, hcover⟩ := hc J hi hj hij he hl hsj a.sound
  let tail k (hk : k ∈ ZFSet.omega) := P.segment (J.stage _ (H.inside k hk)) J
    (hD k hk) hj (J.ord.isTransitive _ (H.inside k hk)) he
  refine ⟨x, H, hD, fun y ↦ ?_⟩
  let r := B.reading J hj he
  obtain ⟨R, hR, hv, ho⟩ := r.small hs (L.alphabet J) (hsj.point a.sound y) n
    (sub_pos.mpr hbe)
  obtain ⟨k, hk, hr⟩ := Determines.terminal H a.pattern hsj a.sound tail hv
    (hcover.test r.toBasisAt n R) y hR
  refine ⟨k, hk, ?_⟩
  let U := tail k hk
  obtain ⟨u, G, ⟨p⟩, hp⟩ := B.interval (J := J) (hD k hk) hj U.sub he
    (U.point (U.prefixPoint y))
  intro hb
  refine (hp Z n).le.trans ?_
  have hw : ∀ᶠ z in U.filter (U.prefixPoint y), Weight (T.tests J z n) d c :=
    .of_forall fun z ↦ r.weight z n
  exact (p.le_of_oscillation (L.alphabet J) r.pool hw ho hr (assignment Z) hb).trans_eq
    (add_sub_cancel ..)

end Projected

end TopologyByExample.Forcing.CaptureSmall.Program.RowData

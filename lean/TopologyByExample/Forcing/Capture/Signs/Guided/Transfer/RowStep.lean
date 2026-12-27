/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.RowProjection
public import TopologyByExample.Forcing.Model.Elements

/-!
# Transferring scores at a successor

At a successor it suffices to prove the estimate for the given
one-step operation. Its output basis can be chosen independently
of all prior choices of projected rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Program.RowData.Projected

open TransitiveModel Walsh ForcingPoset CaptureIteration CaptureIteration.Plan Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i f δ o Y E s Z : ZFSet.{u}} {T : RowData M} {K : C.Iter f δ}
  {L : LabelPlan K o Y E} {D : ZFSet.{u} → Prop} {d : ℕ} {c : ℝ}
  (B : T.Projected L D d c) (P : TransferScope K s D)

/-- At the assigned guide every bound on the upper score is respected
by projection through the given one-step label table. -/
def StepEstimate (Z : ZFSet.{u}) :=
  ∀ {i} (J : C.Iter f (insert i i)) (hi : D i) (hj : D (insert i i))
    (he : insert i i ⊆ δ),
    let a := P.segment J.prev J hi hj (subset_insert_self i) he
    let v := (B.reading J hj he).labels
    ∀ (x : J.prev.poset.Generics) u G,
      Projection (L.one J (B.lower _ hi) he) (a.point x) v (T.tests J) u G →
      ∀ n b, (∀ᶠ y in a.filter x, value (T.tests J y n) (assignment Z ∘ v y) ≤ b) →
        value (G n) (assignment Z ∘ u) ≤ b

variable {B P}

/-- The estimated projection computes the score at the preceding cut. -/
theorem steps (h : B.StepEstimate P Z) (n : ℕ) : P.Steps (T.scores Z n) := by
  intro i J hi hj he b x hx
  let a := P.segment J.prev J hi hj (subset_insert_self i) he
  let r := L.projection J.prev J (B.lower _ hi) (subset_insert_self i) he
  obtain ⟨u, G, ⟨p⟩, hp⟩ :=
    B.interval (J := J) hi hj (subset_insert_self i) he (a.point x)
  refine (hp Z n).le.trans ?_
  exact h J hi hj he x u G (p.change rfl fun z ↦ L.one_eq J he (B.lower _ hi) r z
    (a.point x)) n b hx

end TopologyByExample.Forcing.CaptureSmall.Program.RowData.Projected

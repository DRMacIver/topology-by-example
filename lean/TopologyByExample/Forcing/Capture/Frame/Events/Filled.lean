/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.GermChart

/-!
# Maps of germs from total charts

As soon as the generated graphs cover every generic point, the
comparison theorem gives projections from the final cut. A single
application of closure proves the composition law at any proper cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.ForcingPoset.GermDiagram

open Filter CaptureEvents

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {S : ZFSet.{u}} {ι : Type v}
  {D : GermDiagram Q S ι} {i j : ι} {E : ZFSet.{u}}

/-- The conclusion of a coverage argument for all final names. -/
structure Filled (D : GermDiagram Q S ι) where
  /-- One generated chart for each name. -/
  chart : ∀ a, D.Chart a
  /-- No chart has a gap. -/
  total : ∀ a i x, ∃ t, (chart a).entry i x t

namespace Filled

variable (H : D.Filled)

/-- The pointwise function defined by the chart is a name. -/
def label (i : ι) (a : Q.ElementName S) : D.Variable i :=
  ((H.chart a).read i).choose

theorem entry (i : ι) (a : Q.ElementName S) (x : D.Point i) :
    (H.chart a).entry i x ((H.label i a).eval x) := by
  obtain ⟨t, ht⟩ := H.total a i x
  rw [label, ((H.chart a).read i).choose_spec x t ht]
  exact ht

/-- Projection from the final cut. -/
def projection (i : ι) : GermMap (D.upper i) S (D.pool i) where
  label := H.label i
  equal a b := by
    refine eq_of_point fun G hg ↦ ?_
    have h := (H.chart a).compare (H.chart b).toGenerated i ⟨G, hg⟩ _
      (H.entry i a _) _ (H.entry i b _)
    exact (Name.point_equal _ _ hg).trans (h.trans (a.eventually_eq b _))
  fixed a x t h := (H.chart a).unique (H.entry i a x) ((H.chart a).terminal i x t h)

/-- The projected names agree with the previous maps through each intermediate cut. -/
theorem coherent (h : D.before i j) (a : Q.ElementName S) (x : D.Point i) :
    D.project h ((H.projection j).label a) x = ((H.projection i).label a).eval x :=
  (H.chart a).unique ((H.chart a).step h x _ (.of_forall fun _ ↦ H.entry j a _))
    (H.entry i a x)

/-- Any generated chart for the same input also represents this projection
provided the chart is total. -/
theorem realizes (a : Q.ElementName S) (B : D.Chart a) (i : ι)
    (ht : ∀ x, ∃ t, B.entry i x t) :
    ((H.projection i).label a).Realizes (B.graph i) := by
  have eq (x t) (h : B.entry i x t) : ((H.projection i).label a).eval x = t :=
    ((H.chart a).compare B.toGenerated _ _ _ (H.entry i a x) _ h).mpr (.of_forall fun _ ↦ rfl)
  refine ⟨B.code i, fun x t ↦ (B.iff i x t).trans ⟨eq x t, fun h ↦ ?_⟩⟩
  obtain ⟨r, hr⟩ := ht x
  exact (show r = t from (eq x r hr).symm.trans h) ▸ hr

end Filled

end TopologyByExample.Forcing.ForcingPoset.GermDiagram

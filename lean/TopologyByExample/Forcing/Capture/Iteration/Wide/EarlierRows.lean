/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Wide.EarlierIteration
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Presentation
public import TopologyByExample.Forcing.Capture.Iteration.Wide.FinitePowers

/-!
# Obtaining the earlier presentation from the comparison rows

In the extension by the wide preparation it suffices to check that
the rows through the cut are present in the corresponding restricted
preparation. Neither the whole book nor its later parameters have to
belong to that model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureTraces CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {i δ D f X : ZFSet.{u}}
  {hd : D ∈ M.carrier} {hg : IsGeneric (prep hd true) G} {ho : D.IsOrdinal}

/-- The initial preparation preserves both section properties and trace ccc. -/
theorem full_prepared (h : Full M.carrier X) (hx : X ∈ M.carrier)
    (hg : IsGeneric (prep hd true) G) : Full (M.extend _ hg).carrier X := by
  have hc : ClosedOver M (M.extend _ hg) := ⟨_, chain_prep hd, _, hg, rfl⟩
  exact h.fixed hx hc.fixed (hc.fixed.traceCCC hx h.ccc hc.accurate.thin)

/-- Sufficient information about the comparison rows for one closed presentation. -/
theorem presentation_of_rows (I : (widePlan hg ho).Iter f i) (hi : i ∈ M.carrier)
    (hx : X ∈ M.carrier) (hf : restrict f i ∈ ((Division.cut hd hi I.sub).earlier hg).carrier) :
    Presentation I X := by
  have d := Division.cut hd hi I.sub
  have J := d.earlierIter hg ho I.ord I hf
  have he := d.poset_eq_lift hg ho I.ord I hf
  refine ⟨d.earlier hg, d.over hg, (d.earlier_fixed hg).sub hx, ?_, ?_,
    fun _ hh ↦ d.suffix_over hg hh⟩
  · rw [he]
    exact J.poset.P_mem
  rw [he]
  exact J.poset.le_mem

/-- A single requirement on the book gives the earlier presentations at all cuts. -/
def EarlierRows (hg : IsGeneric (prep hd true) G) (f δ : ZFSet.{u}) : Prop :=
  ∀ i, ∀ hi : i ∈ M.carrier, ∀ hs : i ⊆ D, i.IsOrdinal → i ⊆ δ →
    restrict f i ∈ ((Division.cut hd hi hs).earlier hg).carrier

/-- Use the row condition at any ordinal cut of the plan. -/
theorem EarlierRows.presentation (h : EarlierRows hg f δ) (I : (widePlan hg ho).Iter f i)
    (hiδ : i ⊆ δ) (hx : X ∈ M.carrier) : Presentation I X := by
  have hi := (isOrdinal_mem_genericExtension_iff hg I.ord).mp I.mem
  exact presentation_of_rows I hi hx (h _ hi I.sub I.ord hiδ)

end TopologyByExample.Forcing.CaptureWide

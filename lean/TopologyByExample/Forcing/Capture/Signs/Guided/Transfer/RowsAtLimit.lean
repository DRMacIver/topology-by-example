/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.RowTransfer
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.TailTest
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.MasterPattern

/-!
# Passing the probe inequality at a limit

A failed probe gives a condition bounding all sufficiently late
columns by one strictly negative constant. Find an earlier cut and a
matching pattern once, then apply the interval estimate separately
to each of those columns. No completeness of the Boolean projection
for countable meets is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Program.RowData.Projected

open TransitiveModel Capture.Trace Language CapturePatterns CaptureIteration CaptureIteration.Plan
open Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j f δ o Y E s t Z : ZFSet.{u}} {K : C.Iter f δ} {J : C.Iter f j}
  {L : LabelPlan K o Y E} {D : ZFSet.{u} → Prop} {d : ℕ} {c : ℝ}
  {m : Language.{u}} [Numerical m] {T : RowData M} (B : T.Projected L D d c)

/-- A local criterion for passing a row. The cut and the assignment may
depend on the given condition, but must then serve the whole row. -/
theorem passes_of_matching (hs : Stored M.carrier m.space m.tests) (hz : Z ∈ M.carrier)
    (hj : D j) (he : j ⊆ δ) (u : J.augmented.Generics)
    (h : ∀ p w, ZFSet.pair p w ∈ u.val →
      ∃ i, ∃ hi : i ∈ j, ∃ hd : D i, ∃ s, ∃ P : TransferScope K s D,
        B.StepEstimate P Z ∧ T.Covered K s D ∧ Matches i j s p C.indices ∧ w ⊆ s ∧
        ∃ x : (J.stage _ hi).poset.Generics, restrict p i ∈ x.val ∧
          T.Passes Z (J.stage _ hi)
            ((P.segment (J.stage _ hi) J hd hj (J.ord.isTransitive _ hi) he).point x)) :
    T.Passes Z J u := by
  by_contra hn
  obtain ⟨q, hq, k, a, ha, hh⟩ :=
    negative (B.reading J hj he).toBasisAt hs hz u hn
  obtain ⟨p, hp, w, hw, rfl⟩ := ZFSet.mem_prod.mp (u.property.subset ha)
  obtain ⟨i, hi, hd, s, P, hstep, hc, hm, hws, x, hx, hpass⟩ := h p w ha
  obtain ⟨n, hk, hn⟩ := frequently_atTop.mp (hpass _ (neg_pos.mpr hq)) k
  rw [neg_neg] at hn
  exact hn.not_ge (B.of_condition P hs hz hstep hc hd hj (J.ord.isTransitive _ hi)
    he x hp hx hm hw hws n (fraction q) fun y hy ↦ hh y hy n hk)

/-- Transfer at a limit with a prescribed partial assignment. Only the
coordinates of that assignment must be covered by the designated cuts. -/
theorem passes_limit (hs : Stored M.carrier m.space m.tests) (hz : Z ∈ M.carrier)
    (hj : D j) (he : j ⊆ δ) (ht : t ∈ patterns M.carrier C.κ C.B wide)
    (hcov : CoversPattern j t D)
    (hstep : ∀ s, C.Pattern ∅ s → t ⊆ s → ∃ P : TransferScope K s D,
      B.StepEstimate P Z ∧ T.Covered K s D)
    (y : J.poset.Generics) (u : J.augmented.Generics)
    (hu : ∀ p w, ZFSet.pair p w ∈ u.val → p ∈ y.val ∧ Agree t w)
    (hearlier : ∀ i, ∀ hi : i ∈ j, D i → ∀ s, ∀ hpat : C.Pattern i s, t ⊆ s →
      let I := J.stage _ hi
      let h := J.ord.isTransitive _ hi
      T.Passes Z I (hpat.point (L.sound.cut fun _ e ↦ he (h e))
        ⟨_, J.project_generic I h y.property⟩)) :
    T.Passes Z J u := by
  refine B.passes_of_matching hs hz hj he u fun p w hpw ↦ ?_
  have hw := (ZFSet.pair_mem_prod.mp (u.property.subset hpw)).2
  obtain ⟨hp, ha⟩ := hu p w hpw
  have hp' := y.property.subset hp
  obtain ⟨i, hi, hd, hm⟩ := hcov.after ht hp'
  obtain ⟨s, hpat, hts, hws, hm⟩ := Pattern.matching ht hi hp' hw ha hm
  obtain ⟨P, hb, hc⟩ := hstep s hpat hts
  let I := J.stage _ hi
  have h := J.ord.isTransitive _ hi
  let a := P.segment I J hd hj h he
  exact ⟨i, hi, hd, s, P, hb, hc, hm, hws, a.prefixPoint y,
    J.cut_mem_project I h y.property hp, hearlier i hi hd s a.pattern hts⟩

end TopologyByExample.Forcing.CaptureSmall.Program.RowData.Projected

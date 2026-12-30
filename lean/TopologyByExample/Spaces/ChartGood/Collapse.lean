/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartGood.Vertical
public import TopologyByExample.Spaces.ChartGood.Interval

/-!
# Collapsing a long tail into one plane stage

Fix the initial part of the surface, stretch a band of strip to
the next ordinal cut and send everything beyond that band to the
corresponding central vertical, preserving height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartGood

open GoodManifold OrdinalCombinatorics TopologicalSpace

variable {D : StageData} (H : Model D)

namespace Band

variable (B : Band)

/-- Keep the original vertical coordinate while travelling along the band. -/
def slide (p : D.Space) : D.Space :=
  if h : alt p ∈ Ioo (0 : ℝ) 1 then inside D (B.travel (base p), ⟨alt p, h⟩)
  else edge D B.stop icoZero

/-- Compress the tail of the surface. -/
def collapse (p : D.Space) : D.Space :=
  if base p ≤ B.left then p
  else if base p ≤ B.right then B.slide p else line D B.stop (alt p)

private theorem in_band {p : D.Space} (hp : base p ∈ Icc B.left B.right) :
    alt p ∈ Ioo (0 : ℝ) 1 := by
  cases p with
  | inl p => exact p.2.property
  | inr p => exact (B.no_cut p.1 hp).elim

/-- Inside the band the collapse is just the slide. -/
theorem middle {p : D.Space} (hp : base p ∈ Icc B.left B.right) :
    B.collapse p = B.slide p := by
  unfold collapse
  rw [ite_eq_left hp.2]
  split
  · next h =>
      have he := le_antisymm h hp.1
      rw [slide, dite_eq_left (B.in_band hp)]
      cases p with
      | inl p =>
        have he' : B.travel (base (inside D p)) = p.1 :=
          Subtype.ext ((congrArg (fun x ↦ (B.travel x).val) he).trans
            (B.travel_left.trans he.symm))
        exact congrArg (fun x ↦ inside D (x, p.2)) he'.symm
      | inr p => exact (B.no_cut p.1 hp).elim
  rfl

/-- To the right of the band only the height matters. -/
theorem tail {p : D.Space} (hp : B.right ≤ base p) :
    B.collapse p = line D B.stop (alt p) := by
  rcases hp.eq_or_lt with he | h
  · rw [B.middle (p := p) ⟨B.ordered.le.trans hp, he.ge⟩, slide, line, ← he, B.travel_right]
  rw [collapse, ite_eq_right (B.ordered.trans h).not_ge, ite_eq_right h.not_ge]

include H in
/-- The collapse is continuous, including at the ends of the closed band. -/
theorem continuous_collapse : Continuous (B.collapse : D.Space → D.Space) := by
  let L : Set D.Space := base ⁻¹' Iic B.left
  let C : Set D.Space := base ⁻¹' Icc B.left B.right
  let R : Set D.Space := base ⁻¹' Ici B.right
  have hl : IsClosed L := isClosed_Iic.preimage H.horizontal
  have hc : IsClosed C := isClosed_Icc.preimage H.horizontal
  have hr : IsClosed R := isClosed_Ici.preimage H.horizontal
  have hL : ContinuousOn B.collapse L :=
    continuous_id.continuousOn.congr fun _ h ↦ ite_eq_left h
  have hC : ContinuousOn B.collapse C := by
    rw [continuousOn_iff_continuous_domRestrict]
    have he : C.domRestrict B.collapse = fun p ↦
        inside D (B.travel (base p.val), ⟨alt p.val, B.in_band p.property⟩) := by
      funext p
      exact (B.middle p.property).trans (dite_eq_left (B.in_band p.property))
    rw [he]
    exact H.strip.continuous.comp
      ((B.continuous_travel.comp (H.horizontal.comp continuous_subtypeVal)).prodMk
        ((H.vertical.comp continuous_subtypeVal).subtype_mk _))
  have hR : ContinuousOn B.collapse R :=
    ((H.line_continuous B.stop).comp H.vertical.continuousOn
      (fun p _ ↦ alt_mem p)).congr fun _ h ↦ B.tail h
  have he : L ∪ C ∪ R = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    rcases le_total (base x) B.left with h | h
    · exact Or.inl (Or.inl h)
    rcases le_total (base x) B.right with h' | h'
    · exact Or.inl (Or.inr ⟨h, h'⟩)
    exact Or.inr h'
  rw [← continuousOn_univ, ← he]
  exact (hL.union_of_isClosed hC hl hc).union_of_isClosed hR (hl.union hc) hr

/-- The whole image lies in a single bounded stage. -/
theorem bounded (p : D.Space) : B.collapse p ∈ stage B.stop.val := by
  apply longitude_le_subset_stage
  change base (B.collapse p) ≤ cut B.stop.val
  unfold collapse
  split
  · next h => exact h.trans (B.ordered.trans B.after).le
  split
  · unfold slide
    split
    · exact (B.travel_mem _).2
    exact le_rfl
  exact (line_base _ _ _).le

end Band

end TopologyByExample.ChartGood

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.UniversalHI.Covers
public import TopologyByExample.Spaces.UniversalHI.Sheets
import Mathlib.Tactic.Linarith

/-!
# A continuous choice of height on a hereditarily indecomposable compactum

Apply the folding criterion to the closed sublevel and superlevel sets at minus
three and three. The middle height agrees with the two outer heights precisely
on the permitted overlaps, so the choices paste.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.UniversalHI

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- Every continuous real test on a compact Hausdorff space with nested
subcontinua admits a continuous lift to the three sheets. -/
theorem exists_height (hn : HasNestedSubcontinua X) {g : X → ℝ} (hg : Continuous g) :
    ∃ r : X → unitInterval, Continuous r ∧ ∀ x, Allowed (g x) (r x) := by
  classical
  let F := {x | g x ≤ -3}
  let G := {x | 3 ≤ g x}
  let A := {x | g x ≤ 2}
  let B := {x | -2 ≤ g x}
  have ha : IsClosed A := isClosed_le hg continuous_const
  have hb : IsClosed B := isClosed_le continuous_const hg
  have hf : IsClosed F := isClosed_le hg continuous_const
  have hg' : IsClosed G := isClosed_le continuous_const hg
  have h₁ : {x | g x < 2} ⊆ interior A :=
    interior_maximal (fun x h ↦ (show g x < 2 from h).le) (isOpen_lt hg continuous_const)
  have h₂ : {x | -2 < g x} ⊆ interior B :=
    interior_maximal (fun x h ↦ (show -2 < g x from h).le) (isOpen_lt continuous_const hg)
  have hfa : F ⊆ interior A := fun x hx ↦ h₁ (show g x < 2 from
    lt_of_le_of_lt hx (by norm_num : (-3 : ℝ) < 2))
  have hgb : G ⊆ interior B := fun x hx ↦ h₂ (show -2 < g x from
    lt_of_lt_of_le (by norm_num : (-2 : ℝ) < 3) hx)
  have hfb : Disjoint F B := disjoint_left.mpr fun _ hx hy ↦
    (show ¬ (-2 : ℝ) ≤ -3 from by norm_num) (le_trans hy hx)
  have hga : Disjoint G A := disjoint_left.mpr fun _ hx hy ↦
    (show ¬ (3 : ℝ) ≤ 2 from by norm_num) (le_trans hx hy)
  obtain ⟨L, M, R, hl, hm, hr, hcov, _, _, hla, hrb, hd, hlm, hmr, hmf, hmg⟩ :=
    three_set_fold hn ha hb hf hg' hfa hgb hfb hga
  let r (x : X) : unitInterval := if x ∈ L then 0 else if x ∈ R then 1 else middle (g x)
  have el : EqOn r (fun _ ↦ 0) L := fun _ h ↦ ite_eq_left h
  have er : EqOn r (fun _ ↦ 1) R := fun _ h ↦ by
    rw [show r _ = _ from ite_eq_right (disjoint_left.mp hd.symm h), ite_eq_left h]
  have em : EqOn r (fun x ↦ middle (g x)) M := by
    intro x hx
    by_cases h : x ∈ L
    · exact (el h).trans (middle_zero (le_of_not_gt (fun hu ↦ hlm ⟨h, hx⟩ (h₁ hu)))).symm
    by_cases h' : x ∈ R
    · exact (er h').trans (middle_one (le_of_not_gt (fun hu ↦ hmr ⟨hx, h'⟩ (h₂ hu)))).symm
    simp [r, h, h']
  refine ⟨r, ?_, ?_⟩
  · have cl : ContinuousOn r L := continuousOn_const.congr el
    have cm : ContinuousOn r M := (continuous_middle.comp hg).continuousOn.congr em
    have cr : ContinuousOn r R := continuousOn_const.congr er
    rw [← continuousOn_univ, ← hcov]
    exact (cl.union_of_isClosed cm hl hm).union_of_isClosed cr (hl.union hm) hr
  · intro x
    have hx : x ∈ L ∪ M ∪ R := hcov.symm ▸ mem_univ _
    rcases hx with (h | h) | h
    · exact .inl ⟨le_trans (hla h) (by norm_num : (2 : ℝ) ≤ 3), el h⟩
    · exact .inr (.inl ⟨⟨le_of_not_ge (disjoint_left.mp hmf h),
        le_of_not_ge (disjoint_left.mp hmg h)⟩, em h⟩)
    · exact .inr (.inr ⟨le_trans (by norm_num : (-3 : ℝ) ≤ -2) (hrb h), er h⟩)

end TopologyByExample.UniversalHI

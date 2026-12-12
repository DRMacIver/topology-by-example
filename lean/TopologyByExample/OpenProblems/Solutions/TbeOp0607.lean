/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0607.Local
public import TopologyByExample.OpenProblems.Solutions.TbeOp0607.Size
import TopologyByExample.OpenProblems.Solutions.TbeOp0412

/-!
# Countable dense homogeneity of Hattori spaces and their compactifications

We answer Question 2.13 of Chatyrko and Karassev, *Countable dense homogeneity and
Hattori spaces*, Questions and Answers in General Topology **39** (2021), 73–87.
There is a CDH Hattori line outside the seven proposed types. Thus the answer to the
printed existence question is yes and the universal classification is false. The same
example refutes Conjecture 2.22 and answers Question 3.5 negatively.

The compactification is the split Cantor space of Hernández-Gutiérrez, Hrušák and
van Mill, *Countable dense homogeneity and λ-sets*, Fund. Math. **226** (2014), 157–172,
Theorems 5.5 and 5.7. We use the formalization by Lucas Wiman in `TbeOp0149`. Binary
expansions identify it with the compactification of a Hattori line. A refinement of the
matching argument preserves the right-hand section and yields CDH of the line itself.
Every nonempty open set has uncountably many points admitting a left-closed upper ray
as a neighborhood. The ordinary part contains a Cantor set.

Finally the negative answer to Question 4.13 for the Sorgenfrey square, proved by
Evgenii Pavlov in `TbeOp0412`, also refutes the general statement for small or Bernstein
sets. The empty set meets the small-set hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp0149

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0607

open QagtPartQ3

/-- The seven spaces do not exhaust the CDH Hattori lines (TBE-OP-0607). -/
theorem disproved : ¬ChatyrkoKarassevOnlySevenCdhHattoriSpaces := by
  intro h
  obtain ⟨Y, hs, hY, hL, hu⟩ := exists_good_set
  have hc := line_cdh hs hY hL (ne_empty_iff_nonempty.mp fun he ↦ hu (he ▸ countable_empty))
  rcases h (ordinary Y) hc with hr | hb | hS | hrs | hrb | hsb | hrsb
  · exact excludes_summand hs hY hu continuous_id IsOpenMap.id hr
  · exact excludes_summand hs hY hu continuous_id IsOpenMap.id hb
  · exact not_sorgenfrey hY hL hS
  · exact excludes_summand hs hY hu continuous_inl isOpenMap_inl hrs
  · exact excludes_summand hs hY hu continuous_inl isOpenMap_inl hrb
  · exact excludes_summand hs hY hu continuous_inr isOpenMap_inr hsb
  · exact excludes_summand hs hY hu continuous_inl isOpenMap_inl hrsb

/-- An uncountable dense complement does not force the proposed sum (TBE-OP-1364). -/
theorem disproved1364 : ¬ChatyrkoKarassevDenseComplementCdhHattoriIsSum := by
  intro h
  obtain ⟨Y, hs, hY, hL, hu⟩ := exists_good_set
  have hc := line_cdh hs hY hL (ne_empty_iff_nonempty.mp fun he ↦ hu (he ▸ countable_empty))
  exact excludes_summand hs hY hu continuous_inr isOpenMap_inr
    (h (ordinary Y) (size_ordinary hY hL) (size_splits hs hY hu) (dense_splits hs hY hu) hc)

/-- The compactification can be CDH and nonmetrizable (TBE-OP-1792). -/
theorem disproved1792 : ¬ChatyrkoKarassevOnlyCantorCdhHattoriCompactification := by
  intro h
  obtain ⟨Y, hs, hY, hL, hu⟩ := exists_good_set
  exact not_cantor hY hu (h (ordinary Y) (compact_cdh hs hY hL))

private theorem empty_line :
    IsHomeoWith (hattoriTop ∅) (inferInstance : TopologicalSpace SorgenfreyLine) := by
  refine ⟨SorgenfreyLine.toReal.symm.toEquiv, ?_, ?_⟩
  · let := hattoriTop ∅
    apply continuous_generateFrom_iff.mpr
    rintro _ ⟨a, b, rfl⟩
    change IsOpen (Ico (SorgenfreyLine.toReal a) (SorgenfreyLine.toReal b))
    by_cases h : SorgenfreyLine.toReal a < SorgenfreyLine.toReal b
    · exact isOpen_generateFrom_of_mem (Or.inr ⟨_, by simp, _, h, rfl⟩)
    · rw [Ico_eq_empty_of_le (le_of_not_gt h)]
      exact isOpen_empty
  · apply continuous_generateFrom_iff.mpr
    rintro s (hs | ⟨a, -, b, -, rfl⟩)
    · exact IsOpen.preimage SorgenfreyLine.continuous_toReal hs
    · exact SorgenfreyLine.isOpen_Ico (SorgenfreyLine.toReal.symm a)
        (SorgenfreyLine.toReal.symm b)

/-- The empty ordinary set gives the Sorgenfrey case of Question 4.13 (TBE-OP-3803). -/
theorem disproved3803 : ¬ChatyrkoKarassevSmallOrBernsteinHattoriPowersCdh := by
  intro h
  apply TbeOp0412.disproved
  intro ι h₂ hc hω
  refine h ∅ ι SorgenfreyLine empty_line (Or.inl ?_) h₂ hc hω
  exact lt_trans (by simpa using Cardinal.aleph0_pos) Cardinal.aleph0_lt_continuum

end TopologyByExample.OpenProblems.Solutions.TbeOp0607

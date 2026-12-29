/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelPPoint.Delta
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# From simultaneous δₚ to simultaneous γₚ

Borel’s conjecture together with the large P-point makes every set of
reals satisfying δₚ for all free ultrafilters countable. An increasing
exhaustion with finite sets then gives a selection along every free ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.BorelPPoint

open Set Filter SelectionPrinciples OpenProblems
open Cardinal hiding univ

/-- In this model the hypothesis for the one distinguished ultrafilter already
forces countability of a set of reals. -/
theorem countable_of_delta {X : Set ℝ} (h : BorelConjecture)
    {p : Ultrafilter ℕ} (hp : LargePPoint p) (hx : DeltaAt p X) : Countable X := by
  by_contra hn
  have : Uncountable X := not_countable_iff.mp hn
  let I := (Ordinal.omega 1 : Ordinal.{0}).ToType
  have hI : #I = ℵ₁ := by simp [I]
  obtain ⟨e⟩ : #I ≤ #X := hI.le.trans (aleph_one_le_iff.mpr aleph0_lt_mk)
  have hc := h _ (strongMeasureZero_image hp hx (R := range e)
    ((mk_range_le).trans hI.le) continuous_subtypeVal)
  have : Countable (Subtype.val '' range e) := hc.to_subtype
  have : Countable I := Function.Injective.countable
    (show Function.Injective (fun i : I ↦
      (⟨(e i).val, mem_image_of_mem Subtype.val (mem_range_self i)⟩ :
        Subtype.val '' range e)) from fun i j he ↦
          e.injective (Subtype.ext (congrArg (fun z : Subtype.val '' range e ↦ z.val) he)))
  exact aleph0_lt_aleph_one.not_ge (hI ▸ (mk_le_aleph0 (α := I)))

/-- The positive direction of TBE-OP-3757. -/
theorem op3757 (h : Hypothesis) : SpmAndArxivSurveys.TsabanForAllPDeltaPImpliesGammaP := by
  intro X hx q hq U hu
  obtain ⟨p, hp⟩ := exists_large h.2
  have : Countable X := countable_of_delta h.1 hp (hx p hp.1)
  obtain ⟨e, he⟩ := Countable.exists_injective_nat X
  have hf (k) : (e ⁻¹' Iic k).Finite := (finite_Iic k).preimage he.injOn
  choose V hv hs using fun k ↦ hu.2.finite_subset (hf k).toFinset
  refine ⟨V, hv, fun x ↦ hq ?_⟩
  rw [Nat.cofinite_eq_atTop]
  filter_upwards [eventually_ge_atTop (e x)] with n hn
  exact hs n ((hf n).mem_toFinset.mpr hn)

end TopologyByExample.Forcing.BorelPPoint

/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.Indicator
public import TopologyByExample.Theorems.CpDefinitions
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Spaces.OmegaOnePlusOne

/-!
# `C_p([0, ω₁])` is not Lindelöf

For `i < ω₁` let `b_i` be the indicator function of the initial segment `[0, i]` of
`[0, ω₁]`; it is continuous because `[0, i] = [0, i + 1)` is clopen. The set `B` of these step
functions is closed in `C_p([0, ω₁])`: it consists exactly of the continuous functions taking
only the values `0` and `1` that are antitone, equal to `1` at `0` and to `0` at `ω₁` (for such
a function the set where it equals `1` is a closed initial segment, whose supremum `m` belongs
to it and is not `ω₁`, so the function is `b_m`). The set `B` is discrete: the open set of
functions `f` with `f(i) > 1/2` and `f(i + 1) < 1/2` meets `B` only in `b_i`. Since `i ↦ b_i` is
injective, `B` is an uncountable closed discrete subset, so `C_p([0, ω₁])` is not Lindelöf.

Here `C_p(X)` is presented as the subtype `{f : X → ℝ // Continuous f}` of the product `X → ℝ`.
The space `[0, ω₁]` is modelled as `OnePoint OmegaOne`, transported to `WithTop OmegaOne` by
`TopologyByExample.OmegaOnePlusOne.homeomorphWithTop`.

## Main statements

* `TopologyByExample.CpOrdinal.not_lindelofSpace_cpSpace`: `C_p([0, ω₁])` is not Lindelöf.
* `TopologyByExample.CpOrdinal.not_lindelofSpace_pointwiseFunctionSpace`: the same for
  `PointwiseFunctionSpace (OnePoint OmegaOne) ℝ`.

That `C_p([0, ω₁])` is not Lindelöf is a standard fact of `C_p`-theory. The direct argument here
was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and
checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologyByExample

namespace TopologyByExample.CpOrdinal

open OmegaOnePlusOne

/-- Evaluation at a point is continuous on `C_p(X)`. -/
theorem continuous_eval {X : Type*} [TopologicalSpace X] (x : X) :
    Continuous fun f : {f : X → ℝ // Continuous f} ↦ f.val x :=
  (continuous_apply x).comp continuous_subtypeVal

/-- The indicator of `[0, i]` on `[0, ω₁]`, transported to `OnePoint OmegaOne`. -/
noncomputable def iicIndicator (i : OmegaOne) : {f : OnePoint OmegaOne → ℝ // Continuous f} :=
  ⟨fun y ↦ (Iic (i : WithTop OmegaOne)).indicator (1 : WithTop OmegaOne → ℝ)
      (homeomorphWithTop y), by
    refine (IsClopen.continuous_indicator ⟨isClosed_Iic, ?_⟩ continuous_const).comp
      homeomorphWithTop.continuous
    rw [← Order.Iio_succ_of_not_isMax (WithTop.coe_lt_top i).not_isMax]
    exact isOpen_Iio⟩

/-- The value of `iicIndicator i` at the point corresponding to `x ∈ [0, ω₁]`. -/
theorem iicIndicator_apply (i : OmegaOne) (x : WithTop OmegaOne) :
    (iicIndicator i).val (homeomorphWithTop.symm x) =
      (Iic (i : WithTop OmegaOne)).indicator (1 : WithTop OmegaOne → ℝ) x := by
  change (Iic (i : WithTop OmegaOne)).indicator (1 : WithTop OmegaOne → ℝ)
    (homeomorphWithTop (homeomorphWithTop.symm x)) = _
  rw [Homeomorph.apply_symm_apply]

/-- The set of these indicators is closed in `C_p([0, ω₁])`. -/
theorem isClosed_range_iicIndicator : IsClosed (range iicIndicator) := by
  set e := homeomorphWithTop
  have key : range iicIndicator = {f : {f : OnePoint OmegaOne → ℝ // Continuous f} |
      (∀ x, f.val (e.symm x) ∈ ({0, 1} : Set ℝ)) ∧
      (∀ x y : WithTop OmegaOne, x ≤ y → f.val (e.symm y) ≤ f.val (e.symm x)) ∧
      f.val (e.symm ⊥) = 1 ∧ f.val (e.symm ⊤) = 0} := by
    ext f
    constructor
    · rintro ⟨i, rfl⟩
      refine ⟨fun x ↦ ?_, fun x y hxy ↦ ?_, ?_, ?_⟩
      · rw [iicIndicator_apply]; by_cases hx : x ∈ Iic (i : WithTop OmegaOne) <;> simp [hx]
      · rw [iicIndicator_apply, iicIndicator_apply]
        by_cases hy : y ∈ Iic (i : WithTop OmegaOne)
        · simp [hy, (show x ∈ Iic (i : WithTop OmegaOne) from hxy.trans hy)]
        · by_cases hx : x ∈ Iic (i : WithTop OmegaOne) <;> simp [hx, hy]
      · rw [iicIndicator_apply]; simp
      · rw [iicIndicator_apply]; simp
    · rintro ⟨h01, hanti, hbot, htop⟩
      set U := {x : WithTop OmegaOne | f.val (e.symm x) = 1}
      have hU : IsClosed U :=
        isClosed_eq (f.property.comp e.symm.continuous) continuous_const
      have hm : sSup U ∈ U := hU.csSup_mem ⟨⊥, hbot⟩ (OrderTop.bddAbove U)
      have hne : sSup U ≠ ⊤ := by
        intro h
        rw [h] at hm
        simp only [U, mem_ofPred_eq, htop] at hm
        norm_num at hm
      obtain ⟨i, hi⟩ := WithTop.ne_top_iff_exists.mp hne
      refine ⟨i, Subtype.ext (funext fun y ↦ ?_)⟩
      have hy : y = e.symm (e y) := (e.symm_apply_apply y).symm
      change (iicIndicator i).val y = f.val y
      rw [hy, iicIndicator_apply]
      by_cases hx : e y ∈ Iic (i : WithTop OmegaOne)
      · rw [indicator_of_mem hx]
        have h1 : 1 ≤ f.val (e.symm (e y)) := by
          have := hanti _ _ (show e y ≤ sSup U from hi ▸ hx)
          rwa [show f.val (e.symm (sSup U)) = 1 from hm] at this
        rcases h01 (e y) with h | h
        · rw [h] at h1; norm_num at h1
        · exact h.symm
      · rw [indicator_of_notMem hx]
        rcases h01 (e y) with h | h
        · exact h.symm
        · exact absurd (hi ▸ le_csSup (OrderTop.bddAbove U) h) hx
  rw [key]
  simp only [ofPred_and, ofPred_forall]
  refine IsClosed.inter (isClosed_iInter fun x ↦ ?_) (IsClosed.inter
    (isClosed_iInter fun x ↦ isClosed_iInter fun y ↦ isClosed_iInter fun _ ↦ ?_)
    (IsClosed.inter ?_ ?_))
  · exact (toFinite ({0, 1} : Set ℝ)).isClosed.preimage (continuous_eval _)
  · exact isClosed_le (continuous_eval _) (continuous_eval _)
  · exact isClosed_eq (continuous_eval _) continuous_const
  · exact isClosed_eq (continuous_eval _) continuous_const

/-- The open set isolating `iicIndicator i` among these indicators. -/
def isolating (i : OmegaOne) : Set {f : OnePoint OmegaOne → ℝ // Continuous f} :=
  {f | 1 / 2 < f.val (homeomorphWithTop.symm i) ∧
    f.val (homeomorphWithTop.symm (Order.succ i : OmegaOne)) < 1 / 2}

/-- The isolating sets are open. -/
theorem isOpen_isolating (i : OmegaOne) : IsOpen (isolating i) := by
  rw [isolating, ofPred_and]
  exact (isOpen_lt continuous_const (continuous_eval _)).inter
    (isOpen_lt (continuous_eval _) continuous_const)

/-- `iicIndicator i` lies in its isolating set. -/
theorem iicIndicator_mem_isolating (i : OmegaOne) : iicIndicator i ∈ isolating i := by
  refine ⟨?_, ?_⟩
  · rw [iicIndicator_apply, indicator_of_mem (mem_Iic.mpr le_rfl)]; norm_num
  · rw [iicIndicator_apply, indicator_of_notMem]
    · norm_num
    · simp

/-- The only indicator in the isolating set of `iicIndicator i` is `iicIndicator i` itself. -/
theorem eq_of_iicIndicator_mem_isolating {i j : OmegaOne} (h : iicIndicator j ∈ isolating i) :
    j = i := by
  obtain ⟨h1, h2⟩ := h
  rw [iicIndicator_apply] at h1 h2
  have hij : i ≤ j := by
    by_contra hc
    rw [indicator_of_notMem (by simpa using hc)] at h1
    norm_num at h1
  have hji : j < Order.succ i := by
    by_contra hc
    rw [indicator_of_mem (by simpa using hc)] at h2
    norm_num at h2
  exact le_antisymm (Order.lt_succ_iff.mp hji) hij

/-- `C_p([0, ω₁])` is not Lindelöf: these indicators form an uncountable closed discrete set. -/
theorem not_lindelofSpace_cpSpace :
    ¬ LindelofSpace {f : OnePoint OmegaOne → ℝ // Continuous f} := by
  intro hL
  obtain ⟨r, hr, hcover⟩ := isClosed_range_iicIndicator.isLindelof.elim_countable_subcover isolating
    isOpen_isolating (by rintro _ ⟨j, rfl⟩; exact mem_iUnion.mpr ⟨j, iicIndicator_mem_isolating j⟩)
  refine not_countable_univ (hr.mono fun j _ ↦ ?_)
  obtain ⟨i, hi, hj⟩ := mem_iUnion₂.mp (hcover (mem_range_self j))
  rwa [eq_of_iicIndicator_mem_isolating hj]

/-- `C_p([0, ω₁])`, as the library's pointwise function space, is not Lindelöf. -/
theorem not_lindelofSpace_pointwiseFunctionSpace :
    ¬ LindelofSpace (PointwiseFunctionSpace (OnePoint OmegaOne) ℝ) := fun h ↦
  not_lindelofSpace_cpSpace
    ((Homeomorph.lindelofSpace_iff PointwiseFunctionSpace.homeomorphSubtype).1 h)

end TopologyByExample.CpOrdinal


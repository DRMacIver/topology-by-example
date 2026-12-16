/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Order.SuccPred.Basic
public import Mathlib.Topology.Algebra.Indicator
public import Mathlib.Topology.Algebra.Order.Field
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.Compact
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01

/-!
# `TopologyByExample.Theorems.CpOmegaOnePlusOne.Bundle01`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CpOmegaOnePlusOne.NotLindelof
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CpOmegaOnePlusOne.NotRealcompact
section _Consolidated_002

/-!
# `C_p([0, ω₁])` is not realcompact

For every continuous real-valued function `F` on `C_p([0, ω₁])`, the values of `F` at the
indicators of the initial segments `[0, i]`, `i < ω₁`, form a Cauchy sequence along `ω₁`. A limit
of the indicators in the image of the evaluation map would be the indicator of all the countable
ordinals, which is not continuous.

## Main statements

* `TopologyByExample.CpOrdinal.not_realcompactSpace_cpSpace`: `C_p([0, ω₁])`, as the subtype
  `{f : OnePoint OmegaOne → ℝ // Continuous f}`, is not realcompact.
* `TopologyByExample.CpOrdinal.not_realcompactSpace_pointwiseFunctionSpace`: the same for
  `PointwiseFunctionSpace (OnePoint OmegaOne) ℝ`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.CpOrdinal

open OmegaOnePlusOne

private abbrev P := {f : OnePoint OmegaOne → ℝ // Continuous f}

private theorem finite_test (F : C(P, ℝ)) (i : OmegaOne) {δ : ℝ} (hδ : 0 < δ) :
    ∃ S : Finset (OnePoint OmegaOne), ∀ g : P, (∀ x ∈ S, g.val x = (iicIndicator i).val x) →
      dist (F g) (F (iicIndicator i)) < δ := by
  let U := F ⁻¹' Metric.ball (F (iicIndicator i)) δ
  have ho : IsOpen U := Metric.isOpen_ball.preimage F.continuous
  have hu : iicIndicator i ∈ U := Metric.mem_ball_self hδ
  obtain ⟨V, hv, he⟩ := (show IsInducing (fun f : P => f.val) from ⟨rfl⟩).isOpen_iff.mp ho
  have hn : V ∈ 𝓝 (iicIndicator i).val := hv.mem_nhds (show iicIndicator i ∈
    (fun f : P => f.val) ⁻¹' V by rwa [he])
  rw [nhds_pi, Filter.mem_pi'] at hn
  obtain ⟨S, t, ht, hsub⟩ := hn
  refine ⟨S, fun g hg => ?_⟩
  change g ∈ U
  rw [← he]
  exact hsub fun x hx => by change g.val x ∈ t x; rw [hg x hx]; exact mem_of_mem_nhds (ht x)

private theorem cut_bound (S : Finset (OnePoint OmegaOne)) :
    ∃ b : OmegaOne, ∀ x ∈ S, ∀ a : OmegaOne, homeomorphWithTop x = a → a ≤ b := by
  let s := homeomorphWithTop '' (S : Set (OnePoint OmegaOne))
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    ((S.countable_toSet.image homeomorphWithTop).preimage
      (WithTop.coe_injective : Injective ((↑) : OmegaOne → WithTop OmegaOne)))
  exact ⟨b, fun x hx a ha => hb (show (a : WithTop OmegaOne) ∈ s from ⟨x, hx, ha⟩)⟩

private theorem near_tail (F : C(P, ℝ)) {δ : ℝ} (hδ : 0 < δ) (i : OmegaOne) :
    ∃ a : OmegaOne, i ≤ a ∧ ∀ b : OmegaOne, a ≤ b →
      ∃ g : P, dist (F g) (F (iicIndicator i)) < δ ∧
        ∀ x, g.val x ≠ (iicIndicator b).val x →
          ∃ j : OmegaOne, homeomorphWithTop x = j ∧ i < j ∧ j ≤ a := by
  obtain ⟨S, hS⟩ := finite_test F i hδ
  obtain ⟨c, hc⟩ := cut_bound S
  let a := max i c
  refine ⟨a, le_max_left _ _, fun b hb => ?_⟩
  let g : P := ⟨fun x => (iicIndicator i).val x + (iicIndicator b).val x -
    (iicIndicator a).val x,
    ((iicIndicator i).property.add (iicIndicator b).property).sub (iicIndicator a).property⟩
  have he (x : OnePoint OmegaOne) (j : OmegaOne) (hx : homeomorphWithTop x = j)
      (hj : j ≤ a) : g.val x = (iicIndicator i).val x := by
    have h₁ : homeomorphWithTop x ∈ Iic (a : WithTop OmegaOne) := by simpa [hx] using hj
    have h₂ : homeomorphWithTop x ∈ Iic (b : WithTop OmegaOne) := by
      simpa [hx] using hj.trans hb
    simp [g, iicIndicator, h₁, h₂]
  have top (x : OnePoint OmegaOne) (hx : homeomorphWithTop x = ⊤) :
      g.val x = (iicIndicator i).val x ∧ g.val x = (iicIndicator b).val x := by
    simp [g, iicIndicator, hx]
  refine ⟨g, hS g ?_, fun x h => ?_⟩
  · intro x hx
    by_cases ht : homeomorphWithTop x = ⊤
    · exact (top x ht).1
    obtain ⟨j, hj⟩ := WithTop.ne_top_iff_exists.mp ht
    exact he x j hj.symm ((hc x hx j hj.symm).trans (le_max_right _ _))
  · have ht : homeomorphWithTop x ≠ ⊤ := fun ht => h (top x ht).2
    obtain ⟨j, hj⟩ := WithTop.ne_top_iff_exists.mp ht
    refine ⟨j, hj.symm, ?_, ?_⟩
    · by_contra! hji
      apply h
      rw [he x j hj.symm (hji.trans (le_max_left _ _))]
      simp [iicIndicator, ← hj, hji, hji.trans ((le_max_left i c).trans hb)]
    · by_contra! haj
      have hij := lt_of_le_of_lt (le_max_left i c) haj
      exact h (by simp [g, iicIndicator, ← hj, haj.not_ge, hij.not_ge])

private theorem cauchy_indicators (F : C(P, ℝ)) : CauchySeq (F ∘ iicIndicator) := by
  classical
  apply Metric.cauchySeq_iff.mpr
  intro ε hε
  have hδ : 0 < ε / 4 := by positivity
  choose a ha hg using near_tail F hδ
  let i : ℕ → OmegaOne := Nat.rec ⊥ (fun _ j => Order.succ (a j))
  have hlt (n : ℕ) : a (i n) < i (n + 1) := Order.lt_succ _
  have hm : StrictMono i := strictMono_nat_of_lt_succ fun n => (ha _).trans_lt (hlt n)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range (a ∘ i))
  refine ⟨b, fun x hx y hy => ?_⟩
  obtain ⟨S, hS⟩ := finite_test F x hδ
  obtain ⟨T, hT⟩ := finite_test F y hδ
  let A (n : ℕ) := {z : OnePoint OmegaOne | ∃ j : OmegaOne,
    homeomorphWithTop z = j ∧ i n < j ∧ j ≤ a (i n)}
  have good : ∃ n, ∀ z ∈ S ∪ T, z ∉ A n := by
    by_contra! hbad
    choose z hz hza using hbad
    have disj (n m : ℕ) (hn : n < m) : z n ≠ z m := by
      intro he
      obtain ⟨j, hj, _, h₁⟩ := hza n
      obtain ⟨k, hk, h₂, _⟩ := hza m
      have hjk : j = k := WithTop.coe_injective (hj.symm.trans ((congrArg _ he).trans hk))
      exact (h₂.trans_le (hjk ▸ h₁ : k ≤ a (i n))).not_ge
        ((hlt n).le.trans (hm.monotone hn))
    have hinj : Injective z := by
      intro n m h
      exact le_antisymm (le_of_not_gt fun h' => disj m n h' h.symm)
        (le_of_not_gt fun h' => disj n m h' h)
    exact (Set.infinite_range_of_injective hinj)
      ((S ∪ T).finite_toSet.subset (range_subset_iff.mpr hz))
  obtain ⟨n, hn⟩ := good
  have han : a (i n) ≤ b := hb (mem_range_self n)
  obtain ⟨u, hu, hu'⟩ := hg (i n) x (han.trans hx)
  obtain ⟨v, hv, hv'⟩ := hg (i n) y (han.trans hy)
  have hs := hS u (fun z hz => by
    by_contra h
    exact hn z (Finset.mem_union_left _ hz) (hu' _ h))
  have ht := hT v (fun z hz => by
    by_contra h
    exact hn z (Finset.mem_union_right _ hz) (hv' _ h))
  simp only [comp_apply]
  calc
    _ ≤ dist (F (iicIndicator x)) (F u) + dist (F u) (F (iicIndicator (i n))) +
        (dist (F (iicIndicator (i n))) (F v) + dist (F v) (F (iicIndicator y))) :=
      (dist_triangle _ (F (iicIndicator (i n))) _).trans
        (add_le_add (dist_triangle _ _ _) (dist_triangle _ _ _))
    _ < ε := by rw [dist_comm _ (F u), dist_comm _ (F v)]; linarith

/-- `C_p([0, ω₁])` is not realcompact: the real evaluation of the indicators of the initial
segments has a limit which cannot belong to the image. -/
theorem not_realcompactSpace_cpSpace :
    ¬ RealcompactSpace {f : OnePoint OmegaOne → ℝ // Continuous f} := by
  intro hr
  choose r hr' using fun F : C(P, ℝ) => cauchySeq_tendsto_of_complete (cauchy_indicators F)
  have ht : Tendsto (realEvaluation ∘ iicIndicator) atTop (𝓝 r) :=
    tendsto_pi_nhds.mpr fun F => hr' F
  have he := RealcompactSpace.isClosedEmbedding_realEvaluation (X := P)
  obtain ⟨g, hg⟩ := he.isClosed_range.mem_of_tendsto ht
    (Eventually.of_forall fun i => mem_range_self (iicIndicator i))
  rw [← hg] at ht
  have ht' : Tendsto iicIndicator atTop (𝓝 g) := he.isInducing.tendsto_nhds_iff.mpr ht
  obtain ⟨i, rfl⟩ := isClosed_range_iicIndicator.mem_of_tendsto ht'
    (Eventually.of_forall fun i => mem_range_self i)
  have hn := ht'.eventually ((isOpen_isolating i).mem_nhds (iicIndicator_mem_isolating i))
  obtain ⟨j, hj, hij⟩ := (hn.and (eventually_gt_atTop i)).exists
  exact hij.ne (eq_of_iicIndicator_mem_isolating hj).symm

/-- `C_p([0, ω₁])`, as the library's pointwise function space, is not realcompact. -/
theorem not_realcompactSpace_pointwiseFunctionSpace :
    ¬ RealcompactSpace (PointwiseFunctionSpace (OnePoint OmegaOne) ℝ) := fun h ↦
  not_realcompactSpace_cpSpace
    ((Homeomorph.realcompactSpace_iff PointwiseFunctionSpace.homeomorphSubtype).1 h)

end TopologyByExample.CpOrdinal

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CpOmegaOnePlusOne.StepApprox
section _Consolidated_003

/-!
# Continuous real functions on a compact well-ordered space

Let `K` be a complete, well-founded linear order with a successor function, carrying the order
topology (for instance `[0, ω₁]`). For a continuous `f : K → ℝ` we prove:

* `TopologyByExample.CpOrdinal.finite_jumps`: for each `η > 0` only finitely many `i` have
  `η < |f (succ i) - f i|`;
* `TopologyByExample.CpOrdinal.exists_step_approx`: `f` is uniformly approximated within any
  `δ > 0` by a step function `stepFn F q`, whose cuts `F` form a finite set of points where
  `f` jumps (`f (succ i) ≠ f i`) and whose values `q` are rational.

Both rest on a compactness argument: the pairs `(s, t)` with `η ≤ |f s - f t|` form a compact
subset of `K × K`, and each is separated by an initial segment `Iic j` (which is clopen), so
finitely many such segments separate all of them. A pair `s < t` with `f s ≠ f t` is separated
by a point `j` with `s ≤ j < t` at which `f` jumps: the first point after `s` where `f` changes
value is a successor `succ j`, because at a limit point continuity forbids a change.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.CpOrdinal

open Set

variable {K : Type*} [CompleteLinearOrder K] [SuccOrder K]
  [TopologicalSpace K] [OrderTopology K]

/-- Initial segments `Iic i` are open in a successor order with the order topology. -/
theorem isOpen_Iic' (i : K) : IsOpen (Iic i) := by
  by_cases h : IsMax i
  · have : Iic i = univ := eq_univ_of_forall fun x => h.eq_top ▸ le_top
    rw [this]; exact isOpen_univ
  · rw [← Order.Iio_succ_of_not_isMax h]; exact isOpen_Iio

/-- The set of pairs separated by the cut at `j` is open. -/
theorem isOpen_sep (j : K) : IsOpen {p : K × K | (p.1 ≤ j) ≠ (p.2 ≤ j)} := by
  have : {p : K × K | (p.1 ≤ j) ≠ (p.2 ≤ j)} =
      (Iic j ×ˢ (Iic j)ᶜ) ∪ ((Iic j)ᶜ ×ˢ Iic j) := by
    ext ⟨a, b⟩
    simp only [mem_union, mem_prod, mem_Iic, mem_compl_iff]
    by_cases ha : a ≤ j <;> by_cases hb : b ≤ j <;> simp [ha, hb]
  rw [this]
  exact ((isOpen_Iic' j).prod isClosed_Iic.isOpen_compl).union
    (isClosed_Iic.isOpen_compl.prod (isOpen_Iic' j))

/-- Compact separation: if every pair with `η ≤ |f s - f t|` is separated by a cut in `J`, then
finitely many cuts in `J` suffice. -/
theorem exists_finite_sep (f : K → ℝ) (hf : Continuous f) (η : ℝ) (J : Set K)
    (hJ : ∀ s t, η ≤ |f s - f t| → ∃ j ∈ J, (s ≤ j) ≠ (t ≤ j)) :
    ∃ F : Finset K, (↑F : Set K) ⊆ J ∧
      ∀ s t, η ≤ |f s - f t| → ∃ j ∈ F, (s ≤ j) ≠ (t ≤ j) := by
  have hC : IsClosed {p : K × K | η ≤ |f p.1 - f p.2|} :=
    isClosed_le continuous_const
      ((hf.comp continuous_fst).sub (hf.comp continuous_snd)).abs
  obtain ⟨b, hbJ, hbfin, hcov⟩ := hC.isCompact.elim_finite_subcover_image
    (b := J) (c := fun j => {p : K × K | (p.1 ≤ j) ≠ (p.2 ≤ j)})
    (fun j _ => isOpen_sep j) (fun p hp => by
      obtain ⟨j, hj, hs⟩ := hJ p.1 p.2 hp
      exact mem_biUnion hj hs)
  refine ⟨hbfin.toFinset, by simpa using hbJ, fun s t hst => ?_⟩
  obtain ⟨j, hj, hs⟩ := mem_iUnion₂.1 (hcov (show (s, t) ∈ _ from hst))
  exact ⟨j, by simpa using hj, hs⟩

/-- Only finitely many jumps of a continuous function exceed a given positive size. -/
theorem finite_jumps (f : K → ℝ) (hf : Continuous f) (η : ℝ) (hη : 0 < η) :
    {i : K | η < |f (Order.succ i) - f i|}.Finite := by
  obtain ⟨F, -, hF⟩ := exists_finite_sep f hf η univ (fun s t hst => by
    have hne : s ≠ t := by
      rintro rfl; simp at hst; linarith
    rcases lt_or_gt_of_ne hne with h | h
    · exact ⟨s, mem_univ _, by simp [not_le.2 h]⟩
    · exact ⟨t, mem_univ _, by simp [not_le.2 h]⟩)
  refine F.finite_toSet.subset fun i hi => ?_
  have hi : η < |f (Order.succ i) - f i| := hi
  have hmax : ¬IsMax i := fun h => by rw [h.succ_eq] at hi; simp at hi; linarith
  obtain ⟨j, hjF, hsep⟩ := hF (Order.succ i) i hi.le
  by_cases h1 : Order.succ i ≤ j
  · have : i ≤ j := (Order.le_succ i).trans h1
    simp [h1, this] at hsep
  · have h2 : i ≤ j := by by_contra h2; simp [h1, h2] at hsep
    have : j ≤ i := Order.le_of_lt_succ (not_le.1 h1)
    exact (le_antisymm this h2) ▸ hjF

variable [WellFoundedLT K]

/-- First change: if `s < t` and `f s ≠ f t`, then `f` jumps at some `j` with `s ≤ j < t`. -/
theorem exists_jump_between (f : K → ℝ) (hf : Continuous f) {s t : K} (hst : s < t)
    (hne : f s ≠ f t) : ∃ j, s ≤ j ∧ j < t ∧ f (Order.succ j) ≠ f j := by
  set A : Set K := {x | s < x ∧ x ≤ t ∧ f x ≠ f s} with hA
  have hAne : A.Nonempty := ⟨t, hst, le_rfl, Ne.symm hne⟩
  set β := sInf A
  have hβ : β ∈ A := csInf_mem hAne
  have hmin : ∀ x ∈ A, β ≤ x := fun x hx => sInf_le hx
  obtain ⟨hsβ, hβt, hfβ⟩ := hβ
  -- below `β` (and above `s`) the function is constant
  have hconst : ∀ x, s < x → x < β → f x = f s := fun x h1 h2 => by
    by_contra h
    exact absurd (hmin x ⟨h1, h2.le.trans hβt, h⟩) (not_le.2 h2)
  by_cases hcov : ∃ j, j ⋖ β
  · obtain ⟨j, hj⟩ := hcov
    have hsucc : Order.succ j = β := hj.succ_eq
    have hsj : s ≤ j := Order.le_of_lt_succ (hsucc ▸ hsβ)
    have hfj : f j = f s := by
      rcases hsj.eq_or_lt with h | h
      · rw [h]
      · exact hconst j h hj.lt
    exact ⟨j, hsj, hj.lt.trans_le hβt, by rw [hsucc, hfj]; exact hfβ⟩
  · push Not at hcov
    have hbetween : ∀ b, b < β → ∃ y, b < y ∧ y < β := fun b hb => by
      by_contra h
      push Not at h
      exact hcov b ⟨hb, fun y h1 h2 => absurd (h y h1) (not_le.2 h2)⟩
    have hlub : IsLUB (Ioo s β) β := by
      refine ⟨fun x hx => hx.2.le, fun b hb => ?_⟩
      by_contra hbβ
      push Not at hbβ
      obtain ⟨y, hy1, hy2⟩ := hbetween (max b s) (max_lt hbβ hsβ)
      exact absurd (hb ⟨(le_max_right b s).trans_lt hy1, hy2⟩)
        (not_le.2 ((le_max_left b s).trans_lt hy1))
    obtain ⟨y, hy1, hy2⟩ := hbetween s hsβ
    have hcl : β ∈ closure (Ioo s β) := hlub.mem_closure ⟨y, hy1, hy2⟩
    have : f β ∈ closure ({f s} : Set ℝ) :=
      map_mem_closure hf hcl fun x hx => hconst x hx.1 hx.2
    rw [closure_singleton] at this
    exact absurd this hfβ

/-- step function: the `n`-th entry of `q`, `n` = number of cuts of `F` strictly below `x`. -/
noncomputable def stepFn (F : Finset K) (q : List ℚ) (x : K) : ℝ :=
  ((q.getD ((F.filter (· < x)).card) 0 : ℚ) : ℝ)

/-- Uniform approximation of a continuous function by a rational step function whose cuts are
jumps of the function. -/
theorem exists_step_approx (f : K → ℝ) (hf : Continuous f) (δ : ℝ) (hδ : 0 < δ) :
    ∃ (F : Finset K) (q : List ℚ), (∀ i ∈ F, f (Order.succ i) ≠ f i) ∧
      ∀ x, |f x - stepFn F q x| < δ := by
  obtain ⟨F, hFJ, hF⟩ := exists_finite_sep f hf (δ / 2) {j | f (Order.succ j) ≠ f j}
    (fun s t hst => by
      have hne : f s ≠ f t := by
        intro h; rw [h, sub_self, abs_zero] at hst; linarith
      rcases lt_trichotomy s t with h | rfl | h
      · obtain ⟨j, h1, h2, h3⟩ := exists_jump_between f hf h hne
        exact ⟨j, h3, by simp [h1, not_le.2 h2]⟩
      · exact absurd rfl hne
      · obtain ⟨j, h1, h2, h3⟩ := exists_jump_between f hf h (Ne.symm hne)
        exact ⟨j, h3, by simp [h1, not_le.2 h2]⟩)
  set cnt : K → ℕ := fun x => (F.filter (· < x)).card with hcnt
  -- points below the same number of cuts are not separated by any cut
  have hle : ∀ x y, x ≤ y → cnt x = cnt y → ∀ j ∈ F, x ≤ j → j < y → False := by
    intro x y hxy hc j hj hxj hjy
    have hsub : F.filter (· < x) ⊆ F.filter (· < y) := fun i hi => by
      simp only [Finset.mem_filter] at hi ⊢
      exact ⟨hi.1, hi.2.trans_le hxy⟩
    have heq := Finset.eq_of_subset_of_card_le hsub (le_of_eq hc.symm)
    have : j ∈ F.filter (· < y) := Finset.mem_filter.2 ⟨hj, hjy⟩
    rw [← heq, Finset.mem_filter] at this
    exact absurd this.2 (not_lt.2 hxj)
  have hkey : ∀ x y, cnt x = cnt y → |f x - f y| < δ / 2 := by
    intro x y hc
    by_contra h
    obtain ⟨j, hj, hsep⟩ := hF x y (not_lt.1 h)
    rcases le_total x y with hxy | hyx
    · by_cases hy : y ≤ j
      · simp [hy, hxy.trans hy] at hsep
      · have hx : x ≤ j := by by_contra hx; simp [hx, hy] at hsep
        exact hle x y hxy hc j hj hx (not_le.1 hy)
    · by_cases hx : x ≤ j
      · simp [hx, hyx.trans hx] at hsep
      · have hy : y ≤ j := by by_contra hy; simp [hx, hy] at hsep
        exact hle y x hyx hc.symm j hj hy (not_le.1 hx)
  have hval : ∀ c : ℕ, ∃ r : ℚ, ∀ x, cnt x = c → |f x - r| < δ := by
    intro c
    by_cases h : ∃ y, cnt y = c
    · obtain ⟨y, hy⟩ := h
      obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show f y - δ / 2 < f y + δ / 2 by linarith)
      refine ⟨r, fun x hx => ?_⟩
      have h1 := hkey x y (hx.trans hy.symm)
      have h2 : |f y - r| < δ / 2 := abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩
      calc |f x - r| = |(f x - f y) + (f y - r)| := by ring_nf
        _ ≤ |f x - f y| + |f y - r| := abs_add_le _ _
        _ < δ := by linarith
    · push Not at h
      exact ⟨0, fun x hx => absurd hx (h x)⟩
  choose r hr using hval
  refine ⟨F, (List.range (F.card + 1)).map r, fun i hi => hFJ hi, fun x => ?_⟩
  have hlt : (F.filter (· < x)).card < F.card + 1 :=
    Nat.lt_succ_of_le (Finset.card_filter_le _ _)
  have : stepFn F ((List.range (F.card + 1)).map r) x = (r (cnt x) : ℝ) := by
    simp [stepFn, hcnt, List.getD_eq_getElem?_getD, List.getElem?_range hlt]
  rw [this]
  exact hr _ x rfl

end TopologyByExample.CpOrdinal

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CpOmegaOnePlusOne.SigmaMetacompact
section _Consolidated_004

/-!
# `C_p([0, ω₁])` is hereditarily `σ`-metacompact

Throughout, `C_p(K)` is presented as the subtype `{f : K → ℝ // Continuous f}` of the product
`K → ℝ`; `TopologyByExample.PointwiseFunctionSpace.homeomorphSubtype` identifies it with
`TopologyByExample.PointwiseFunctionSpace K ℝ`.

## An abstract refinement criterion

Let `K` be a topological space, `ι` an index type, `Q` a countable type, `a c : ι → K` two families
of points and `σ : Finset ι → Q → K → ℝ` a family of "model" functions. Suppose that

* for every continuous `f : K → ℝ` and every `η > 0`, only finitely many indices `i` have
  `η < |f (a i) - f (c i)|`; and
* every continuous `f : K → ℝ` is uniformly approximated within any `δ > 0` by some model
  `σ F q`, where `F` is a finite set of indices with `f (a i) ≠ f (c i)` for every `i ∈ F`.

Then every subspace `S` of `C_p(K)` is `σ`-metacompact (`isSigmaMetacompact_of_approx`).

The proof refines an open cover as follows. Each `f ∈ S` lies in a member `U_f` of the cover,
which contains every `g ∈ S` uniformly within some `ρ_f > 0` of `f` (an open set of the product
topology contains a basic cylinder). Pick `n_f` with `2 / (n_f + 1) < ρ_f`, a model `σ F_f q_f`
within `1 / (n_f + 1)` of `f`, and `k_f` with `1 / (k_f + 1) < |f (a i) - f (c i)|` for `i ∈ F_f`.
For each realised tuple `(n, k, q, F)` fix a representative `h`, and take the open set of `g ∈ U_h`
with `1 / (k + 1) < |g (a i) - g (c i)|` for all `i ∈ F`. Grouping these sets by the countably many
keys `(n, k, q)` gives the layers. They cover `S` since `f` and its representative are both close
to the same model. Each layer is point-finite: a point `g` can only lie in sets whose `F` is
contained in the finite set of indices where `g` jumps by more than `1 / (k + 1)`.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

## `C_p([0, ω₁])`

Let `K = [0, ω₁]`, the one-point compactification of the countable ordinals. Every subspace of
the pointwise function space `C_p(K)` is `σ`-metacompact, while `C_p(K)` itself is not Lindelöf.

Hereditary `σ`-metacompactness of `C_p(K)` is a special case of Corollary 1.7 of A. Dow,
H. Junnila and J. Pelant, *Weak covering properties of weak topologies*, Proc. London Math. Soc.
(3) 75 (1997), 349–368 (read in the authors' manuscript): for every tree `T` whose bounded chains
have suprema, the function space of the one-point compactification of `T` is hereditarily
`σ`-metacompact; the chain `[0, ω₁)` is such a tree. The proof here does not follow the
sheltering-base argument of that paper. Each continuous function on `K` has only finitely many
jumps `|f (i + 1) - f i|` above any positive threshold, and is uniformly approximated by a step
function with rational values whose cuts are finitely many positive jumps of `f`; layers indexed
by the precision, the threshold and the rational values give the refinement. This argument was
proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and
checked by the agents and by Lean. The failure of the Lindelöf property comes from the
uncountable closed discrete set of indicators of the initial intervals `[0, i]`, `i < ω₁`.
Not claimed as new; not checked by a human.

## Main statements

* `TopologyByExample.CpOrdinal.isSigmaMetacompact_cpSpace_subset`: every subspace of
  `C_p([0, ω₁])` is `σ`-metacompact.
* `TopologyByExample.CpOrdinal.isSigmaMetacompact_cpSpace`: `C_p([0, ω₁])` is `σ`-metacompact.
* `TopologyByExample.CpOrdinal.isSigmaMetacompact_of_homeomorph`: invariance under homeomorphisms.
* `TopologyByExample.CpOrdinal.sigmaMetacompact_pointwiseFunctionSpace`,
  `TopologyByExample.CpOrdinal.sigmaMetacompact_subset_pointwiseFunctionSpace`: the same for
  `PointwiseFunctionSpace (OnePoint OmegaOne) ℝ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CpOrdinal

/-- Evaluation at a point is continuous on a subspace of `C_p(K)`. -/
theorem continuous_cpEval {K : Type*} [TopologicalSpace K] (S : Set {f : K → ℝ // Continuous f})
    (x : K) :
    Continuous fun w : ↥S => w.val.val x :=
  (continuous_apply x).comp (continuous_subtypeVal.comp continuous_subtypeVal)

/-- An open set of a subspace of `C_p(K)` contains, around each of its points, all points of
the subspace that are uniformly close to it. -/
theorem exists_uniform_ball {K : Type*} [TopologicalSpace K] {S : Set {f : K → ℝ // Continuous f}}
    {U : Set ↥S} (hU : IsOpen U) {z : ↥S} (hz : z ∈ U) :
    ∃ ρ : ℝ, 0 < ρ ∧ ∀ w : ↥S, (∀ x, |w.val.val x - z.val.val x| < ρ) → w ∈ U := by
  have h1 : IsInducing fun f : {f : K → ℝ // Continuous f} => f.val := ⟨rfl⟩
  have hind : IsInducing fun w : ↥S => w.val.val := h1.comp IsInducing.subtypeVal
  obtain ⟨O, hO, rfl⟩ := hind.isOpen_iff.1 hU
  have hmem : O ∈ 𝓝 z.val.val := hO.mem_nhds hz
  rw [nhds_pi, Filter.mem_pi] at hmem
  obtain ⟨I, hI, t, ht, hIO⟩ := hmem
  have hev : ∀ᶠ ρ in 𝓝[>] (0 : ℝ), 0 < ρ ∧ ∀ i ∈ I, Metric.ball (z.val.val i) ρ ⊆ t i := by
    have h0 : ∀ᶠ ρ in 𝓝[>] (0 : ℝ), 0 < ρ := self_mem_nhdsWithin
    refine h0.and ((Filter.eventually_all_finite hI).2 fun i _ => ?_)
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (ht i)
    filter_upwards [Ioo_mem_nhdsGT hε] with ρ hρ
    exact (Metric.ball_subset_ball hρ.2.le).trans hball
  obtain ⟨ρ, hρ, hsub⟩ := hev.exists
  refine ⟨ρ, hρ, fun w hw => hIO fun i hi => hsub i hi ?_⟩
  rw [Metric.mem_ball, Real.dist_eq]
  exact hw i

/-- For finitely many positive reals there is `k` with `1 / (k + 1)` below all of them. -/
theorem exists_nat_one_div_lt_of_finset {ι : Type*} (F : Finset ι) (d : ι → ℝ)
    (hd : ∀ i ∈ F, 0 < d i) : ∃ k : ℕ, ∀ i ∈ F, 1 / ((k : ℝ) + 1) < d i :=
  ((Filter.eventually_all_finset F).2 fun i hi =>
    tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds (hd i hi))).exists

/-- **Abstract refinement criterion.** If every continuous function on `K` has only finitely many
jumps `|f (a i) - f (c i)|` above any positive threshold, and is uniformly approximated by models
`σ F q` built from finitely many of its nonzero jumps and a parameter from a countable type, then
every subspace of `C_p(K)` is `σ`-metacompact. -/
theorem isSigmaMetacompact_of_approx {K ι Q : Type*} [TopologicalSpace K] [Countable Q]
    (a c : ι → K) (σ : Finset ι → Q → K → ℝ)
    (hfin : ∀ f : K → ℝ, Continuous f → ∀ η : ℝ, 0 < η → {i | η < |f (a i) - f (c i)|}.Finite)
    (happrox : ∀ f : K → ℝ, Continuous f → ∀ δ : ℝ, 0 < δ → ∃ (F : Finset ι) (q : Q),
      (∀ i ∈ F, f (a i) ≠ f (c i)) ∧ ∀ x, |f x - σ F q x| < δ)
    (S : Set {f : K → ℝ // Continuous f}) : SigmaMetacompact ↥S := by
  intro 𝒰 h𝒰o h𝒰c
  rcases isEmpty_or_nonempty ↥S with hS | hS
  · exact ⟨fun _ => ∅, fun _ => ⟨by simp, fun z => isEmptyElim z⟩,
      Set.eq_univ_of_forall isEmptyElim⟩
  have hU : ∀ z : ↥S, ∃ U ∈ 𝒰, z ∈ U := fun z => by
    have : z ∈ ⋃₀ 𝒰 := h𝒰c ▸ Set.mem_univ z
    simpa using this
  choose U hU𝒰 hzU using hU
  choose ρ hρpos hρball using fun z => exists_uniform_ball (h𝒰o _ (hU𝒰 z)) (hzU z)
  have hn : ∀ z, ∃ n : ℕ, 2 / ((n : ℝ) + 1) < ρ z := fun z => by
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos (hρpos z))
    refine ⟨n, ?_⟩
    have : 2 / ((n : ℝ) + 1) = 2 * (1 / ((n : ℝ) + 1)) := by ring
    rw [this]
    linarith
  choose n hn using hn
  choose F q hFne hFapprox using
    fun z : ↥S => happrox z.val.val z.val.property (1 / ((n z : ℝ) + 1)) (by positivity)
  choose k hk using fun z : ↥S => exists_nat_one_div_lt_of_finset (F z)
    (fun i => |z.val.val (a i) - z.val.val (c i)|)
    fun i hi => abs_pos.2 (sub_ne_zero.2 (hFne z i hi))
  let t : ↥S → ℕ × ℕ × Q × Finset ι := fun z => (n z, k z, q z, F z)
  let W : ℕ × ℕ × Q × Finset ι → Set ↥S := fun τ =>
    U (Function.invFun t τ) ∩
      ⋂ i ∈ τ.2.2.2, {w | 1 / ((τ.2.1 : ℝ) + 1) < |w.val.val (a i) - w.val.val (c i)|}
  let _ : Encodable (ℕ × ℕ × Q) := Encodable.ofCountable _
  refine ⟨fun m => {V | ∃ z : ↥S, Encodable.decode m = some (n z, k z, q z) ∧ V = W (t z)},
    fun m => ⟨?_, ?_⟩, ?_⟩
  · rintro V ⟨z, -, rfl⟩
    refine ⟨(h𝒰o _ (hU𝒰 _)).inter (isOpen_biInter_finset fun i _ => ?_), _, hU𝒰 _,
      Set.inter_subset_left⟩
    exact isOpen_lt continuous_const
      ((continuous_cpEval S (a i)).sub (continuous_cpEval S (c i))).abs
  · intro z
    rcases hm : (Encodable.decode m : Option (ℕ × ℕ × Q)) with _ | ⟨n0, k0, q0⟩
    · refine Set.finite_empty.subset ?_
      rintro V ⟨⟨w, hw, -⟩, -⟩
      simp [hm] at hw
    · let J : Set ι := {i | 1 / ((k0 : ℝ) + 1) < |z.val.val (a i) - z.val.val (c i)|}
      have hJ : J.Finite := hfin _ z.val.property _ (by positivity)
      have hFJ : {G : Finset ι | (G : Set ι) ⊆ J}.Finite :=
        hJ.finite_subsets.preimage Finset.coe_injective.injOn
      refine (hFJ.image fun G => W (n0, k0, q0, G)).subset ?_
      rintro V ⟨⟨w, hw, rfl⟩, hzV⟩
      simp only [hm, Option.some.injEq, Prod.mk.injEq] at hw
      obtain ⟨rfl, rfl, rfl⟩ := hw
      exact ⟨F w, fun i hi => Set.mem_iInter₂.1 hzV.2 i hi, rfl⟩
  · refine Set.eq_univ_of_forall fun z =>
      Set.mem_iUnion.2 ⟨Encodable.encode (n z, k z, q z), ?_⟩
    have hr : t (Function.invFun t (t z)) = t z := Function.invFun_eq ⟨z, rfl⟩
    set r := Function.invFun t (t z) with hr_def
    simp only [t, Prod.mk.injEq] at hr
    obtain ⟨hn', -, hq', hF'⟩ := hr
    refine ⟨W (t z), ⟨z, Encodable.encodek _, rfl⟩, hρball r z fun x => ?_,
      Set.mem_iInter₂.2 fun i hi => hk z i hi⟩
    have e1 := hFapprox z x
    have e2 := hFapprox r x
    have e3 := hn r
    rw [hF', hq', hn'] at e2
    rw [hn'] at e3
    have e4 := abs_sub_le (z.val.val x) (σ (F z) (q z) x) (r.val.val x)
    rw [abs_sub_comm (σ (F z) (q z) x)] at e4
    have e5 : 2 / ((n z : ℝ) + 1) = 1 / ((n z : ℝ) + 1) + 1 / ((n z : ℝ) + 1) := by ring
    linarith


/-- **Dow–Junnila–Pelant.** Every subspace of `C_p([0, ω₁])` is `σ`-metacompact. -/
theorem isSigmaMetacompact_cpSpace_subset (S : Set {f : OnePoint OmegaOne → ℝ // Continuous f}) :
    SigmaMetacompact ↥S := by
  set e := OmegaOnePlusOne.homeomorphWithTop
  refine isSigmaMetacompact_of_approx (fun i ↦ e.symm (Order.succ i)) (fun i ↦ e.symm i)
    (fun F q x ↦ stepFn F q (e x)) (fun f hf η hη ↦ ?_) (fun f hf δ hδ ↦ ?_) S
  · exact finite_jumps (f ∘ e.symm) (hf.comp e.symm.continuous) η hη
  · obtain ⟨F, q, hF, hq⟩ := exists_step_approx (f ∘ e.symm) (hf.comp e.symm.continuous) δ hδ
    exact ⟨F, q, hF, fun x ↦ by simpa using hq (e x)⟩

/-- `σ`-metacompactness is invariant under homeomorphisms. -/
theorem isSigmaMetacompact_of_homeomorph {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    (hY : SigmaMetacompact Y) (e : Y ≃ₜ Z) : SigmaMetacompact Z := by
  intro 𝒰 h𝒰 hcov
  obtain ⟨𝒱, h𝒱, hcov'⟩ := hY ((e ⁻¹' ·) '' 𝒰)
    (by rintro _ ⟨U, hU, rfl⟩; exact (h𝒰 U hU).preimage e.continuous)
    (by rw [Set.sUnion_image, ← Set.preimage_sUnion, hcov, Set.preimage_univ])
  refine ⟨fun n ↦ (e '' ·) '' 𝒱 n, fun n ↦ ⟨?_, fun z ↦ ?_⟩, ?_⟩
  · rintro _ ⟨V, hV, rfl⟩
    obtain ⟨hVo, _, ⟨U, hU, rfl⟩, hVU⟩ := (h𝒱 n).1 V hV
    exact ⟨e.isOpenMap V hVo, U, hU, by
      rw [Set.image_subset_iff]; exact hVU⟩
  · refine ((h𝒱 n).2 (e.symm z)).image (e '' ·) |>.subset ?_
    rintro _ ⟨⟨V, hV, rfl⟩, hz⟩
    refine ⟨V, ⟨hV, ?_⟩, rfl⟩
    obtain ⟨y, hy, rfl⟩ := hz
    simpa using hy
  · refine Set.eq_univ_of_forall fun z ↦ ?_
    obtain ⟨_, ⟨n, rfl⟩, h⟩ := (Set.eq_univ_iff_forall.1 hcov' (e.symm z))
    obtain ⟨V, hV, hzV⟩ := h
    exact Set.mem_iUnion.2 ⟨n, ⟨e '' V, ⟨V, hV, rfl⟩, ⟨e.symm z, hzV, by simp⟩⟩⟩

/-- `C_p([0, ω₁])` is `σ`-metacompact. -/
theorem isSigmaMetacompact_cpSpace : SigmaMetacompact {f : OnePoint OmegaOne → ℝ // Continuous f} :=
  isSigmaMetacompact_of_homeomorph (isSigmaMetacompact_cpSpace_subset Set.univ)
    (Homeomorph.Set.univ _)

/-- `C_p([0, ω₁])`, as the library's pointwise function space, is `σ`-metacompact. -/
theorem sigmaMetacompact_pointwiseFunctionSpace :
    SigmaMetacompact (PointwiseFunctionSpace (OnePoint OmegaOne) ℝ) :=
  isSigmaMetacompact_of_homeomorph isSigmaMetacompact_cpSpace
    PointwiseFunctionSpace.homeomorphSubtype.symm

/-- Every subspace of `C_p([0, ω₁])`, as the library's pointwise function space, is
`σ`-metacompact. -/
theorem sigmaMetacompact_subset_pointwiseFunctionSpace
    (S : Set (PointwiseFunctionSpace (OnePoint OmegaOne) ℝ)) : SigmaMetacompact ↥S :=
  isSigmaMetacompact_of_homeomorph
    (isSigmaMetacompact_cpSpace_subset (PointwiseFunctionSpace.homeomorphSubtype '' S))
    (PointwiseFunctionSpace.homeomorphSubtype.image S).symm

end TopologyByExample.CpOrdinal

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CpOmegaOnePlusOne.Metacompact
section _Consolidated_005

/-!
# `C_p([0, ω₁])` is metacompact

Let `K` be a complete linear order with a successor function and the order topology (for
instance `[0, ω₁]`), and let `X` be homeomorphic to `K`. We show that if `C_p(X)` is
`σ`-metacompact then it is metacompact (`TopologyByExample.CpOrdinal.metacompact_of_sigma`), and
so `C_p([0, ω₁])` is metacompact (`TopologyByExample.CpOrdinal.metacompact_cp`).

* *Finite cut tests.* For `g ∈ C_p(X)` and `ε > 0` there is an open neighbourhood `V` of `g`
  such that every `f ∈ V` controls the oscillation of `g`: for all `s, t` there are `u, v` in the
  interval between `s` and `t` with `|g s - g t| ≤ |f u - f v| + 4ε`. It tests `f` at the bottom
  point and at both sides of finitely many cuts.
* *Limits.* Functions whose tests contain a fixed point lie in a common bounded product. When the
  errors tend to zero, the interval estimate makes every pointwise limit continuous.
* *Refinement.* Shrink an increasing sequence of open sets using the least layer containing each
  centre. A point meeting unboundedly many shrunk layers would force the centres to have a
  continuous limit, contradicting the open cover.

As before, `C_p(X)` is presented as the subtype `{f : X → ℝ // Continuous f}` of `X → ℝ`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.CpOrdinal

section Cuts

variable {K X : Type} [CompleteLinearOrder K] [SuccOrder K]
  [TopologicalSpace K] [OrderTopology K] [TopologicalSpace X]

/-- An estimate on the oscillation over the entire interval between two arguments. -/
def Controlled (f g : K → ℝ) (ε : ℝ) : Prop :=
  ∀ s t, ∃ u ∈ uIcc s t, ∃ v ∈ uIcc s t,
    |g s - g t| ≤ |f u - f v| + 4 * ε

omit [TopologicalSpace K] [OrderTopology K] in
private theorem cut_estimate {g f : K → ℝ} {ε : ℝ} (F : Finset K)
    (hF : ∀ a b, a ≤ b → |g a - g b| ≥ ε → ∃ i ∈ F, a ≤ i ∧ i < b)
    (h : ∀ i ∈ F, |f i - g i| < ε ∧ |f (Order.succ i) - g (Order.succ i)| < ε)
    (hε : 0 < ε) (s t : K) (hst : s ≤ t) :
    ∃ u ∈ Icc s t, ∃ v ∈ Icc s t, |g s - g t| ≤ |f u - f v| + 4 * ε := by
  let A := F.filter fun i => s ≤ i ∧ i < t
  by_cases hA : A.Nonempty
  · let i := A.min' hA
    let j := A.max' hA
    have hi : i ∈ A := A.min'_mem hA
    have hj : j ∈ A := A.max'_mem hA
    obtain ⟨hiF, hsi, hit⟩ := Finset.mem_filter.mp hi
    obtain ⟨hjF, hsj, hjt⟩ := Finset.mem_filter.mp hj
    have hit' : Order.succ j ≤ t := Order.succ_le_of_lt hjt
    have hgi : |g s - g i| < ε := by
      by_contra! hn
      obtain ⟨k, hk, hsk, hki⟩ := hF s i hsi hn
      exact hki.not_ge (A.min'_le _ (Finset.mem_filter.mpr ⟨hk, hsk, hki.trans hit⟩))
    have hgj : |g (Order.succ j) - g t| < ε := by
      by_contra! hn
      obtain ⟨k, hk, hjk, hkt⟩ := hF _ t hit' hn
      have hlt := Order.lt_succ_of_not_isMax (not_isMax_of_lt hjt)
      exact (hlt.trans_le hjk).not_ge
        (A.le_max' _ (Finset.mem_filter.mpr ⟨hk, hsj.trans (Order.le_succ j) |>.trans hjk, hkt⟩))
    refine ⟨i, ⟨hsi, hit.le⟩, Order.succ j, ⟨hsj.trans (Order.le_succ _), hit'⟩, ?_⟩
    have h₁ := abs_lt.mp hgi
    have h₂ := abs_lt.mp hgj
    have h₃ := abs_lt.mp (h i hiF).1
    have h₄ := abs_lt.mp (h j hjF).2
    have h₅ := abs_le.mp (le_refl |f i - f (Order.succ j)|)
    exact abs_le.mpr ⟨by linarith, by linarith⟩
  · have hst' : |g s - g t| < ε := by
      by_contra! hn
      obtain ⟨i, hi, hs, ht⟩ := hF s t hst hn
      exact hA ⟨i, Finset.mem_filter.mpr ⟨hi, hs, ht⟩⟩
    exact ⟨s, left_mem_Icc.mpr hst, s, left_mem_Icc.mpr hst,
      by rw [sub_self, abs_zero]; linarith⟩

/-- Choose a pointwise open test at `g` with precision `ε`. -/
theorem exists_test (e : K ≃ₜ X) (g : {f : X → ℝ // Continuous f}) {ε : ℝ} (hε : 0 < ε) :
    ∃ V : Set {f : X → ℝ // Continuous f}, IsOpen V ∧ g ∈ V ∧
      ∀ f ∈ V, |f.val (e ⊥) - g.val (e ⊥)| < ε ∧
        Controlled (f.val ∘ e) (g.val ∘ e) ε := by
  classical
  let G := g.val ∘ e
  obtain ⟨F, _, hF⟩ := exists_finite_sep G (g.property.comp e.continuous) ε univ
    (fun s t h => by
      rcases lt_trichotomy s t with hst | hst | hst
      · exact ⟨s, mem_univ _, by simp [hst.not_ge]⟩
      · subst t; simp [hε.not_ge] at h
      · exact ⟨t, mem_univ _, by simp [hst.not_ge]⟩)
  have hsep (a b : K) (hab : a ≤ b) (h : |G a - G b| ≥ ε) :
      ∃ i ∈ F, a ≤ i ∧ i < b := by
    obtain ⟨i, hi, hne⟩ := hF a b h
    by_cases hai : a ≤ i
    · exact ⟨i, hi, hai, lt_of_not_ge fun hbi => hne (propext ⟨fun _ => hbi, fun _ => hai⟩)⟩
    · exact (hne (propext ⟨fun h => (hai h).elim, fun h => hab.trans h⟩)).elim
  let B (i : K) := {f : {f : X → ℝ // Continuous f} | |f.val (e i) - G i| < ε}
  have ho (i : K) : IsOpen (B i) := by
    have he : Continuous (fun f : {f : X → ℝ // Continuous f} => f.val (e i)) :=
      (continuous_apply (e i)).comp continuous_subtypeVal
    exact isOpen_lt (he.sub (continuous_const (y := G i))).abs continuous_const
  have hg (i : K) : g ∈ B i := by simpa [B, G] using hε
  refine ⟨B ⊥ ∩ ⋂ i ∈ F, B i ∩ B (Order.succ i), (ho _).inter
    (isOpen_biInter_finset fun i _ => (ho i).inter (ho _)),
    ⟨hg _, mem_iInter₂.mpr fun i _ => ⟨hg i, hg _⟩⟩, ?_⟩
  intro f hf
  have ht := cut_estimate (f := f.val ∘ e) F hsep (fun i hi => mem_iInter₂.mp hf.2 i hi) hε
  refine ⟨hf.1, fun s t => ?_⟩
  rcases le_total s t with h | h
  · rw [uIcc_of_le h]
    exact ht s t h
  · rw [uIcc_comm, uIcc_of_le h, abs_sub_comm (g.val ∘ e <| s)]
    exact ht t s h

end Cuts

section Limit

variable {K X : Type} [CompleteLinearOrder K] [TopologicalSpace K] [OrderTopology K]
  [TopologicalSpace X]

private theorem continuous_limit {l : Filter ℕ} [l.NeBot] {f h : K → ℝ}
    (hf : Continuous f) (g : ℕ → K → ℝ) (ε : ℕ → ℝ) (hε : Tendsto ε l (𝓝 0))
    (hc : ∀ n, Controlled f (g n) (ε n)) (ht : Tendsto g l (𝓝 h)) : Continuous h := by
  rw [continuous_iff_continuousAt]
  intro x
  apply Metric.tendsto_nhds.mpr
  intro δ hδ
  let U := {u | |f u - f x| < δ / 4}
  have hu : U ∈ 𝓝 x := by
    have hm := (hf.tendsto x).eventually (Metric.ball_mem_nhds _ (show 0 < δ / 4 by positivity))
    simpa only [U, Metric.mem_ball, Real.dist_eq, eventually_iff] using hm
  filter_upwards [ordConnectedComponent_mem_nhds.mpr hu] with y hy
  have hw : Tendsto (fun n => |g n x - g n y|) l (𝓝 |h x - h y|) :=
    ((tendsto_pi_nhds.mp ht x).sub (tendsto_pi_nhds.mp ht y)).abs
  have hb : |h x - h y| ≤ δ / 2 + 4 * 0 := by
    apply le_of_tendsto_of_tendsto hw
      (tendsto_const_nhds.add (tendsto_const_nhds.mul hε))
    refine Eventually.of_forall fun n => ?_
    obtain ⟨u, hu', v, hv', h⟩ := hc n x y
    have h₁ := abs_lt.mp (show |f u - f x| < δ / 4 from mem_ordConnectedComponent.mp hy hu')
    have h₂ := abs_lt.mp (show |f v - f x| < δ / 4 from mem_ordConnectedComponent.mp hy hv')
    have h₃ : |f u - f v| ≤ δ / 2 := abs_le.mpr ⟨by linarith, by linarith⟩
    exact h.trans (add_le_add_left h₃ _)
  rw [Real.dist_eq, abs_sub_comm]
  linarith

private theorem uniform_bound {f : K → ℝ} (hf : Continuous f) :
    ∃ M : ℝ, ∀ (g : K → ℝ) (ε : ℝ), ε ≤ 1 → |f ⊥ - g ⊥| < ε →
      Controlled f g ε → ∀ x, g x ∈ Icc (-M) M := by
  obtain ⟨M, hM⟩ := isCompact_univ.bddAbove_image hf.abs.continuousOn
  have hb (x : K) : -M ≤ f x ∧ f x ≤ M := abs_le.mp (hM (mem_image_of_mem _ (mem_univ x)))
  refine ⟨3 * M + 5, fun g ε hε h₀ hc x => ?_⟩
  obtain ⟨u, _, v, _, h⟩ := hc ⊥ x
  have hl : |f u - f v| ≤ 2 * M :=
    abs_le.mpr ⟨by linarith [hb u, hb v], by linarith [hb u, hb v]⟩
  have ht := abs_le.mp (h.trans (add_le_add_left hl _))
  exact ⟨by linarith [hb ⊥, abs_lt.mp h₀], by linarith [hb ⊥, abs_lt.mp h₀]⟩

/-- Every sequence of centers whose tests contain `f`, at vanishing precisions bounded
by one, has a pointwise ultrafilter limit in the continuous function space. -/
theorem centers_limit (e : K ≃ₜ X) (f : {f : X → ℝ // Continuous f})
    (g : ℕ → {f : X → ℝ // Continuous f}) (ε : ℕ → ℝ)
    (he : Tendsto ε atTop (𝓝 0)) (he' : ∀ n, ε n ≤ 1)
    (hc : ∀ n, |f.val (e ⊥) - (g n).val (e ⊥)| < ε n ∧
      Controlled (f.val ∘ e) ((g n).val ∘ e) (ε n)) :
    ∃ h : {f : X → ℝ // Continuous f},
      Tendsto g ((Ultrafilter.of (atTop : Filter ℕ)) : Filter ℕ) (𝓝 h) := by
  let l : Ultrafilter ℕ := Ultrafilter.of atTop
  let G : ℕ → K → ℝ := fun n => (g n).val ∘ e
  have hf := f.property.comp e.continuous
  obtain ⟨M, hM⟩ := uniform_bound hf
  have hcomp : IsCompact {h : K → ℝ | ∀ x, h x ∈ Icc (-M) M} :=
    isCompact_pi_infinite fun _ => isCompact_Icc
  obtain ⟨h, _, hh⟩ := hcomp.ultrafilter_le_nhds (l.map G) (le_principal_iff.mpr
    (show ∀ᶠ n in (l : Filter ℕ), ∀ x, G n x ∈ Icc (-M) M from
      Eventually.of_forall fun n => hM _ _ (he' n) (hc n).1 (hc n).2))
  have ht : Tendsto G (l : Filter ℕ) (𝓝 h) := hh
  have hcont := continuous_limit hf G ε (he.mono_left (Ultrafilter.of_le _))
    (fun n => (hc n).2) ht
  refine ⟨⟨h ∘ e.symm, hcont.comp e.symm.continuous⟩, ?_⟩
  apply tendsto_subtype_rng.mpr
  apply tendsto_pi_nhds.mpr
  intro x
  simpa only [G, comp_apply, e.apply_symm_apply] using tendsto_pi_nhds.mp ht (e.symm x)

end Limit

section Refinement

variable {K X : Type} [CompleteLinearOrder K] [SuccOrder K]
  [TopologicalSpace K] [OrderTopology K] [TopologicalSpace X]

private theorem shrink (e : K ≃ₜ X) (U : ℕ → Set {f : X → ℝ // Continuous f})
    (ho : ∀ n, IsOpen (U n))
    (hc : ∀ f, ∃ n, f ∈ U n) :
    ∃ W : ℕ → Set {f : X → ℝ // Continuous f}, (∀ n, IsOpen (W n)) ∧ (∀ n, W n ⊆ U n) ∧
      (∀ f, ∃ n, f ∈ W n) ∧ ∀ f, {n | f ∈ W n}.Finite := by
  classical
  let r (g : {f : X → ℝ // Continuous f}) := Nat.find (hc g)
  let ε (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  choose V hv hmem ht using fun g : {f : X → ℝ // Continuous f} =>
    exists_test e g (show 0 < ε (r g) by unfold ε; positivity)
  let W (n : ℕ) := U n ∩ ⋃ g : {g | r g = n}, V g.val
  refine ⟨W, fun n => (ho n).inter (isOpen_iUnion fun g => hv g.val),
    fun _ => inter_subset_left, fun g => ⟨r g, Nat.find_spec (hc g),
      mem_iUnion.mpr ⟨⟨g, rfl⟩, hmem g⟩⟩, fun f => ?_⟩
  by_contra hi
  have hbad (k : ℕ) : ∃ g, k < r g ∧ f ∈ V g := by
    obtain ⟨n, hn, hk⟩ := Set.Infinite.exists_gt hi k
    obtain ⟨g, hg⟩ := mem_iUnion.mp hn.2
    exact ⟨g.val, by rw [g.property]; exact hk, hg⟩
  choose g hg hw using hbad
  have hr : Tendsto (fun k => r (g k)) atTop atTop :=
    tendsto_atTop_mono (fun k => (hg k).le) tendsto_id
  have he : Tendsto (fun k => ε (r (g k))) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat.comp hr
  have he' (k : ℕ) : ε (r (g k)) ≤ 1 := by
    unfold ε
    exact div_le_one_of_le₀ (by simp) (by positivity)
  obtain ⟨h, hh⟩ := centers_limit e f g _ he he' (fun n => ht (g n) f (hw n))
  obtain ⟨n, hn⟩ := hc h
  have h1 := hh.eventually ((ho n).mem_nhds hn)
  have h2 := (eventually_ge_atTop n).filter_mono (Ultrafilter.of_le _)
  obtain ⟨k, hk, hnk⟩ := (h1.and h2).exists
  exact (hg k).not_ge ((Nat.find_min' (hc (g k)) hk).trans hnk)

/-- If the domain is homeomorphic to a complete linear order with a successor operation
and the order topology, σ-point-finite open refinements of covers of the pointwise
function space imply metacompactness of that space. -/
theorem metacompact_of_sigma (e : K ≃ₜ X) (hs : SigmaMetacompact {f : X → ℝ // Continuous f}) :
    MetacompactSpace {f : X → ℝ // Continuous f} := by
  classical
  constructor
  intro A ho hcov
  obtain ⟨V, hv, hV⟩ := hs A ho hcov
  let U (n : ℕ) := ⋃ j ≤ n, ⋃₀ V j
  have hu (n : ℕ) : IsOpen (U n) :=
    isOpen_iUnion fun j => isOpen_iUnion fun _ =>
      isOpen_sUnion fun v h => ((hv j).1 v h).1
  have hc (x : {f : X → ℝ // Continuous f}) : ∃ n, x ∈ U n := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (eq_univ_iff_forall.mp hV x)
    exact ⟨n, mem_iUnion₂.mpr ⟨n, le_rfl, hn⟩⟩
  obtain ⟨W, hw, hsub, hW, hfin⟩ := shrink e U hu hc
  let R := {v : Set {f : X → ℝ // Continuous f} | ∃ n j, j ≤ n ∧ ∃ w ∈ V j, v = W n ∩ w}
  refine ⟨R, ?_, eq_univ_iff_forall.mpr ?_, ?_, ?_⟩
  · rintro _ ⟨n, j, _, w, h, rfl⟩
    exact (hw n).inter ((hv j).1 w h).1
  · intro x
    obtain ⟨n, hn⟩ := hW x
    obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp (hsub n hn)
    obtain ⟨w, hw, hx⟩ := mem_sUnion.mp hx
    exact mem_sUnion.mpr ⟨W n ∩ w, ⟨n, j, hj, w, hw, rfl⟩, hn, hx⟩
  · intro x
    have hf : {v ∈ R | x ∈ v}.Finite := by
      refine ((hfin x).biUnion fun n _ => (finite_Iic n).biUnion fun j _ =>
        ((hv j).2 x).image (fun w => W n ∩ w)).subset ?_
      rintro v ⟨⟨n, j, hj, w, h, rfl⟩, hx, hw⟩
      exact mem_iUnion₂.mpr ⟨n, hx, mem_iUnion₂.mpr ⟨j, hj, w, ⟨h, hw⟩, rfl⟩⟩
    exact (hf.preimage (f := (Subtype.val : R → _)) Subtype.val_injective.injOn).subset
      fun v h => ⟨v.property, h⟩
  · rintro _ ⟨n, j, _, w, h, rfl⟩
    obtain ⟨u, hu, hsub⟩ := ((hv j).1 w h).2
    exact ⟨u, hu, inter_subset_right.trans hsub⟩

/-- The pointwise space of real-valued continuous functions on the first uncountable
ordinal with its endpoint is metacompact. -/
theorem metacompact_cp : MetacompactSpace {f : OnePoint OmegaOne → ℝ // Continuous f} :=
  metacompact_of_sigma OmegaOnePlusOne.homeomorphWithTop.symm isSigmaMetacompact_cpSpace

end Refinement

/-- `C_p([0, ω₁])`, as the library's pointwise function space, is metacompact. -/
theorem metacompactSpace_pointwiseFunctionSpace :
    MetacompactSpace (PointwiseFunctionSpace (OnePoint OmegaOne) ℝ) :=
  (Homeomorph.metacompactSpace_iff PointwiseFunctionSpace.homeomorphSubtype).2 metacompact_cp

end TopologyByExample.CpOrdinal

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.CpOmegaOnePlusOne.BoolValued
section _Consolidated_006

/-!
# The `{0, 1}`-valued functions on `[0, ω₁]`

For any space `X`, composing with the inclusion `{0, 1} → ℝ` is a closed embedding of
`C_p(X, {0, 1})` into `C_p(X)` (`TopologyByExample.CpOrdinal.isClosedEmbedding_boolToReal`).
For `X = [0, ω₁]` the indicators of the initial segments lie in its image, so
`C_p([0, ω₁], {0, 1})` is metacompact but not Lindelöf.

Both function spaces are presented as subtypes of the products `X → Bool` and `X → ℝ`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.CpOrdinal

/-- The inclusion `{0, 1} → ℝ`, sending `true` to `1` and `false` to `0`. -/
def boolDigit (b : Bool) : ℝ := if b then 1 else 0

/-- The inclusion `{0, 1} → ℝ` is a closed embedding. -/
theorem isClosedEmbedding_boolDigit : IsClosedEmbedding boolDigit :=
  (continuous_of_discreteTopology : Continuous boolDigit).isClosedEmbedding
    (by intro x y; cases x <;> cases y <;> simp [boolDigit])

variable {X : Type*} [TopologicalSpace X]

/-- A continuous `{0, 1}`-valued function, as a continuous real-valued function. -/
def boolToReal (f : {f : X → Bool // Continuous f}) : {f : X → ℝ // Continuous f} :=
  ⟨boolDigit ∘ f.val, isClosedEmbedding_boolDigit.continuous.comp f.property⟩

/-- The image of `boolToReal` consists of the functions with values in `{0, 1}`. -/
theorem range_boolToReal :
    range (boolToReal (X := X)) = {f | ∀ x, f.val x ∈ range boolDigit} := by
  ext f
  constructor
  · rintro ⟨g, rfl⟩ x
    exact mem_range_self _
  · intro hf
    choose g hg using (show ∀ x, ∃ b, boolDigit b = f.val x from hf)
    have he : boolDigit ∘ g = f.val := funext hg
    have hc : Continuous g :=
      isClosedEmbedding_boolDigit.isEmbedding.continuous_iff.mpr (he.symm ▸ f.property)
    exact ⟨⟨g, hc⟩, Subtype.ext he⟩

/-- `C_p(X, {0, 1})` is a closed subspace of `C_p(X)`. -/
theorem isClosedEmbedding_boolToReal : IsClosedEmbedding (boolToReal (X := X)) := by
  have hc : Continuous (boolToReal (X := X)) := by
    apply Continuous.subtype_mk
    exact continuous_pi fun x =>
      isClosedEmbedding_boolDigit.continuous.comp ((continuous_apply x).comp continuous_subtypeVal)
  have he : IsEmbedding (boolToReal (X := X)) :=
    IsEmbedding.of_comp (g := (Subtype.val : {f : X → ℝ // Continuous f} → X → ℝ)) hc
      continuous_subtypeVal
      ((IsEmbedding.piMap (fun _ : X => isClosedEmbedding_boolDigit.isEmbedding)).comp
        IsEmbedding.subtypeVal)
  refine ⟨he, ?_⟩
  rw [range_boolToReal, ofPred_forall]
  exact isClosed_iInter fun x =>
    isClosedEmbedding_boolDigit.isClosed_range.preimage (continuous_eval x)

/-- The indicators of the initial segments of `[0, ω₁]` are `{0, 1}`-valued. -/
theorem range_iicIndicator_subset :
    range iicIndicator ⊆ range (boolToReal (X := OnePoint OmegaOne)) := by
  rw [range_boolToReal]
  rintro _ ⟨i, rfl⟩ x
  obtain ⟨z, rfl⟩ := OmegaOnePlusOne.homeomorphWithTop.symm.surjective x
  rw [iicIndicator_apply]
  by_cases h : z ∈ Iic (i : WithTop OmegaOne)
  · exact ⟨true, by simp [h, boolDigit]⟩
  · exact ⟨false, by simp [h, boolDigit]⟩

/-- `C_p([0, ω₁], {0, 1})` is metacompact. -/
theorem metacompactSpace_cpBool :
    MetacompactSpace {f : OnePoint OmegaOne → Bool // Continuous f} :=
  let := metacompact_cp
  isClosedEmbedding_boolToReal.metacompactSpace

/-- `C_p([0, ω₁], {0, 1})` is not Lindelöf: the indicators of the initial segments form an
uncountable closed discrete subset. -/
theorem not_lindelofSpace_cpBool :
    ¬ LindelofSpace {f : OnePoint OmegaOne → Bool // Continuous f} := by
  intro hl
  have hi : IsLindelof (range iicIndicator) := by
    have hpre :=
      (isClosed_range_iicIndicator.preimage isClosedEmbedding_boolToReal.continuous).isLindelof
    have him := hpre.image isClosedEmbedding_boolToReal.continuous
    rwa [image_preimage_eq_of_subset range_iicIndicator_subset] at him
  obtain ⟨s, hs, hcov⟩ := hi.elim_countable_subcover isolating isOpen_isolating
    (by rintro _ ⟨i, rfl⟩; exact mem_iUnion.mpr ⟨i, iicIndicator_mem_isolating i⟩)
  refine not_countable_univ (hs.mono fun i _ => ?_)
  obtain ⟨j, hj, hij⟩ := mem_iUnion₂.mp (hcov (mem_range_self i))
  rwa [eq_of_iicIndicator_mem_isolating hij]

end TopologyByExample.CpOrdinal

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.CpOmegaOnePlusOne.CompleteWellOrder
section _Consolidated_007

/-!
# `C_p` of a compact well-ordered space

Let `K` be a complete, well-founded linear order with a successor function, carrying the order
topology: for instance a compact ordinal space `[0, α]`. The arguments given for `[0, ω₁]` apply
verbatim to `K`:

* every subspace of `C_p(K)` is `σ`-metacompact
  (`TopologyByExample.CpOrdinal.sigmaMetacompact_subset_of_wellOrder`);
* `C_p(K)` is metacompact (`TopologyByExample.CpOrdinal.metacompactSpace_of_wellOrder`).

Both statements are transported to any space homeomorphic to such a `K`. Hereditary
`σ`-metacompactness of function spaces over one-point compactifications of trees is due to
A. Dow, H. Junnila and J. Pelant, *Weak covering properties of weak topologies*, Proc. London
Math. Soc. (3) 75 (1997), 349–368; the statements here are not claimed as new.

As elsewhere, `C_p(K)` is presented as the subtype `{f : K → ℝ // Continuous f}` of `K → ℝ`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.CpOrdinal

variable {K X : Type} [CompleteLinearOrder K] [SuccOrder K] [WellFoundedLT K]
  [TopologicalSpace K] [OrderTopology K] [TopologicalSpace X]

/-- Every subspace of `C_p(K)` is `σ`-metacompact, for `K` a complete well-ordered space with
the order topology (a compact ordinal space). -/
theorem sigmaMetacompact_subset_of_wellOrder (S : Set {f : K → ℝ // Continuous f}) :
    SigmaMetacompact ↥S :=
  isSigmaMetacompact_of_approx Order.succ id stepFn
    (fun f hf η hη ↦ finite_jumps f hf η hη) (fun f hf δ hδ ↦ exists_step_approx f hf δ hδ) S

/-- Every subspace of `C_p(X)` is `σ`-metacompact when `X` is homeomorphic to a compact
well-ordered space. -/
theorem sigmaMetacompact_subset_of_homeomorph_wellOrder (e : K ≃ₜ X)
    (S : Set {f : X → ℝ // Continuous f}) : SigmaMetacompact ↥S := by
  refine isSigmaMetacompact_of_approx (fun i ↦ e (Order.succ i)) (fun i ↦ e i)
    (fun F q x ↦ stepFn F q (e.symm x)) (fun f hf η hη ↦ ?_) (fun f hf δ hδ ↦ ?_) S
  · exact finite_jumps (f ∘ e) (hf.comp e.continuous) η hη
  · obtain ⟨F, q, hF, hq⟩ := exists_step_approx (f ∘ e) (hf.comp e.continuous) δ hδ
    exact ⟨F, q, hF, fun x ↦ by simpa using hq (e.symm x)⟩

/-- `C_p(X)` is metacompact when `X` is homeomorphic to a compact well-ordered space. -/
theorem metacompactSpace_of_homeomorph_wellOrder (e : K ≃ₜ X) :
    MetacompactSpace {f : X → ℝ // Continuous f} :=
  metacompact_of_sigma e <| isSigmaMetacompact_of_homeomorph
    (sigmaMetacompact_subset_of_homeomorph_wellOrder e univ) (Homeomorph.Set.univ _)

/-- `C_p(K)` is metacompact for `K` a complete well-ordered space with the order topology (a
compact ordinal space). -/
theorem metacompactSpace_of_wellOrder : MetacompactSpace {f : K → ℝ // Continuous f} :=
  metacompactSpace_of_homeomorph_wellOrder (Homeomorph.refl K)

end TopologyByExample.CpOrdinal

end

end _Consolidated_007

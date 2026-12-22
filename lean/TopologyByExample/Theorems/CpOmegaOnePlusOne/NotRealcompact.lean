/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CpOmegaOnePlusOne.NotLindelof
public import TopologyByExample.Theorems.SparseTwin085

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

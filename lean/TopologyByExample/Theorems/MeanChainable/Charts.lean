/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeanChainable.Fold
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.Order.Compact
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Finer and coarser interval charts

A sufficiently small tolerance on a continuous reading has the same
separation consequences as equality of readings on a compact space.
This allows rescaling a coarse chart and simultaneously separating
finitely many disjoint compact sets by a finer chart.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.MeanChainable

open unitInterval

/-- Arc-likeness in terms of surjections onto the interval. -/
def IntervalCharts (X : Type*) [MetricSpace X] : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ f : X → I, Continuous f ∧ Surjective f ∧
    ∀ x y, f x = f y → dist x y < ε

variable {X : Type*} [MetricSpace X]

theorem chart_tolerance [CompactSpace X] {q : X → ℝ} (hq : Continuous q)
    {η : ℝ} (h : ∀ x y, q x = q y → dist x y < η) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x y, |q x - q y| < δ → dist x y < η := by
  let S := {u : X × X | η ≤ dist u.1 u.2}
  rcases S.eq_empty_or_nonempty with he | hn
  · refine ⟨1, zero_lt_one, fun x y _ ↦ lt_of_not_ge fun hxy ↦ ?_⟩
    exact Set.notMem_empty _ (he ▸ (show (x, y) ∈ S from hxy))
  have hc : IsClosed S := isClosed_le continuous_const (continuous_fst.dist continuous_snd)
  obtain ⟨⟨x, y⟩, hm, hmin⟩ := hc.isCompact.exists_isMinOn hn
    ((hq.comp continuous_fst).sub (hq.comp continuous_snd)).abs.continuousOn
  refine ⟨|q x - q y|, abs_pos.mpr (sub_ne_zero.mpr (fun he ↦ (h x y he).not_ge hm)), ?_⟩
  exact fun u v huv ↦ lt_of_not_ge fun h' ↦ huv.not_ge (hmin (show (u, v) ∈ S from h'))

theorem IntervalCharts.coarse [CompactSpace X] (h : IntervalCharts X)
    {η : ℝ} (hη : 0 < η) :
    ∃ q : X → ℝ, Continuous q ∧ (∀ x, 0 ≤ q x) ∧
      ∀ x y, |q x - q y| ≤ 100 → dist x y < η := by
  obtain ⟨f, hf, _, hq⟩ := h _ hη
  obtain ⟨δ, hδ, ht⟩ := chart_tolerance (continuous_subtypeVal.comp hf)
    (fun x y he ↦ hq x y (Subtype.ext he))
  let c := 200 / δ
  have hp : 0 < c := by unfold c; positivity
  have he : δ * c = 200 := mul_div_cancel₀ 200 hδ.ne'
  refine ⟨fun x ↦ (f x).val * c, (continuous_subtypeVal.comp hf).mul continuous_const,
    fun x ↦ mul_nonneg (f x).property.1 hp.le, fun x y hxy ↦ ht x y ?_⟩
  rw [← sub_mul, abs_mul, abs_of_pos hp] at hxy
  apply (mul_lt_mul_iff_left₀ hp).mp
  simp only [comp_apply, he]
  linarith

private theorem separate_compacts {ι : Type*} [Finite ι] {K : ι → Set X}
    (hc : ∀ i, IsCompact (K i)) (hd : ∀ i j, i ≠ j → Disjoint (K i) (K j)) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ i j, i ≠ j → ∀ x ∈ K i, ∀ y ∈ K j, ε ≤ dist x y := by
  let S := ⋃ i, ⋃ j, ⋃ (_ : i ≠ j), K i ×ˢ K j
  have hs : IsCompact S := isCompact_iUnion fun i ↦ isCompact_iUnion fun j ↦
    isCompact_iUnion fun _ ↦ (hc i).prod (hc j)
  have hm (i j : ι) (h : i ≠ j) (x : X) (hx : x ∈ K i) (y : X) (hy : y ∈ K j) :
      (x, y) ∈ S :=
    mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨h, hx, hy⟩⟩⟩
  rcases S.eq_empty_or_nonempty with he | hn
  · exact ⟨1, zero_lt_one, fun i j h x hx y hy ↦
      False.elim (Set.notMem_empty _ (he ▸ hm i j h x hx y hy))⟩
  obtain ⟨⟨x, y⟩, hxy, hmin⟩ := hs.exists_isMinOn hn
    (continuous_fst.dist continuous_snd).continuousOn
  refine ⟨dist x y, dist_pos.mpr ?_, fun i j h u hu v hv ↦ hmin (hm i j h u hu v hv)⟩
  intro he
  subst y
  obtain ⟨i, hi⟩ := mem_iUnion.mp hxy
  obtain ⟨j, hj⟩ := mem_iUnion.mp hi
  obtain ⟨h, hx, hy⟩ := mem_iUnion.mp hj
  exact Set.disjoint_left.mp (hd i j h) hx hy

theorem IntervalCharts.finer [CompactSpace X] {ι : Type*} [Finite ι]
    (h : IntervalCharts X) {K : ι → Set X} (hc : ∀ i, IsCompact (K i))
    (hd : ∀ i j, i ≠ j → Disjoint (K i) (K j)) {Q : Levels X} (hq : Continuous Q.q) :
    ∃ s : X → ℝ, Continuous s ∧ Q.Controls s ∧
      ∀ i j, i ≠ j → Disjoint (s '' K i) (s '' K j) := by
  obtain ⟨ε, he, hsep⟩ := separate_compacts hc hd
  obtain ⟨η, hη, hu⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hq) (1 / 3) (by norm_num)
  obtain ⟨f, hf, _, hsmall⟩ := h _ (lt_min he hη)
  obtain ⟨δ, hδ, ht⟩ := chart_tolerance (continuous_subtypeVal.comp hf)
    (fun x y hxy ↦ (lt_min_iff.mp (hsmall x y (Subtype.ext hxy))).2)
  refine ⟨fun x ↦ (f x).val, continuous_subtypeVal.comp hf, ⟨δ, hδ, ?_⟩, ?_⟩
  · intro x y hxy
    rw [← Real.dist_eq]
    exact (hu (ht x y hxy)).le
  · intro i j hij
    apply Set.disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, heq⟩
    exact (lt_min_iff.mp (hsmall x y (Subtype.ext heq.symm))).1.not_ge
      (hsep i j hij x hx y hy)

end TopologyByExample.MeanChainable

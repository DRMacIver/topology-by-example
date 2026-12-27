/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HISpanZero.Alternating
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

/-!
# Continuous maps from closed chains

Separate the labels up through i from those starting at i+2 by a Urysohn
function. The sum over i distinguishes every pair with nonadjacent labels.
For a compact continuum a nonconstant real-valued function can then be
rescaled to a surjection onto the unit interval with the same fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HISpanZero

variable {X : Type*} [TopologicalSpace X]

/-- A continuous function which strictly separates nonadjacent labels in order. -/
theorem Sheet.exists_threshold [NormalSpace X] {n : ℕ} {P : Fin n → Set X}
    (W : Sheet P Near) :
    ∃ f : X → ℝ, Continuous f ∧ ∀ i j, i.val + 2 ≤ j.val →
      ∀ x ∈ W.region i, ∀ y ∈ W.region j, f x < f y := by
  let L (k : Fin n) := ⋃ i : {i : Fin n // i.val ≤ k.val}, W.region i.val
  let U (k : Fin n) := ⋃ i : {i : Fin n // k.val + 2 ≤ i.val}, W.region i.val
  have hl (k : Fin n) : IsClosed (L k) := isClosed_iUnion_of_finite fun i ↦ W.closed i.val
  have hu (k : Fin n) : IsClosed (U k) := isClosed_iUnion_of_finite fun i ↦ W.closed i.val
  have hd (k : Fin n) : Disjoint (L k) (U k) := by
    rw [disjoint_left]
    intro x hx hy
    obtain ⟨⟨i, hi⟩, h⟩ := mem_iUnion.mp hx
    obtain ⟨⟨j, hj⟩, h'⟩ := mem_iUnion.mp hy
    have : Near j i := W.narrow ⟨x, h', h⟩
    unfold Near at this
    omega
  choose g hzero hone hg using fun k ↦ exists_continuous_zero_one_of_isClosed (hl k) (hu k) (hd k)
  have h₀ (i k : Fin n) (hi : i.val ≤ k.val) {x} (hx : x ∈ W.region i) : g k x = 0 :=
    hzero k (mem_iUnion.mpr ⟨⟨i, hi⟩, hx⟩)
  have h₁ (j k : Fin n) (hj : k.val + 2 ≤ j.val) {y} (hy : y ∈ W.region j) : g k y = 1 :=
    hone k (mem_iUnion.mpr ⟨⟨j, hj⟩, hy⟩)
  refine ⟨fun x ↦ ∑ k, g k x, continuous_finsetSum _ (fun k _ ↦ (g k).continuous), ?_⟩
  intro i j hij x hx y hy
  refine Finset.sum_lt_sum ?_ ⟨i, Finset.mem_univ _, ?_⟩
  · intro k _
    by_cases h : i.val ≤ k.val
    · exact (h₀ i k h hx).le.trans (hg k y).1
    · exact (hg k x).2.trans (h₁ j k (by omega) hy).ge
  · rw [h₀ i i le_rfl hx, h₁ j i hij hy]
    exact zero_lt_one

/-- A nonconstant continuous function on a compact continuum has the same fibres
as a continuous surjection onto the unit interval. -/
theorem normalize [CompactSpace X] [ConnectedSpace X] {f : X → ℝ}
    (hf : Continuous f) {x y : X} (h : f x ≠ f y) :
    ∃ g : X → Icc (0 : ℝ) 1, Continuous g ∧ Surjective g ∧
      ∀ p q, g p = g q ↔ f p = f q := by
  obtain ⟨a, _, ha⟩ := isCompact_univ.exists_isMinOn univ_nonempty hf.continuousOn
  obtain ⟨b, _, hb⟩ := isCompact_univ.exists_isMaxOn univ_nonempty hf.continuousOn
  have lo (p : X) : f a ≤ f p := ha (mem_univ p)
  have hi (p : X) : f p ≤ f b := hb (mem_univ p)
  have hp : 0 < f b - f a := by
    by_contra! hn
    exact h (by linarith [lo x, hi x, lo y, hi y])
  let v (p : X) := (f p - f a) / (f b - f a)
  have hv : Continuous v := (hf.sub continuous_const).div_const _
  have he (p : X) : v p ∈ Icc (0 : ℝ) 1 :=
    ⟨div_nonneg (sub_nonneg.mpr (lo p)) hp.le,
      (div_le_one hp).mpr (sub_le_sub (hi p) le_rfl)⟩
  refine ⟨fun p ↦ ⟨v p, he p⟩, hv.subtype_mk _, ?_, ?_⟩
  · intro z
    have ha' : v a = 0 := by simp [v]
    have hb' : v b = 1 := div_self hp.ne'
    obtain ⟨p, h⟩ := intermediate_value_univ a b hv (show z.val ∈ Icc (v a) (v b) by
      rw [ha', hb']
      exact z.property)
    exact ⟨p, Subtype.ext h⟩
  · intro p q
    rw [Subtype.ext_iff]
    change v p = v q ↔ _
    simp only [v, div_left_inj₀ hp.ne', sub_left_inj]

end TopologyByExample.HISpanZero

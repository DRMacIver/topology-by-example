/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Algebra.InfiniteSum.Basic

/-!
# Separating compact sets and prescribing lower bounds

In a completely regular space the functions separating points from a
closed set give a single function separating any disjoint compact set.
The finite subcover argument also applies when points need not be closed.
When a family of closed sets eventually contains every compact set, the
weighted separators sum to a continuous function on a k-space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a completely regular space a disjoint closed set and compact set
are separated by a continuous function taking values in the unit interval. -/
theorem exists_continuous_zero_one_of_completelyRegular [CompletelyRegularSpace X]
    {F K : Set X} (hF : IsClosed F) (hK : IsCompact K) (hd : Disjoint F K) :
    ∃ f : C(X, ℝ), EqOn f 0 F ∧ EqOn f 1 K ∧ ∀ x, f x ∈ Icc (0 : ℝ) 1 := by
  choose f hf hzero hone using fun z : K ↦
    CompletelyRegularSpace.completely_regular z.val F hF (disjoint_left.mp hd.symm z.property)
  let g (z : K) (x : X) : ℝ := 2 * (1 - (f z x : ℝ))
  have hg (z : K) : Continuous (g z) :=
    continuous_const.mul (continuous_const.sub (continuous_subtypeVal.comp (hf z)))
  have hpos (z : K) (x : X) : 0 ≤ g z x :=
    mul_nonneg zero_le_two (sub_nonneg.mpr (f z x).property.2)
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun z : K ↦ {x | 1 < g z x})
    (fun z ↦ isOpen_lt continuous_const (hg z)) (by
      intro x hx
      refine mem_iUnion.mpr ⟨⟨x, hx⟩, ?_⟩
      change 1 < 2 * (1 - (f ⟨x, hx⟩ x : ℝ))
      rw [hzero ⟨x, hx⟩, Icc.coe_zero, sub_zero, mul_one]
      exact one_lt_two)
  let G (x : X) := ∑ z ∈ s, g z x
  have hG : Continuous G := continuous_finsetSum s fun z _ ↦ hg z
  refine ⟨⟨fun x ↦ min (G x) 1, hG.min continuous_const⟩, ?_, ?_, ?_⟩
  · intro x hx
    have hz : G x = 0 := by
      refine Finset.sum_eq_zero fun z _ ↦ ?_
      have hfx : f z x = 1 := hone z hx
      simp only [g, hfx, Icc.coe_one, sub_self, mul_zero]
    exact (congrArg (fun t : ℝ ↦ min t 1) hz).trans (min_eq_left zero_le_one)
  · intro x hx
    obtain ⟨z, hz, hgx⟩ := mem_iUnion₂.mp (hs hx)
    have hle : g z x ≤ G x :=
      Finset.single_le_sum (f := fun i ↦ g i x) (fun i _ ↦ hpos i x) hz
    exact min_eq_right ((show 1 < g z x from hgx).le.trans hle)
  · intro x
    have hn : 0 ≤ G x := Finset.sum_nonneg fun z _ ↦ hpos z x
    exact ⟨le_min hn zero_le_one, min_le_right _ _⟩

/-- Suppose the closed sets `F n` eventually contain every compact set.
Prescribe an arbitrary nonnegative lower bound on each compact set `K n`
disjoint from `F n`. One continuous function satisfies all the bounds. -/
theorem exists_continuous_majorant_of_absorbs_compact
    [CompletelyRegularSpace X] [CompactlyCoherentSpace X] {F K : ℕ → Set X}
    (hF : ∀ n, IsClosed (F n)) (ha : ∀ L : Set X, IsCompact L → ∀ᶠ n in atTop, L ⊆ F n)
    (hK : ∀ n, IsCompact (K n)) (hd : ∀ n, Disjoint (F n) (K n))
    {w : ℕ → ℝ} (hw : ∀ n, 0 ≤ w n) :
    ∃ g : X → ℝ, Continuous g ∧ (∀ z, 0 ≤ g z) ∧ ∀ n, ∀ z ∈ K n, w n ≤ g z := by
  choose f hf0 hf1 hf using fun n ↦
    exists_continuous_zero_one_of_completelyRegular (hF n) (hK n) (hd n)
  let g (z : X) := ∑' n : ℕ, w n * f n z
  have hsum (L : Set X) (hL : IsCompact L) :
      ∃ m : ℕ, (∀ n ≥ m, L ⊆ F n) ∧ ∀ z ∈ L, g z = ∑ n ∈ Finset.range m, w n * f n z := by
    obtain ⟨m, hm⟩ := eventually_atTop.1 (ha L hL)
    refine ⟨m, hm, fun z hz ↦ tsum_eq_sum fun n hn ↦ ?_⟩
    have hz0 : f n z = 0 := hf0 n (hm n (le_of_not_gt (mt Finset.mem_range.mpr hn)) hz)
    exact mul_eq_zero_of_right _ hz0
  have hpos (z : X) (n : ℕ) : 0 ≤ w n * f n z := mul_nonneg (hw n) (hf n z).1
  refine ⟨g, ?_, ?_, ?_⟩
  · refine CompactlyCoherentSpace.isCoherentWith.continuous_iff.mpr fun L hL ↦ ?_
    obtain ⟨m, _, hm⟩ := hsum L hL
    have hc : Continuous fun z ↦ ∑ n ∈ Finset.range m, w n * f n z :=
      continuous_finsetSum _ fun n _ ↦ continuous_const.mul (f n).continuous
    exact hc.continuousOn.congr hm
  · intro z
    obtain ⟨m, _, hm⟩ := hsum {z} isCompact_singleton
    rw [hm z rfl]
    exact Finset.sum_nonneg fun n _ ↦ hpos z n
  · intro n z hz
    obtain ⟨m, hm, he⟩ := hsum {z} isCompact_singleton
    have hnm : n < m := lt_of_not_ge fun h ↦ disjoint_left.mp (hd n) (hm n h rfl) hz
    have hge : w n * f n z ≤ ∑ k ∈ Finset.range m, w k * f k z :=
      Finset.single_le_sum (fun k _ ↦ hpos z k) (Finset.mem_range.mpr hnm)
    have h1 : f n z = 1 := hf1 n hz
    rw [h1, mul_one] at hge
    exact hge.trans_eq (he z rfl).symm

end TopologyByExample

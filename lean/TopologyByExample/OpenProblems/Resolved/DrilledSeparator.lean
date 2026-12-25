/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.MetricSpace.Pseudo.Real
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Connected.LocallyConnected
import all TopologyByExample.OpenProblems.Resolved.CrookedSeparators
import TopologyByExample.OpenProblems.Resolved.Drilling
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Tactic

/-!
# Separators with nested subcontinua and without bubbles

Let `E` and `F` be disjoint continua in a compact metrizable space `A` which is path connected and
locally connected. There is a closed set `Z` which separates `E` from `F` such that of two
subcontinua of `Z` which meet one contains the other, and such that every point outside `Z` lies
in a connected set which meets `E ∪ F` and does not meet `Z`.

The set is the intersection of a decreasing sequence of sets `{|uₙ| ≤ εₙ}`, whose functions are
bent more and more.
Between two steps the function is changed so that the points with `εₙ < |uₙ|` are joined to
`E ∪ F` in the complement of the next set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.DrilledSeparators

open CoversOfHereditarilyIndecomposables hiding Sep

variable {A : Type*} [TopologicalSpace A]

/-- The functions in the construction. -/
private abbrev Step (E F : Set A) := CoversOfHereditarilyIndecomposables.Sep E F

private theorem exists_step [CompactSpace A] [T2Space A] [LocallyConnectedSpace A]
    [PathConnectedSpace A] {E F : Set A} (hE : IsCompact E) (hEc : IsConnected E)
    (hF : IsCompact F) (hFc : IsConnected F) (S : Step E F) (v : C(A, ℝ)) :
    ∃ S' : Step E F, S'.nhd ⊆ S.nhd ∧ Crooked S'.nhd v ∧ ∀ x ∉ S.nhd, ∃ K : Set A,
      IsConnected K ∧ x ∈ K ∧ (K ∩ (E ∪ F)).Nonempty ∧ Disjoint K S'.nhd := by
  obtain ⟨T, hTS, hT⟩ := S.exists_next v
  obtain ⟨K, L, hK, hL, hKL, hEK, hFL, hall⟩ := exists_drill hE hEc hF hFc T.u.continuous T.pos
    T.left T.right
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed hK.1.isClosed hL.1.isClosed hKL
  have h0 : ∀ x ∈ K, 2 * f x - 1 = -1 := fun x hx ↦ by
    rw [show f x = 0 from hf0 hx]; norm_num
  have h1 : ∀ x ∈ L, 2 * f x - 1 = 1 := fun x hx ↦ by
    rw [show f x = 1 from hf1 hx]; norm_num
  let S' : Step E F := ⟨⟨fun x ↦ 2 * f x - 1, by fun_prop⟩, 1 / 2, by norm_num, fun x hx ↦ by
    simp only [ContinuousMap.coe_mk, h0 x (hEK hx)]; norm_num, fun x hx ↦ by
    simp only [ContinuousMap.coe_mk, h1 x (hFL hx)]; norm_num⟩
  have hK' : Disjoint K S'.nhd := disjoint_left.2 fun x hx hx' ↦ by
    have hx' : |2 * f x - 1| ≤ 1 / 2 := hx'
    rw [h0 x hx] at hx'
    norm_num at hx'
  have hL' : Disjoint L S'.nhd := disjoint_left.2 fun x hx hx' ↦ by
    have hx' : |2 * f x - 1| ≤ 1 / 2 := hx'
    rw [h1 x hx] at hx'
    norm_num at hx'
  have hsub : S'.nhd ⊆ T.nhd := fun x hx ↦ by
    by_contra h
    rcases hall (show T.r ≤ |T.u x| from (not_le.1 h).le) with h' | h'
    exacts [disjoint_left.1 hK' h' hx, disjoint_left.1 hL' h' hx]
  refine ⟨S', hsub.trans hTS, fun M N hM hN ↦ hT M N (hM.trans hsub) (hN.trans hsub),
    fun x hx ↦ ?_⟩
  rcases hall (show T.r ≤ |T.u x| from (not_le.1 fun h ↦ hx (hTS h)).le) with h | h
  · obtain ⟨e, he⟩ := hEc.nonempty
    exact ⟨K, hK.2, h, ⟨e, hEK he, .inl he⟩, hK'⟩
  · obtain ⟨e, he⟩ := hFc.nonempty
    exact ⟨L, hL.2, h, ⟨e, hFL he, .inr he⟩, hL'⟩

/-- Two disjoint continua are separated by a closed set with nested subcontinua, every point of
whose complement is joined to one of the two continua. -/
public theorem exists_drilled_separator [CompactSpace A] [MetrizableSpace A]
    [LocallyConnectedSpace A] [PathConnectedSpace A] {E F : Set A} (hE : IsClosed E)
    (hEc : IsConnected E) (hF : IsClosed F) (hFc : IsConnected F) (hEF : Disjoint E F) :
    ∃ Z : Set A, IsClosed Z ∧
      (∀ K L : Set A, K ⊆ Z → L ⊆ Z → IsCompact K → IsCompact L → IsPreconnected K →
        IsPreconnected L → (K ∩ L).Nonempty → K ⊆ L ∨ L ⊆ K) ∧
      (∀ G : Set A, IsOpen G → Z ⊆ G → ∃ (u : C(A, ℝ)) (ε : ℝ), 0 < ε ∧ (∀ x ∈ E, u x < 0) ∧
        (∀ x ∈ F, 0 < u x) ∧ {x | |u x| ≤ ε} ⊆ G) ∧
      ∀ x ∉ Z, ∃ K : Set A, IsConnected K ∧ x ∈ K ∧ (K ∩ (E ∪ F)).Nonempty ∧ Disjoint K Z := by
  have hT : NormalSpace A := by
    let := metrizableSpaceMetric A
    infer_instance
  have hS : SecondCountableTopology A := by
    let := metrizableSpaceMetric A
    infer_instance
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed hE hF hEF
  let S₀ : Step E F := ⟨⟨fun x ↦ 2 * f x - 1, by fun_prop⟩, 1 / 2, by norm_num, fun x hx ↦ by
    simp only [ContinuousMap.coe_mk, hf0 hx, Pi.zero_apply]; norm_num, fun x hx ↦ by
    simp only [ContinuousMap.coe_mk, hf1 hx, Pi.one_apply]; norm_num⟩
  choose N hN hNc hNd using fun (n : ℕ) (S : Step E F) ↦
    exists_step hE.isCompact hEc hF.isCompact hFc S (denseSeq C(A, ℝ) n)
  let S (n : ℕ) : Step E F := Nat.rec (motive := fun _ ↦ Step E F) S₀ (fun n T ↦ N n T) n
  have hanti : Antitone fun n ↦ (S n).nhd := antitone_nat_of_succ_le fun n ↦ hN n (S n)
  have hcl (n) : IsClosed (S n).nhd := isClosed_le (by fun_prop) continuous_const
  refine ⟨⋂ n, (S n).nhd, isClosed_iInter hcl, ?_, fun G hG hZG ↦ ?_, fun x hx ↦ ?_⟩
  · intro K L hK hL hKc hLc hKp hLp ⟨c, hcK, hcL⟩
    by_contra! h
    obtain ⟨⟨x, hxK, hxL⟩, ⟨y, hyL, hyK⟩⟩ := And.imp not_subset.1 not_subset.1 h
    obtain ⟨g₁, hg₁, hg₁', hg₁I⟩ := exists_continuous_zero_one_of_isClosed hLc.isClosed
      (isClosed_singleton (x := x)) (disjoint_singleton_right.2 hxL)
    obtain ⟨g₂, hg₂, hg₂', hg₂I⟩ := exists_continuous_zero_one_of_isClosed hKc.isClosed
      (isClosed_singleton (x := y)) (disjoint_singleton_right.2 hyK)
    let v : C(A, ℝ) := ⟨fun z ↦ 1 / 2 - g₁ z / 2 + g₂ z / 2, by fun_prop⟩
    obtain ⟨n, hw⟩ := (denseRange_denseSeq C(A, ℝ)).exists_dist_lt v
      (show (0 : ℝ) < 0.05 by norm_num)
    have hw (z) : |v z - denseSeq C(A, ℝ) n z| < 0.05 := by
      rw [← Real.dist_eq]
      exact (ContinuousMap.dist_apply_le_dist z).trans_lt hw
    refine disjoint_left.1 (hNc n (S n) K L (fun z hz ↦ mem_iInter.1 (hK hz) (n + 1))
      (fun z hz ↦ mem_iInter.1 (hL hz) (n + 1)) hKp hLp x hxK y hyL ?_ ?_ (fun z hz ↦ ?_)
      fun z hz ↦ ?_) hcK hcL
    · have h1 : g₁ x = 1 := hg₁' rfl
      have h2 : g₂ x = 0 := hg₂ hxK
      have h3 := (abs_lt.1 (hw x)).1
      simp only [v, ContinuousMap.coe_mk, h1, h2] at h3
      linarith
    · have h1 : g₁ y = 0 := hg₁ hyL
      have h2 : g₂ y = 1 := hg₂' rfl
      have h3 := (abs_lt.1 (hw y)).2
      simp only [v, ContinuousMap.coe_mk, h1, h2] at h3
      norm_num at *
      linarith
    · have h1 := (hg₁I z).1
      have h2 : g₂ z = 0 := hg₂ hz
      have h3 := (abs_lt.1 (hw z)).1
      simp only [v, ContinuousMap.coe_mk, h2] at h3
      norm_num at *
      linarith
    · have h1 : g₁ z = 0 := hg₁ hz
      have h2 := (hg₂I z).1
      have h3 := (abs_lt.1 (hw z)).2
      simp only [v, ContinuousMap.coe_mk, h1] at h3
      norm_num at *
      linarith
  · obtain ⟨n, hn⟩ : ∃ n, (S n).nhd ⊆ G := exists_subset_nhds_of_isCompact' hanti.directed_ge
      (fun n ↦ (hcl n).isCompact) hcl (hG.mem_nhdsSet.2 hZG)
    exact ⟨(S n).u, (S n).r, (S n).pos, fun x hx ↦ by linarith [(S n).left x hx, (S n).pos],
      fun x hx ↦ by linarith [(S n).right x hx, (S n).pos], hn⟩
  · rw [mem_iInter, not_forall] at hx
    obtain ⟨n, hn⟩ := hx
    obtain ⟨K, hK, hxK, hKE, hKN⟩ := hNd n (S n) x hn
    exact ⟨K, hK, hxK, hKE, hKN.mono_right (iInter_subset _ (n + 1))⟩

end TopologyByExample.OpenProblems.Resolved.DrilledSeparators

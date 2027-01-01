/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle010
public import TopologyByExample.Theorems.SparseTwin053
import Mathlib.Tactic.Linarith

/-!
# Absolute lower bound in the Borel hierarchy

In a nontrivial metrizable biconnected space even a countable union of compacta
has empty interior. Consequently the only possible Borel complexity of a Polish
example embedded in a compact metric space is proper Gδ.

The local argument adapts `CompactAvoidance.subsingleton_of_preconnected_compact_cover`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped BoundedContinuousFunction

namespace TopologyByExample.LiphamComplexity

variable {X : Type*} [TopologicalSpace X]

/-- No nonempty open part is covered by a countable family of compact subsets
of the space. The compact sets can extend outside the open set. -/
theorem dense_compl_of_sigmaCompact [NormalSpace X] [T2Space X] [Nontrivial X]
    [BiconnectedSpace X] {S : Set X} (hs : IsSigmaCompact S) : Dense Sᶜ := by
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  obtain ⟨K, hK, rfl⟩ := hs
  apply dense_iff_inter_open.mpr
  intro U hU hne
  obtain ⟨a, ha⟩ := hne
  obtain ⟨b, hb⟩ := exists_ne a
  let B := insert b Uᶜ
  have hab : a ∉ B := by simp [B, hb.symm, ha]
  obtain ⟨u, hua, hub, hu⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton : IsClosed {a})
    (show IsClosed B from isClosed_singleton.union hU.isClosed_compl)
      (disjoint_singleton_left.mpr hab)
  let v : C(X, ℝ) := ⟨fun x ↦ u x - 1 / 2, by fun_prop⟩
  let f : X →ᵇ ℝ := BoundedContinuousFunction.mkOfBound v 1 (by
    intro x y
    rw [Real.dist_eq, abs_le]
    have hx := hu x
    have hy := hu y
    change -1 ≤ (u x - 1 / 2) - (u y - 1 / 2) ∧
      (u x - 1 / 2) - (u y - 1 / 2) ≤ 1
    constructor <;> linarith [hx.1, hx.2, hy.1, hy.2])
  obtain ⟨g, hg, hn⟩ := Metric.dense_iff.mp
    (CompactAvoidance.dense_nonzero_on_union K hK
      (fun n ↦ isTotallyDisconnected_of_isCompact_of_biconnectedSpace (hK n)))
        f (1 / 4) (by norm_num)
  have hclose (x : X) : |g x - (u x - 1 / 2)| < 1 / 4 := by
    have h := lt_of_le_of_lt (BoundedContinuousFunction.dist_coe_le_dist (f := g) (g := f) x) hg
    change dist (g x) (u x - 1 / 2) < 1 / 4 at h
    rwa [Real.dist_eq] at h
  have hneg : g a ≤ 0 := by
    have h := (abs_lt.mp (hclose a)).2
    rw [hua (mem_singleton a)] at h
    dsimp only [Pi.zero_apply] at h
    linarith
  have hpos (x : X) (hx : x ∈ B) : 0 < g x := by
    have h := (abs_lt.mp (hclose x)).1
    rw [hub hx] at h
    dsimp only [Pi.one_apply] at h
    linarith
  obtain ⟨x, hx⟩ := intermediate_value_univ₂ g.continuous continuous_const hneg
    (hpos b (mem_insert _ _)).le
  refine ⟨x, ?_, ?_⟩
  · by_contra h
    exact (hpos x (Or.inr h)).ne' hx
  intro h
  obtain ⟨n, hnK⟩ := mem_iUnion.mp h
  exact hn n x hnK hx

/-- In a compact metrizable ambient space the complement of any nontrivial
biconnected subspace fails to be Gδ, even without complete metrizability. -/
theorem not_isGδ_compl [MetrizableSpace X] [CompactSpace X] {A : Set X}
    [Nontrivial A] [BiconnectedSpace A] : ¬IsGδ Aᶜ := by
  intro hg
  obtain ⟨U, hu, he⟩ := hg.eq_iInter_nat
  have h : IsSigmaCompact A := by
    refine ⟨fun n ↦ (U n)ᶜ, fun n ↦ (hu n).isClosed_compl.isCompact, ?_⟩
    rw [← compl_iInter, ← he, compl_compl]
  have : SigmaCompactSpace A := isSigmaCompact_iff_sigmaCompactSpace.mp h
  exact not_subsingleton A
    subsingleton_of_sigmaCompactSpace_of_t2Space_of_normalSpace_of_biconnectedSpace

/-- Every Polish example has exact multiplicative Borel class two. -/
theorem proper_gδ [MetrizableSpace X] [CompactSpace X] {A : Set X}
    [Nontrivial A] [BiconnectedSpace A] [IsCompletelyMetrizableSpace A] :
    IsGδ A ∧ ¬IsGδ Aᶜ :=
  ⟨isGδ_of_isCompletelyMetrizableSpace, not_isGδ_compl⟩

end TopologyByExample.LiphamComplexity

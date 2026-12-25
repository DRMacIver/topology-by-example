/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SharpAlgebra

/-!
# Prescribed points of the graphs

The prescribed vectors of the diagonal construction determine points of the graph. We compute
their coordinates and give a criterion for convergence to the base point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SharpGraphs

variable {F : Type} [NormedField F] [TrivialNorm F] [Countable F] [CompleteSpace F]
  {M' : Type} [AddCommGroup M'] [Module F M']
  [TopologicalSpace M'] [IsTopologicalAddGroup M'] [ContinuousConstSMul F M']
  [IsCompletelyMetrizableSpace M'] {M : Submodule F M'} [PathConnectedSpace M]
  {K U : Type} [Countable K] {k₀ : K}
  [AddCommGroup U] [Module F U] [TopologicalSpace U] [IsTopologicalAddGroup U] [T2Space U]
  [ContinuousConstSMul F U] [PathConnectedSpace U]
  {q : Quadratic F M U} {A : K → Type} {a : ∀ k, A k → M} {w : A k₀ → U}
  {S : Skeleton M K k₀ U q.Q a w} {refl : K → Prop}

variable (S refl) in
/-- The point of the graph given by a prescribed vector. -/
noncomputable def seedPoint (i : A k₀) : Sharp S refl := by
  classical
  exact mkPoint (update 0 k₀ (0, (a k₀ i).val)) fun j ↦ by
    by_cases h : j = k₀
    · subst h
      rw [update_self]
      exact Or.inl (S.seed_mem j i)
    · rw [update_of_ne h]
      exact zero_mem_sheet j

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [IsTopologicalAddGroup M']
  [ContinuousConstSMul F M'] [IsCompletelyMetrizableSpace M'] [PathConnectedSpace ↥M]
  [Countable K] [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U]
  [PathConnectedSpace U] in
theorem seedPoint_fst (i : A k₀) : (seedPoint S refl i).val.1 k₀ = (0, a k₀ i) := by
  classical
  refine vis_inj (e' := ((fun _ ↦ (0, a k₀ i)), (0 : U))) ?_
  change update (0 : K → Visible F M') k₀ (0, (a k₀ i).val) k₀ = _
  rw [update_self]
  rfl

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [IsTopologicalAddGroup M']
  [ContinuousConstSMul F M'] [IsCompletelyMetrizableSpace M'] [PathConnectedSpace ↥M]
  [Countable K] [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U]
  [PathConnectedSpace U] in
theorem seedPoint_fst_of_ne (i : A k₀) {j : K} (h : j ≠ k₀) :
    (seedPoint S refl i).val.1 j = 0 := by
  classical
  refine vis_inj (e' := (0 : Ambient F M K U)) ?_
  change update (0 : K → Visible F M') k₀ (0, (a k₀ i).val) j = _
  rw [update_of_ne h]
  rfl

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [IsTopologicalAddGroup M']
  [ContinuousConstSMul F M'] [IsCompletelyMetrizableSpace M'] [PathConnectedSpace ↥M]
  [Countable K] [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U]
  [PathConnectedSpace U] in
theorem seedPoint_snd (i : A k₀) : (seedPoint S refl i).val.2 = q.Q (a k₀ i) + w i := by
  rw [(seedPoint S refl i).property.2]
  have h : vis k₀ (seedPoint S refl i).val = (0, (a k₀ i).val) := by
    unfold vis
    rw [seedPoint_fst]
  rw [h, S.lam_seed, seedPoint_fst]

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [IsTopologicalAddGroup M']
  [ContinuousConstSMul F M'] [IsCompletelyMetrizableSpace M'] [PathConnectedSpace ↥M]
  [Countable K] [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U]
  [PathConnectedSpace U] in
theorem seedPoint_mem (i : A k₀) (k : K) : vis k (seedPoint S refl i).val ∈ S.B k := by
  by_cases h : k = k₀
  · subst h
    unfold vis
    rw [seedPoint_fst]
    exact S.seed_mem k i
  · unfold vis
    rw [seedPoint_fst_of_ne i h]
    exact zero_mem _

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [IsTopologicalAddGroup M']
  [ContinuousConstSMul F M'] [IsCompletelyMetrizableSpace M'] [PathConnectedSpace ↥M]
  [Countable K] [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U]
  [PathConnectedSpace U] in
/-- Prescribed points with vanishing invisible coordinate tend to the base point as soon as the
prescribed vectors tend to zero. -/
theorem tendsto_seedPoint {ι : Type} {l : Filter ι} {i : ι → A k₀}
    (h : Tendsto (fun j ↦ a k₀ (i j)) l (𝓝 0)) (hw : ∀ j, w (i j) = -q.Q (a k₀ (i j))) :
    Tendsto (fun j ↦ seedPoint S refl (i j)) l (𝓝 origin) := by
  rw [tendsto_subtype_rng, origin_val]
  refine Tendsto.prodMk_nhds (tendsto_pi_nhds.mpr fun k ↦ ?_) ?_
  · by_cases hk : k = k₀
    · subst hk
      exact Tendsto.congr (fun j ↦ (seedPoint_fst (S := S) (refl := refl) (i j)).symm)
        (tendsto_const_nhds.prodMk_nhds h)
    · exact tendsto_const_nhds.congr fun j ↦
        (seedPoint_fst_of_ne (S := S) (refl := refl) (i j) hk).symm
  · refine tendsto_const_nhds.congr fun j ↦ ?_
    exact ((seedPoint_snd (S := S) (refl := refl) (i j)).trans
      (by rw [hw, add_neg_cancel])).symm

end TopologyByExample.SharpGraphs

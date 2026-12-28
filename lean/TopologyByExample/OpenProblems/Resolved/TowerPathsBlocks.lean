/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsExact
public import TopologyByExample.OpenProblems.Resolved.TowerPathsEdges
public import TopologyByExample.OpenProblems.Resolved.TowerPathsCylinder
public import TopologyByExample.OpenProblems.CompactProfiles

/-!
# Finite blocks and a nonradial continuum

The growth extension gives a tower with a maximal trace in the
Nyikos–Soukup–Veličković compactification. One step back along the edges
amounts to moving each cut one ordinal forward.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.MaximalTraces

open Set Filter Topology TopologicalSpace Function Cardinal GammaNSpace CompactProfiles
open TowerPaths TowerPaths.Paths
open scoped _root_.OnePoint

variable {A : OmegaOne → Set ℕ}

private def joinEdge (z : Base A × unitInterval) : OmegaOne → ℝ :=
  fun α ↦ (1 - (z.2 : ℝ)) * vertex z.1 (Order.succ α) + (z.2 : ℝ) * vertex z.1 α

private theorem join_continuous (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A)
    [T2Space (Base A)] : Continuous (joinEdge (A := A)) := by
  refine continuous_pi fun α ↦ ?_
  have hv := (continuous_vertex h).comp (continuous_fst (Y := unitInterval))
  have hu := continuous_subtypeVal.comp (continuous_snd (X := Base A) (Y := unitInterval))
  have ht := (continuous_apply α).comp hv
  have hs := (continuous_apply (Order.succ α)).comp hv
  exact ((continuous_const.sub hu).mul hs).add (hu.mul ht)

private theorem join_constant (x : Base A) (hx : x ∉ active A) (r t : unitInterval) :
    joinEdge (x, r) = joinEdge (x, t) := by
  classical
  ext α
  have he : x ∈ low A (Order.succ α) ↔ x ∈ low A α := by
    induction x using OnePoint.rec with
    | infty => simp
    | coe y =>
      cases y with
      | nat n => exact (hx (Or.inl ⟨n, rfl⟩)).elim
      | idx β =>
        have hn : β ≠ Order.succ α := fun e ↦ hx (Or.inr ⟨α, congrArg (stage A) e.symm⟩)
        exact stage_low.trans (Iff.trans ⟨fun h ↦ Order.lt_succ_iff.mp (lt_of_le_of_ne h hn),
          fun h ↦ h.trans (Order.le_succ α)⟩ stage_low.symm)
  simp only [joinEdge, vertex, he]
  ring

private theorem end_vertex (x : Base A) : joinEdge (x, 1) = vertex x := by
  ext
  simp [joinEdge]

private theorem join_connected (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A)
    [T2Space (Base A)] (hp : ∀ n, (∀ α, n ∈ A (Order.succ α)) ∨
      ∃ m < n, ∀ α, n ∈ A (Order.succ α) ↔ m ∈ A α) :
    PreconnectedSpace (range (joinEdge (A := A))) := by
  classical
  let f := Prod.map (pt A) (id : unitInterval → unitInterval)
  let S := range (joinEdge ∘ f)
  have hd : DenseRange f := (labels_dense h).prodMap (denseRange_id)
  apply isPreconnected_iff_preconnectedSpace.mp
  refine IsPreconnected.subset_closure (s := S) ?_ (range_comp_subset_range _ _) ?_
  · apply isPreconnected_of_forall (0 : OmegaOne → ℝ)
    rintro _ ⟨⟨n, t⟩, rfl⟩
    change ∃ s, s ⊆ S ∧ 0 ∈ s ∧ joinEdge (pt A n, t) ∈ s ∧ IsPreconnected s
    induction n using Nat.strong_induction_on generalizing t with
    | ind n ih =>
      let e := fun t ↦ joinEdge (pt A n, t)
      have he : IsPreconnected (range e) :=
        isPreconnected_range ((join_continuous h).comp (continuous_const.prodMk continuous_id))
      have hs : range e ⊆ S := range_subset_iff.mpr fun t ↦ ⟨(n, t), rfl⟩
      rcases hp n with h0 | ⟨m, hm, hm'⟩
      · have hz : e 0 = 0 := by ext α; simp [e, joinEdge, vertex, h0]
        exact ⟨_, hs, ⟨0, hz⟩, mem_range_self t, he⟩
      have hz : e 0 = joinEdge (pt A m, 1) := by ext α; simp [e, joinEdge, vertex, hm']
      obtain ⟨s, hsub, h0, hx, hc⟩ := ih m hm 1
      rw [← hz] at hx
      exact ⟨_, union_subset hsub hs, Or.inl h0, Or.inr (mem_range_self t),
        hc.union _ hx (mem_range_self 0) he⟩
  · rintro _ ⟨x, rfl⟩
    rw [show S = _ from range_comp joinEdge f]
    exact image_closure_subset_closure_image (join_continuous h) (mem_image_of_mem _ (hd x))

/-- The continuum obtained from the walks in the growth extension. -/
theorem op5920 (H : Forcing.Dow.Walk.Hypothesis) : CompactProfile0011011000001100010000000001 := by
  classical
  obtain ⟨A, h, hn, ⟨c, hc⟩, hp⟩ := blockTower H
  obtain ⟨ht, hs, -, -, hcn, hsc⟩ := discrete_witness h hn hc
  have := active_perfect h
  have : SeqCompactSpace (Base A) := CompactHausdorff.compact_t2_scattered_seqCompact
  let Y := range (joinEdge (A := A))
  let g : Base A → Y := fun x ↦ ⟨joinEdge (x, 1), mem_range_self _⟩
  have hg : Continuous g :=
    ((join_continuous h).comp (continuous_id.prodMk continuous_const)).subtype_mk _
  have hcut : ∀ α, ∃ V ∈ 𝓝 (g ∞), ∀ x ∈ low A α, g x ∉ V := by
    intro α
    have ho : IsOpen {y : Y | y.val α ≠ 0} :=
      isOpen_ne_fun ((continuous_apply _).comp continuous_subtypeVal) continuous_const
    refine ⟨_, ho.mem_nhds ?_, fun x hx hy ↦ hy ?_⟩
    · simp [g, end_vertex, vertex]
    · simp [g, end_vertex, hx, vertex]
  have hf := (join_continuous h).rangeFactorization
  refine ⟨Y, inferInstance, isCompact_iff_compactSpace.mp (isCompact_range (join_continuous h)),
    inferInstance, mk_range_le.trans ?_, rangeFactorization_surjective.denseRange.separableSpace hf,
    not_tight_image h hg hcut, not_radial_image h hg hcut hc, ?_,
    cylinder_normal (active_open h) hf rangeFactorization_surjective
      (fun x hx r t ↦ Subtype.ext (join_constant x hx r t)), join_connected h hp⟩
  · rw [mk_prod, lift_id, lift_id, mk_unitInterval]
    exact (mul_le_mul_left (size A) _).trans (mul_eq_self aleph0_lt_continuum.le).le
  rw [← isSeqCompact_univ_iff, ← image_univ_of_surjective
    (rangeFactorization_surjective (f := joinEdge (A := A)))]
  exact isSeqCompact_univ.image hf.seqContinuous

end TopologyByExample.OpenProblems.Resolved.MaximalTraces

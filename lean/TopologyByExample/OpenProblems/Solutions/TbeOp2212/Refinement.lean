/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Covering
import Mathlib.Topology.Sets.OpenCover

/-!
# Pulling a covering-dimension refinement through partitioned fibers

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2212

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T2Space X]
  [T2Space Y] {k : ℕ} {U : Fin k → Set X} {f : X → Y}

private theorem partition_neighborhood (hf : Continuous f) (hU : ∀ i, IsOpen (U i)) (y : Y)
    {m : ℕ} (K : Fin m → Set X) (hK : ∀ j, IsClosed (K j) ∧ ∃ i, K j ⊆ U i)
    (hdis : Pairwise (Disjoint on K)) (hcov : f ⁻¹' {y} ⊆ ⋃ j, K j) :
    ∃ (O : Set Y) (W : Fin m → Set X), IsOpen O ∧ y ∈ O ∧
      (∀ j, IsOpen (W j) ∧ ∃ i, W j ⊆ U i) ∧ Pairwise (Disjoint on W) ∧
      f ⁻¹' O ⊆ ⋃ j, W j := by
  classical
  obtain ⟨V, hV, hKV, hd⟩ := TbeOp1242.exists_pairwise_disjoint_open_nhds
    K (fun j ↦ (hK j).1) hdis
  choose b hb using fun j ↦ (hK j).2
  let W (j) := V j ∩ U (b j)
  have hW (j) : IsOpen (W j) := (hV j).inter (hU _)
  let O := (f '' (⋃ j, W j)ᶜ)ᶜ
  refine ⟨O, W, (hf.isClosedMap _ (isOpen_iUnion hW).isClosed_compl).isOpen_compl, ?_,
    fun j ↦ ⟨hW j, b j, inter_subset_right⟩,
    fun i j hij ↦ (hd hij).mono inter_subset_left inter_subset_left, ?_⟩
  · rintro ⟨x, hx, hxy⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov hxy)
    exact hx (mem_iUnion.mpr ⟨j, hKV j hj, hb j hj⟩)
  · intro x hx
    by_contra hn
    exact hx ⟨x, hn, rfl⟩

/-- Finite closed disjoint partitions refining a given cover on each fiber give an ambient
refinement of order bounded by the covering dimension of the compact Hausdorff base. -/
theorem refine_of_fiber_partitions [CompactSpace Y] {n : ℕ} (hf : Continuous f)
    (hdim : CoveringDimLe n Y) (hU : ∀ i, IsOpen (U i))
    (hpart : ∀ y, ∃ (m : ℕ) (K : Fin m → Set X),
      (∀ j, IsClosed (K j) ∧ ∃ i, K j ⊆ U i) ∧ Pairwise (Disjoint on K) ∧
        f ⁻¹' {y} ⊆ ⋃ j, K j) :
    ∃ (κ : Type) (_ : Finite κ) (V : κ → Set X),
      (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧ (⋃ j, V j) = univ ∧
        ∀ x : X, {j : κ | x ∈ V j}.ncard ≤ n + 1 := by
  classical
  choose m K hK hd hc using hpart
  choose O W hO hyO hW hdW hcov using
    fun y ↦ partition_neighborhood hf hU y (K y) (hK y) (hd y) (hc y)
  have hu : (⋃ y, O y) = univ := eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y, hyO y⟩
  obtain ⟨s, hs⟩ := (IsOpenCover.of_sets hO hu).exists_finite_of_compactSpace
  obtain ⟨l, P, hP, hPc, ho⟩ := TbeOp1242.coveringDimLe_exists_refinement hdim
    (fun b : s ↦ O b.val) (fun _ ↦ hO _) hs.iSup_set_eq_univ
  choose b hb using fun j ↦ (hP j).2
  let κ := (j : Fin l) × Fin (m (b j).val)
  let V (a : κ) := f ⁻¹' P a.1 ∩ W (b a.1).val a.2
  refine ⟨κ, inferInstance, V, fun a ↦ ⟨((hP _).1.preimage hf).inter (hW _ _).1, ?_⟩,
    eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨i, hi⟩ := (hW (b a.1).val a.2).2
    exact ⟨i, inter_subset_right.trans hi⟩
  · obtain ⟨j, hj⟩ := mem_iUnion.mp (hPc ▸ mem_univ (f x))
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (b j).val (hb j hj))
    exact mem_iUnion.mpr ⟨⟨j, i⟩, hj, hi⟩
  · apply le_trans _ (ho (f x))
    apply ncard_le_ncard_of_injOn (s := {a : κ | x ∈ V a}) (t := {j | f x ∈ P j})
      (fun a : κ ↦ a.1) (fun _ ha ↦ ha.1)
    rintro ⟨j, i⟩ hi ⟨j', i'⟩ hi' he
    change j = j' at he
    subst j'
    have h : i = i' := by
      by_contra hn
      exact disjoint_left.1 (hdW (b j).val hn) hi.2 hi'.2
    cases h
    rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp2212

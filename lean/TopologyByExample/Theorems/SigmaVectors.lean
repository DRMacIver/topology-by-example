/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.DowkerTransfers
import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
import Mathlib.Topology.Algebra.Module.Basic
import all TopologyByExample.Theorems.PointGames

/-!
# Countably supported vectors in a product of real lines

The Σ-product is a real topological vector space. With uncountably many coordinates
its closed unit cube is countably compact but noncompact, obstructing Dieudonné completeness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.PointGames

variable {Γ : Type*}

/-- Countably supported functions form a real linear subspace. -/
theorem sigma_vector : RealVectorTopologySpace (sigmaGroup Γ) := by
  let M : Submodule ℝ (Γ → ℝ) :=
    ⟨(sigmaGroup Γ).toAddSubmonoid, fun c x hx ↦ by
      have hs : {i | x i ≠ 0}.Countable := hx
      change {i | (c • x) i ≠ 0}.Countable
      apply hs.mono
      intro i hi
      exact fun hx ↦ hi (by simp [hx])⟩
  change RealVectorTopologySpace M
  exact ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- Vectors with coordinates in the closed unit interval. -/
def sigmaCube (Γ : Type*) : Set (sigmaGroup Γ) :=
  {x | ∀ i, x.val i ∈ Icc (0 : ℝ) 1}

private theorem compact_limit : IsCountablyCompact (sigmaCube Γ) := by
  classical
  apply isCountablyCompact_iff_seq_clusterPt.mpr
  intro x hx
  let J := ⋃ n : ℕ, {i | (x n).val i ≠ 0}
  have hJ : J.Countable := countable_iUnion fun n ↦ (x n).property
  let A (i : Γ) := if i ∈ J then Icc (0 : ℝ) 1 else {0}
  let K := {y : Γ → ℝ | ∀ i, y i ∈ A i}
  have hc : IsCompact K := isCompact_pi_infinite (s := A) fun i ↦ by
    unfold A
    split
    · exact isCompact_Icc
    exact isCompact_singleton
  have hr : K ⊆ range (Subtype.val : sigmaGroup Γ → Γ → ℝ) := by
    intro y hy
    refine ⟨⟨y, ?_⟩, rfl⟩
    change {i | y i ≠ 0}.Countable
    refine hJ.mono fun i hi ↦ by_contra fun hn ↦ hi ?_
    simpa [A, hn] using hy i
  have hv := IsEmbedding.subtypeVal.isInducing.isCompact_preimage' hc hr
  have hseq : ∀ᶠ n in atTop, (x n).val ∈ K := by
    filter_upwards [hx] with n hn i
    by_cases h : i ∈ J
    · simpa [A, h] using hn i
    have he : (x n).val i = 0 :=
      by_contra fun he ↦ h (mem_iUnion.mpr ⟨n, he⟩)
    simp [A, h, he]
  obtain ⟨y, hy, hcl⟩ := isCountablyCompact_iff_seq_clusterPt.mp hv.isCountablyCompact x hseq
  refine ⟨y, fun i ↦ ?_, hcl⟩
  have hm : y.val i ∈ A i := hy i
  by_cases h : i ∈ J
  · simpa [A, h] using hm
  have he : y.val i = 0 := by simpa [A, h] using hm
  simp [he]

/-- With uncountably many indices, the closed cube is countably compact but noncompact. -/
theorem sigma_cube_properties [Uncountable Γ] :
    IsClosed (sigmaCube Γ) ∧ IsCountablyCompact (sigmaCube Γ) ∧ ¬ IsCompact (sigmaCube Γ) := by
  classical
  have hev (i : Γ) : Continuous (fun x : sigmaGroup Γ ↦ x.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  refine ⟨?_, compact_limit, ?_⟩
  · rw [sigmaCube, ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_Icc.preimage (hev i)
  intro hc
  let U (i : Γ) := {x : sigmaGroup Γ | x.val i < 1}
  have hcov : sigmaCube Γ ⊆ ⋃ i, U i := by
    intro x _
    apply mem_iUnion.mpr
    by_contra! hn
    have hs : {i | x.val i ≠ 0}.Countable := x.property
    apply Set.not_countable_univ (α := Γ)
    apply hs.mono
    intro i _
    exact fun e ↦ hn i (show x.val i < 1 by simp [e])
  obtain ⟨s, hs⟩ := hc.elim_finite_subcover U (fun i ↦ isOpen_lt (hev i) continuous_const) hcov
  let x : sigmaGroup Γ :=
    ⟨fun i ↦ if i ∈ s then 1 else 0, show {i | (if i ∈ s then (1 : ℝ) else 0) ≠ 0}.Countable from
      s.finite_toSet.countable.mono fun i hi ↦
        by_contra fun hn ↦ hi (ite_eq_right hn)⟩
  have hx : x ∈ sigmaCube Γ := by
    intro i
    by_cases h : i ∈ s <;> simp [x, h]
  obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp (hs hx)
  simp [x, U, hi] at he

/-- An uncountable Σ-product of real lines is not Dieudonné complete. -/
theorem sigma_not_dieudonne [Uncountable Γ] : ¬ DieudonneCompleteSpace (sigmaGroup Γ) := by
  intro h
  obtain ⟨hc, hcc, hn⟩ := sigma_cube_properties (Γ := Γ)
  have := DieudonneCompleteSpace.of_closedEmbedding hc.isClosedEmbedding_subtypeVal
  have := isCountablyCompact_iff_countablyCompactSpace.mp hcc
  exact hn (isCompact_iff_compactSpace.mpr SatV2.compactSpace_of_countablyCompact_dieudonneComplete)

end TopologyByExample.PointGames

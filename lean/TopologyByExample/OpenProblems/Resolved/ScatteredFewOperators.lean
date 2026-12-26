/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.Resolved.BanachMartinAnswers
import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part2Part02
import TopologyByExample.Theorems.BanachCK.PsiHomeomorph
import TopologyByExample.Theorems.Banach.Factor
import TopologyByExample.Theorems.ScatteredImages

/-!
# TBE-OP-2188 via a compactified almost disjoint family

A remainder taking values in a fixed copy of the convergent sequences
factors through that copy by a bounded linear operator. Apply this to
the solution of TBE-OP-0752.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SmallAdFamilies

open CompactaAndHomogeneity

/-- The lower bound in the function-space formulation gives a topological
embedding for the supremum norms. -/
theorem isEmbedding_of_boundedLinearEmbeddingCK {K L : Type*} [TopologicalSpace K]
    [TopologicalSpace L] [CompactSpace K] [CompactSpace L] {j : C(K, ℝ) → C(L, ℝ)}
    (h : IsBoundedLinearEmbeddingCK j) : IsEmbedding (continuousLinearMap h.1) := by
  obtain ⟨a, ha, hb⟩ := h.2
  apply IsUniformEmbedding.isEmbedding
  apply ContinuousLinearMap.isUniformEmbedding_of_bound (K := ⟨a⁻¹, (inv_pos.mpr ha).le⟩)
  intro f
  change ‖f‖ ≤ a⁻¹ * ‖j f‖
  refine (ContinuousMap.norm_le _ (mul_nonneg (inv_pos.mpr ha).le (norm_nonneg _))).mpr
    fun y ↦ (le_inv_mul_iff₀ ha).mpr ?_
  rw [Real.norm_eq_abs]
  exact hb f ‖j f‖ (norm_nonneg _) (fun x ↦ by
    rw [← Real.norm_eq_abs]
    exact (j f).norm_coe_le_norm x) y

/-- A one-point compactification as in TBE-OP-0752 is a nonmetrizable
scattered compactum with the factorization requested in TBE-OP-2188. -/
theorem op0752_implies_op2188 (h : RecentProgress3Part2.KoszmiderZfcPsiCompactFewOperators) :
    KoszmiderZfcScatteredNonmetrizableFewOperators := by
  obtain ⟨A, K, _, p, _, hu, _, _, he, ho⟩ := h
  obtain ⟨e⟩ := homeo_compactification he
  have : FiniteCantorBendixsonRankSpace K :=
    (TopologyByExample.Homeomorph.finiteCantorBendixsonRankSpace_iff e).mp
      (PsiSpace.finiteRank_onePoint A)
  have : ScatteredSpace K := scatteredSpace_of_finiteCantorBendixsonRankSpace
  refine ⟨K, inferInstance, inferInstance, inferInstance, inferInstance, fun hm ↦ ?_, ?_⟩
  · have : Countable K := ScatteredSpace.countable
    have hcount : Countable A := Function.Injective.countable
      (e.injective.comp (OnePoint.coe_injective.comp
        (show Function.Injective (PsiSpace.point : A → PsiSpace A) from fun _ _ h ↦
          PsiSpace.point.inj h)))
    exact hu (countable_coe_iff.mp hcount)
  intro T hT
  obtain ⟨c, j, hj, hl, hr⟩ := ho T hT
  let D := continuousLinearMap hT - c • ContinuousLinearMap.id ℝ C(K, ℝ)
  have hmem (f : C(K, ℝ)) : D f ∈ range (continuousLinearMap hj) := by
    obtain ⟨g, hg⟩ := hr f
    exact ⟨g, ContinuousMap.ext fun x ↦ (sub_eq_iff_eq_add'.mpr (hg x)).symm⟩
  obtain ⟨R, hR⟩ := Banach.exists_factor_of_mem_range
    (isEmbedding_of_boundedLinearEmbeddingCK ⟨hj, hl⟩) D hmem
  refine ⟨c, R, j, boundedLinearCK R, ⟨hj, hl⟩, fun f x ↦ ?_⟩
  exact sub_eq_iff_eq_add'.mp (DFunLike.congr_fun (hR f).symm x)

/-- TBE-OP-2188, the ZFC example for scattered compacta. -/
theorem op2188 : KoszmiderZfcScatteredNonmetrizableFewOperators :=
  op0752_implies_op2188 TbeOp0752.proved

end TopologyByExample.OpenProblems.Solutions.SmallAdFamilies

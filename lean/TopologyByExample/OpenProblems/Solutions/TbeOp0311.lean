/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Algebra.Group.Quotient
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Solutions.TbeOp3236.NormalGauges
public import TopologyByExample.OpenProblems.Solutions.TbeOp0311.Embedding

/-!
# Dense Fréchet–Urysohn subspaces of compact groups

For each continuous real function, the kernel of its two-sided translates gives
a compact metric quotient. These are the normal subgroups of
`TbeOp3236.NormalGauges`. The joint kernel is trivial. The coordinate theorem
therefore embeds a finite-support product densely into the group.

This answers Arhangel'skii's Problem 10.21(b) in Recent Progress II,
Arhangel'skii and Tkachenko's Problems 4.1.1 and 4.1.2, and the compact group
question in §2.2 of Arhangel'skii's Topology Proceedings survey.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public noncomputable section

open Topology TopologicalSpace Filter Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0311

open TbeOp3236

private theorem metrizable_quotient {G : Type} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G] (f : C(G, ℝ)) :
    MetrizableSpace (G ⧸ gaugeKernel f) := by
  let a : C(G, C(G × G, ℝ)) :=
    ContinuousMap.curry ⟨fun z => f (z.2.1 * z.1 * z.2.2), by fun_prop⟩
  have he (x y : G) : a x = a y ↔ x⁻¹ * y ∈ gaugeKernel f := by
    constructor
    · intro h u v
      have ht : f (u * x⁻¹ * x * v) = f (u * x⁻¹ * y * v) :=
        ContinuousMap.congr_fun h (u * x⁻¹, v)
      simpa only [← mul_assoc, inv_mul_cancel_right] using ht.symm
    · intro h
      ext ⟨u, v⟩
      change f (u * x * v) = f (u * y * v)
      simpa only [← mul_assoc, mul_inv_cancel_right] using (h (u * x) v).symm
  let b : G ⧸ gaugeKernel f → C(G × G, ℝ) :=
    Quotient.lift (s := QuotientGroup.leftRel (gaugeKernel f)) a
      fun x y h => (he x y).mpr (QuotientGroup.leftRel_apply.mp h)
  have hb : Continuous b :=
    (QuotientGroup.isQuotientMap_mk (gaugeKernel f)).continuous_iff.mpr a.continuous
  have hin : Injective b := by
    intro x y
    obtain ⟨x, rfl⟩ := QuotientGroup.mk_surjective x
    obtain ⟨y, rfl⟩ := QuotientGroup.mk_surjective y
    exact fun h => QuotientGroup.eq.mpr ((he x y).mp h)
  exact (hb.isClosedEmbedding hin).isEmbedding.metrizableSpace

private theorem frechet_of_tests {I G : Type} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G] {M : I → Type}
    [∀ i, Group (M i)] [∀ i, MetricSpace (M i)] [∀ i, IsTopologicalGroup (M i)]
    [∀ i, CompactSpace (M i)] (q : ∀ i, G →* M i) (hq : ∀ i, Continuous (q i))
    (hsep : ∀ x y, (∀ i, q i x = q i y) → x = y) :
    ∃ X : Set G, Dense X ∧ FrechetUrysohnSpace X := by
  classical
  let : LinearOrder I := linearOrderOfSTO WellOrderingRel
  let : WellFoundedLT I := IsWellOrder.wf (r := @WellOrderingRel I)
  exact frechet_of_coordinates q hq hsep

/-- TBE-OP-1565. Every compact Hausdorff group has a dense Fréchet–Urysohn subspace. -/
theorem denseFrechet : RecentProgress2.ArhangelskiiCompactGroupDenseFrechetSubspace := by
  classical
  intro G _ _ hg hc ht
  let M (f : C(G, ℝ)) := G ⧸ gaugeKernel f
  let q (f : C(G, ℝ)) : G →* M f := QuotientGroup.mk' _
  let : ∀ f, MetrizableSpace (M f) := fun f => metrizable_quotient f
  let : ∀ f, MetricSpace (M f) := fun f => metrizableSpaceMetric _
  refine frechet_of_tests (M := M) q (fun _ => QuotientGroup.continuous_mk) ?_
  intro x y he
  exact inv_mul_eq_one.mp (eq_one_of_mem_gaugeKernel fun f => QuotientGroup.eq.mp (he f))

/-- TBE-OP-0311. The dense Fréchet–Urysohn subspace is sequential. -/
theorem denseSequential :
    ArhangelskiiTkachenkoGroups1.At412CompactGroupDenseSequentialSubspace := by
  intro G _ _ hg hc ht
  obtain ⟨X, hx, h⟩ := denseFrechet G hg hc ht
  exact ⟨X, hx, inferInstance⟩

/-- TBE-OP-0161. The range of each witnessing sequence gives countable tightness. -/
theorem denseCountablyTight :
    ArhangelskiiTkachenkoGroups1.At411CompactGroupDenseCountablyTightSubspace := by
  intro G _ _ hg hc ht
  obtain ⟨X, hx, h⟩ := denseFrechet G hg hc ht
  refine ⟨X, hx, ⟨fun A x ha => ?_⟩⟩
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp ha
  exact ⟨range u, range_subset_iff.mpr hu, countable_range _,
    mem_closure_of_tendsto ht (Eventually.of_forall fun n => mem_range_self n)⟩

/-- TBE-OP-2842. In particular, the sequential conclusion holds for infinite groups. -/
theorem infiniteDenseSequential :
    PearlTopologyProceedings2.ArhangelskiiS22CompactGroupDenseSequentialSubspace :=
  fun G _ _ _ hg hc ht => denseSequential G hg hc ht

end TopologyByExample.OpenProblems.Solutions.TbeOp0311

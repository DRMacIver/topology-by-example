/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0809.Transpose
public import TopologyByExample.OpenProblems.Solutions.TbeOp2536.Presentations

/-!
# Normality of the Wijsman hyperspace

A nonseparable metric space would contain an uncountable uniformly separated set.
The obstruction proved in the supporting files applies to such a set with *all*
ambient distance probes. For the metrizability conclusion we restrict the distance
functions to a countable dense set.

The questions are from Jiling Cao, *Three open problems on the Wijsman topology*,
Problems 2.1 and 2.2 and Question 2.5. See the tails argument of Hernández-Gutiérrez
and Szeptycki (arXiv:1312.1705) for related results under additional hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0809

open Metric Set Topology TopologicalSpace Filter Function

/-- If there is no separated family indexed by the countable ordinals, there are
countable nets at arbitrarily small radii. -/
theorem separable_of_no_net (X : Type) [MetricSpace X] (h : Spaced O X → False) :
    SeparableSpace X := by
  have nets (r : ℝ) (hr : 0 < r) :
      ∃ N : Set X, N.Countable ∧ ∀ x, ∃ y ∈ N, dist x y < r := by
    by_contra! hn
    obtain ⟨a, ha⟩ := select (fun x : X ↦ {x}) (fun _ ↦ countable_singleton _)
      (fun _ N x ↦ ∀ y ∈ N, r ≤ dist x y) (fun _ N ↦ hn N)
    have sep {i j : O} (hij : i < j) : r ≤ dist (a j) (a i) :=
      ha j _ (mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨hij, rfl⟩⟩)
    refine h ⟨a, r, hr, ?_⟩
    intro i j hij
    rcases lt_or_gt_of_ne hij with h' | h'
    · rw [dist_comm]
      exact sep h'
    · exact sep h'
  choose S hs hd using fun n : ℕ ↦ nets (1 / (n + 1)) (by positivity)
  refine ⟨⋃ n, S n, countable_iUnion hs, fun x ↦ Metric.mem_closure_iff.mpr ?_⟩
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨y, hy, hd'⟩ := hd n x
  exact ⟨y, mem_iUnion.mpr ⟨n, hy⟩, hd'.trans hn⟩

/-- TBE-OP-0809. Normality of the Wijsman hyperspace implies separability. -/
theorem normal_implies_separable : QagtPartQ2.CaoWijsmanNormalIffSeparableMetric := by
  intro X _ hn
  exact separable_of_no_net X (no_net hn)

/-- TBE-OP-1834. This specialization requires no extra use of uniform discreteness. -/
theorem uniformly_discrete :
    QagtPartQ2.CaoUniformlyDiscreteNonSeparableWijsmanNonNormal := by
  intro X _ _ h hn
  exact h (normal_implies_separable X hn)

/-- The coordinates indexed by a countable dense subset give a metrizable presentation. -/
theorem separable_metrizable (X : Type) [MetricSpace X] [SeparableSpace X] :
    @MetrizableSpace (VietorisHyperspace X) (QagtPartQ2.wijsmanTopology X) := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have := hc.to_subtype
  let φ (A : VietorisHyperspace X) (i : ↥D) := infDist i.val A.val
  have hφ : Injective φ := by
    intro A B h
    have hden : DenseRange (Subtype.val : ↥D → X) := by simpa [DenseRange] using hd
    have eq := hden.equalizer (continuous_infDist_pt A.val) (continuous_infDist_pt B.val) h
    apply Subtype.ext
    ext x
    rw [A.property.1.mem_iff_infDist_zero A.property.2,
      B.property.1.mem_iff_infDist_zero B.property.2, congrFun eq x]
  let t := induced φ inferInstance
  have eqt : QagtPartQ2.wijsmanTopology X = t := by
    apply le_antisymm
    · let : TopologicalSpace (VietorisHyperspace X) := QagtPartQ2.wijsmanTopology X
      exact continuous_iff_le_induced.mp (continuous_pi fun i : ↥D ↦ eval_cont i.val)
    · let : TopologicalSpace (VietorisHyperspace X) := t
      apply continuous_iff_le_induced.mp
      apply continuous_pi
      intro x
      let ev (y : X) (A : VietorisHyperspace X) := infDist y A.val
      have hu : TendstoUniformly ev (ev x) (𝓝 x) := by
        apply Metric.tendstoUniformly_iff.mpr
        intro ε hε
        filter_upwards [ball_mem_nhds x hε] with y hy
        intro A
        apply lt_of_le_of_lt ((lipschitz_infDist_pt A.val).dist_le_mul x y)
        simpa [dist_comm] using (mem_ball.mp hy)
      have hv : Continuous (ev x) := hu.continuous
        ((mem_closure_iff_frequently.mp (hd x)).mono fun y hy ↦
          (continuous_apply (⟨y, hy⟩ : ↥D)).comp (continuous_induced_dom (f := φ)))
      exact hv.congr fun A ↦ ((isGLB_infDist A.property.2).csInf_eq (A.property.2.image _)).symm
  rw [eqt]
  exact (IsEmbedding.induced hφ).metrizableSpace

/-- TBE-OP-0725. Normality of the Wijsman hyperspace is equivalent to metrizability. -/
theorem normal_iff_metrizable :
    SpmAndArxivSurveys.CaoDiMaioMeccarielloWijsmanNormalIffMetrizable := by
  intro X _
  let : TopologicalSpace (VietorisHyperspace X) := QagtPartQ2.wijsmanTopology X
  let : TopologicalSpace (SpmAndArxivSurveys.NonemptyClosed X) :=
    SpmAndArxivSurveys.wijsmanTopology X
  obtain ⟨e⟩ := TbeOp2536.same_hyperspace X
  constructor
  · intro hn
    have := normal_implies_separable X e.symm.normalSpace
    have := separable_metrizable X
    exact e.symm.isEmbedding.metrizableSpace
  · intro h
    infer_instance

end TopologyByExample.OpenProblems.Solutions.TbeOp0809

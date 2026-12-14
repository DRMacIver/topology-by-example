/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.MetricRealcompactness
public import TopologyByExample.OpenProblems.Solutions.TbeOp6720
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.BinaryCW
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.TriageBatch2Theorems

/-!
# Realcompact spaces of large cardinality

The double power set of the reals and the Erdős star with this label set have the
same cardinality. Iterating the power set preserves the condition that all countably
complete ultrafilters are principal, so both metric spaces are realcompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.LargeRealcompact

open FrontierMined TbeOp6720

private abbrev Labels := WithDiscreteTopology (Set (Set ℝ))

private theorem size : #Labels = 2 ^ ((2 : Cardinal) ^ 𝔠) := by
  rw [mk_congr (WithTopology.equiv (Set (Set ℝ)) ⊥), mk_set, mk_set, mk_real]

private theorem large : ¬ #Labels ≤ 2 ^ 𝔠 := by
  rw [size]
  exact (cantor _).not_ge

private theorem labels_realcompact : RealcompactSpace Labels :=
  realcompactSpace_of_metrizable_of_belowMeasurable (BelowMeasurable.double_power size)

private theorem labels_anticompact : AnticompactSpace Labels :=
  ⟨fun _ h ↦ h.finite_of_discrete⟩

/-- The discrete label space answers TBE-OP-8819. -/
theorem op8819 : Curated100Frontier8819 :=
  ⟨Labels, inferInstance, inferInstance, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-9659. -/
theorem op9659 : Curated100Frontier9659 :=
  ⟨Labels, inferInstance, isCompletelyMetrizableSpace_of_discreteTopology, labels_realcompact,
    large⟩

/-- The discrete label space answers TBE-OP-9714. -/
theorem op9714 : Curated100Frontier9714 :=
  ⟨Labels, inferInstance, inferInstance, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-9760. -/
theorem op9760 : Curated100Frontier9760 :=
  ⟨Labels, inferInstance, inferInstance, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-9990. -/
theorem op9990 : Curated100Frontier9990 := by
  obtain ⟨o, ho⟩ := discrete_linearlyOrderable (X := Labels)
  exact ⟨Labels, inferInstance, ⟨o, ho⟩, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-10240. -/
theorem op10240 : Curated100Frontier10240 :=
  ⟨Labels, inferInstance, inferInstance, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-10241. -/
theorem op10241 : Curated100Frontier10241 :=
  ⟨Labels, inferInstance, labels_realcompact, inferInstance, large⟩

/-- The discrete label space answers TBE-OP-10548. -/
theorem op10548 : Curated100Frontier10548 :=
  ⟨Labels, inferInstance, labels_anticompact, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-10688. -/
theorem op10688 : Curated100Frontier10688 :=
  ⟨Labels, inferInstance, CWComplexes.discrete_cwComplexSpace, labels_realcompact, large⟩

/-- The discrete label space answers TBE-OP-10691. -/
theorem op10691 : Curated100Frontier10691 :=
  ⟨Labels, inferInstance, inferInstance, labels_realcompact, large⟩

attribute [local instance high] labelMetric

private theorem star_realcompact : RealcompactSpace LargeStar := by
  let : CompleteSpace Labels := complete_completelyMetrizableMetric _
  have hsize : #LargeStar = #Labels := cardinal_star Labels (by
    rw [size]
    exact ((cantor _).trans (cantor _)).le)
  exact realcompactSpace_of_metrizable_of_belowMeasurable
    (BelowMeasurable.double_power (hsize.trans size))

private theorem star_biconnected : BiconnectedSpace LargeStar := by
  have := LargeStar.hasDispersionPoint
  exact inferInstance

/-- The Erdős star over the label space answers TBE-OP-9079. -/
theorem op9079 : Curated100Frontier9079 :=
  ⟨LargeStar, inferInstance, LargeStar.fixedPointProperty, star_realcompact,
    LargeStar.not_cardinal_le⟩

/-- The Erdős star over the label space answers TBE-OP-9809. -/
theorem op9809 : Curated100Frontier9809 :=
  ⟨LargeStar, inferInstance, LargeStar.hasDispersionPoint, star_realcompact,
    LargeStar.not_cardinal_le⟩

/-- The Erdős star over the label space answers TBE-OP-10294. -/
theorem op10294 : Curated100Frontier10294 :=
  ⟨LargeStar, inferInstance, star_biconnected, star_realcompact,
    LargeStar.not_cardinal_le⟩

end TopologyByExample.OpenProblems.Solutions.LargeRealcompact

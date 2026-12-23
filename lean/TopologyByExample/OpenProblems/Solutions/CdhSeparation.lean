/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.CdhSeparation
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Paracompactness

/-!
# Separation axioms for countable dense homogeneous spaces

Thin wrapper delegating the proofs of `t1_of_separable_cdh`, `t2_of_secondCountable_cdh`, and
`metrizable_of_secondCountable_cdh` to `TopologyByExample.Theorems.CdhSeparation` and applying
them to the seventeen frontier statements settled here.

This file was written by Codex (OpenAI GPT-6) working under the direction of
Evgenii Pavlov. It was refactored into a thin wrapper by Antigravity (Google's AI model)
working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.CdhSeparation

variable {X : Type*} [TopologicalSpace X] [SeparableSpace X]
  [CountableDenseHomogeneousSpace X]

/-- Separable countable dense homogeneous spaces have closed singletons. -/
theorem t1_of_separable_cdh : T1Space X :=
  TopologyByExample.t1_of_separable_cdh

/-- TBE-OP-7476. -/
theorem op7476 : ¬ Curated100Frontier7476 := by
  rintro ⟨X, t, hc, hs, h⟩
  exact h t1_of_separable_cdh

/-- TBE-OP-7667. -/
theorem op7667 : ¬ Curated100Frontier7667 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : SeparableSpace X := CompactHausdorff.hereditarilySeparable_separable
  exact h t1_of_separable_cdh

/-- TBE-OP-8228. -/
theorem op8228 : ¬ Curated100Frontier8228 := by
  rintro ⟨X, t, hc, hs, h⟩
  exact h t1_of_separable_cdh

section SecondCountable

variable {Y : Type*} [TopologicalSpace Y]
  [SecondCountableTopology Y] [CountableDenseHomogeneousSpace Y]

/-- Distinct points in a second-countable CDH space have disjoint neighbourhoods. -/
theorem t2_of_secondCountable_cdh : T2Space Y :=
  TopologyByExample.t2_of_secondCountable_cdh

/-- Every second-countable CDH space is metrizable. -/
theorem metrizable_of_secondCountable_cdh : MetrizableSpace Y :=
  TopologyByExample.metrizable_of_secondCountable_cdh

end SecondCountable

/-- TBE-OP-7092. -/
theorem op7092 : ¬ Curated100Frontier7092 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h ⟨fullyT4Space_of_normalSpace_of_paracompactSpace, inferInstance⟩

/-- TBE-OP-7265. -/
theorem op7265 : ¬ Curated100Frontier7265 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-7366. -/
theorem op7366 : ¬ Curated100Frontier7366 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h soberSpace_of_t2Space

/-- TBE-OP-7528. -/
theorem op7528 : ¬ Curated100Frontier7528 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-7536. -/
theorem op7536 : ¬ Curated100Frontier7536 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-7558. -/
theorem op7558 : ¬ Curated100Frontier7558 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-7656. -/
theorem op7656 : ¬ Curated100Frontier7656 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-7787. -/
theorem op7787 : ¬ Curated100Frontier7787 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-7845. -/
theorem op7845 : ¬ Curated100Frontier7845 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h fullyT4Space_of_normalSpace_of_paracompactSpace

/-- TBE-OP-7846. -/
theorem op7846 : ¬ Curated100Frontier7846 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h ⟨fun S ↦ by infer_instance⟩

/-- TBE-OP-7895. -/
theorem op7895 : ¬ Curated100Frontier7895 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h ⟨fun _ _ h₁ _ h₂ _ ↦ h₁.inter_right h₂.isClosed⟩

/-- TBE-OP-8292. -/
theorem op8292 : ¬ Curated100Frontier8292 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-8334. -/
theorem op8334 : ¬ Curated100Frontier8334 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

/-- TBE-OP-8513. -/
theorem op8513 : ¬ Curated100Frontier8513 := by
  rintro ⟨X, t, hc, hs, h⟩
  have : MetrizableSpace X := metrizable_of_secondCountable_cdh
  exact h inferInstance

end TopologyByExample.OpenProblems.Solutions.CdhSeparation

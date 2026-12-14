/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.ListWedge
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactnessVariants

/-!
# Further properties of the wedge with a large discrete family of petals

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts

open FrontierMined ListWedge

private theorem has_hasDispersionPoint : HasDispersionPoint Large := inferInstance

private theorem has_biconnected : BiconnectedSpace Large :=
  inferInstance

private theorem no_sigmaCompact : ¬(SigmaCompactSpace Large) := by
  intro h
  apply Large.not_lindelofSpace
  exact inferInstance

private theorem no_sigmaLocallyCompact : ¬(SigmaCompactSpace Large ∧ WeaklyLocallyCompactSpace
    Large) := by
  intro h
  apply no_sigmaCompact
  exact sigmaCompactSpace_of_sigmaLocallyCompact h

private theorem has_t1 : T1Space Large := inferInstance

private theorem has_t0 : T0Space Large :=
  inferInstance

private theorem no_weightAtMostC : ¬(WeightAtMostContinuum Large) := by
  intro h
  have := has_t0
  apply Large.not_cardinalityAtMostTwoToContinuum
  exact CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

/-- TBE-OP-6963 follows from the wedge with a large discrete family of petals. -/
theorem op6963 : Curated100Frontier6963 :=
  ⟨Large, inferInstance, has_biconnected, Large.not_fixedPointProperty, no_sigmaCompact⟩

/-- TBE-OP-7034 follows from the wedge with a large discrete family of petals. -/
theorem op7034 : Curated100Frontier7034 :=
  ⟨Large, inferInstance, has_biconnected, Large.not_fixedPointProperty, no_sigmaLocallyCompact⟩

/-- TBE-OP-7420 follows from the wedge with a large discrete family of petals. -/
theorem op7420 : Curated100Frontier7420 :=
  ⟨Large, inferInstance, has_hasDispersionPoint, Large.not_fixedPointProperty,
    Large.not_lindelofSpace⟩

/-- TBE-OP-7544 follows from the wedge with a large discrete family of petals. -/
theorem op7544 : Curated100Frontier7544 :=
  ⟨Large, inferInstance, has_biconnected, Large.not_fixedPointProperty, Large.not_lindelofSpace⟩

/-- TBE-OP-7566 follows from the wedge with a large discrete family of petals. -/
theorem op7566 : Curated100Frontier7566 :=
  ⟨Large, inferInstance, has_hasDispersionPoint, Large.not_cardinalityAtMostTwoToContinuum,
    Large.not_fixedPointProperty⟩

/-- TBE-OP-7576 follows from the wedge with a large discrete family of petals. -/
theorem op7576 : Curated100Frontier7576 :=
  ⟨Large, inferInstance, has_hasDispersionPoint, Large.not_fixedPointProperty, no_sigmaCompact⟩

/-- TBE-OP-7733 follows from the wedge with a large discrete family of petals. -/
theorem op7733 : Curated100Frontier7733 :=
  ⟨Large, inferInstance, has_hasDispersionPoint, Large.not_fixedPointProperty,
    no_sigmaLocallyCompact⟩

/-- TBE-OP-7743 follows from the wedge with a large discrete family of petals. -/
theorem op7743 : Curated100Frontier7743 :=
  ⟨Large, inferInstance, has_hasDispersionPoint, Large.not_fixedPointProperty, no_weightAtMostC⟩

/-- TBE-OP-7986 follows from the wedge with a large discrete family of petals. -/
theorem op7986 : Curated100Frontier7986 :=
  ⟨Large, inferInstance, has_biconnected, Large.not_fixedPointProperty, no_weightAtMostC⟩

/-- TBE-OP-8012 follows from the wedge with a large discrete family of petals. -/
theorem op8012 : Curated100Frontier8012 :=
  ⟨Large, inferInstance, has_biconnected, Large.not_cardinalityAtMostTwoToContinuum,
    Large.not_fixedPointProperty⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts

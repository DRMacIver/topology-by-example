/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.ListWedge
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03

/-!
# Further properties of the wedge with the bouquet over Solomon’s space

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6700.SolomonFacts

open FrontierMined ListWedge

private theorem has_hasDispersionPoint : HasDispersionPoint Solomon := inferInstance

private theorem no_metacompact : ¬(MetacompactSpace Solomon) := by
  intro h
  apply ListWedge.Solomon.not_countablyMetacompactSpace
  exact inferInstance

private theorem has_biconnected : BiconnectedSpace Solomon :=
  inferInstance

/-- TBE-OP-7290 follows from the wedge with the bouquet over Solomon’s space. -/
theorem op7290 : Curated100Frontier7290 :=
  ⟨Solomon, inferInstance, has_hasDispersionPoint,
    ListWedge.Solomon.not_countablyMetacompactSpace,
    ListWedge.Solomon.not_fixedPointProperty⟩

/-- TBE-OP-7555 follows from the wedge with the bouquet over Solomon’s space. -/
theorem op7555 : Curated100Frontier7555 :=
  ⟨Solomon, inferInstance, has_hasDispersionPoint,
    ListWedge.Solomon.not_fixedPointProperty,
    no_metacompact⟩

/-- TBE-OP-7850 follows from the wedge with the bouquet over Solomon’s space. -/
theorem op7850 : Curated100Frontier7850 :=
  ⟨Solomon, inferInstance, has_biconnected,
    ListWedge.Solomon.not_fixedPointProperty, no_metacompact⟩

/-- TBE-OP-7866 follows from the wedge with the bouquet over Solomon’s space. -/
theorem op7866 : Curated100Frontier7866 :=
  ⟨Solomon, inferInstance, has_biconnected,
    ListWedge.Solomon.not_countablyMetacompactSpace,
    ListWedge.Solomon.not_fixedPointProperty⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6700.SolomonFacts

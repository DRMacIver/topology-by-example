/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.OmegaOneOmegaTwoPGroup

/-!
# Solutions to `TBE-OP-10190`, `10911`, `10999`, and witnesses for `10419`, `10814`

`TopologyByExample.OmegaOneOmegaTwoPGroup` is a Hausdorff abelian topological group (hence
homogeneous) whose underlying topology is a P-space (hence sequentially discrete, anticompact, and
without nontrivial convergent sequences) that is not radial. This resolves `TBE-OP-10190`,
`10911` and `10999` positively in ZFC. It also gives alternative ZFC witnesses for `TBE-OP-10419`
and `10814`, whose credited solutions are in `CuratedWitnesses.FragaRodriguesGroup`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.OmegaOneOmegaTwoPGroup
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOpOmegaOneOmegaTwoPGroup

/-- Resolution of `TBE-OP-10190`: `OmegaOneOmegaTwoPGroup` is a non-radial topological P-group. -/
theorem curated100Frontier10190 : Curated100Frontier10190 :=
  ⟨OmegaOneOmegaTwoPGroup, inferInstance, admitsTopologicalGroupStructure, pSpace, not_radialSpace⟩

/-- Alternative witness for `TBE-OP-10419`: `OmegaOneOmegaTwoPGroup` is a non-radial topological
group with no nontrivial convergent sequences. -/
theorem curated100Frontier10419 : Curated100Frontier10419 :=
  ⟨OmegaOneOmegaTwoPGroup, inferInstance, admitsTopologicalGroupStructure,
    not_hasNontrivialConvergentSequence, not_radialSpace⟩

/-- Alternative witness for `TBE-OP-10814`: `OmegaOneOmegaTwoPGroup` is a non-radial sequentially
discrete topological group. -/
theorem curated100Frontier10814 : Curated100Frontier10814 :=
  ⟨OmegaOneOmegaTwoPGroup, inferInstance, admitsTopologicalGroupStructure,
    sequentiallyDiscreteSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-10911`: `OmegaOneOmegaTwoPGroup` is a non-radial anticompact
topological group. -/
theorem curated100Frontier10911 : Curated100Frontier10911 :=
  ⟨OmegaOneOmegaTwoPGroup, inferInstance, admitsTopologicalGroupStructure,
    anticompactSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-10999`: `OmegaOneOmegaTwoPGroup` is a homogeneous non-radial
P-space. -/
theorem curated100Frontier10999 : Curated100Frontier10999 :=
  ⟨OmegaOneOmegaTwoPGroup, inferInstance, homogeneousSpace, pSpace, not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOpOmegaOneOmegaTwoPGroup

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.OmegaOneOmegaTwoPSpace

/-!
# Non-radial P-space witnesses from `OmegaOneOmegaTwoPSpace`

`TopologyByExample.OmegaOneOmegaTwoPSpace` is a P-space that is not radial and satisfies
`FullyT4Space ∧ T1Space`, `FunctionallyHausdorffSpace`, `CompletelyRegularSpace`,
`TotallyDisconnectedSpace`, `SemiregularSpace`, `Cardinal.mk X ≤ 2 ^ Cardinal.continuum`,
`T25Space`, `HereditarilyParacompactSpace`, `CompletelyNormalSpace`, and `ScatteredSpace`.
This resolves `TBE-OP-9241`, `9332`, `9386`, `9699`, `9982`, `10446`, `10998`, `11106` and
`11123` positively in ZFC. It also gives a second ZFC witness for `TBE-OP-10203`, which is
credited to a separate solution using the club fan.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.OmegaOneOmegaTwoPSpace
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOpOmegaOneOmegaTwoPSpace

/-- Resolution of `TBE-OP-9241`: `OmegaOneOmegaTwoPSpace` is a fully `T₄` `T₁` non-radial
P-space. -/
theorem curated100Frontier9241 : Curated100Frontier9241 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, ⟨fullyT4Space, inferInstance⟩, pSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-9332`: `OmegaOneOmegaTwoPSpace` is a functionally Hausdorff non-radial
P-space. -/
theorem curated100Frontier9332 : Curated100Frontier9332 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, functionallyHausdorffSpace, pSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-9386`: `OmegaOneOmegaTwoPSpace` is a completely regular non-radial
P-space. -/
theorem curated100Frontier9386 : Curated100Frontier9386 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, completelyRegularSpace, pSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-9699`: `OmegaOneOmegaTwoPSpace` is a totally disconnected non-radial
P-space. -/
theorem curated100Frontier9699 : Curated100Frontier9699 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, pSpace, totallyDisconnectedSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-9982`: `OmegaOneOmegaTwoPSpace` is a semiregular non-radial P-space. -/
theorem curated100Frontier9982 : Curated100Frontier9982 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, pSpace, semiregularSpace, not_radialSpace⟩

/-- A second witness for `TBE-OP-10203` (credited elsewhere): `OmegaOneOmegaTwoPSpace` is a
non-radial P-space of cardinality at most `2 ^ 𝔠`. -/
theorem curated100Frontier10203 : Curated100Frontier10203 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, card_le_two_pow_continuum, pSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-10446`: `OmegaOneOmegaTwoPSpace` is a `T₂.₅` non-radial P-space. -/
theorem curated100Frontier10446 : Curated100Frontier10446 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, pSpace, t25Space, not_radialSpace⟩

/-- Resolution of `TBE-OP-10998`: `OmegaOneOmegaTwoPSpace` is a hereditarily paracompact
non-radial P-space. -/
theorem curated100Frontier10998 : Curated100Frontier10998 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, hereditarilyParacompactSpace, pSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-11106`: `OmegaOneOmegaTwoPSpace` is a completely normal non-radial
P-space. -/
theorem curated100Frontier11106 : Curated100Frontier11106 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, completelyNormalSpace, pSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-11123`: `OmegaOneOmegaTwoPSpace` is a scattered non-radial P-space. -/
theorem curated100Frontier11123 : Curated100Frontier11123 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, pSpace, scatteredSpace, not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOpOmegaOneOmegaTwoPSpace

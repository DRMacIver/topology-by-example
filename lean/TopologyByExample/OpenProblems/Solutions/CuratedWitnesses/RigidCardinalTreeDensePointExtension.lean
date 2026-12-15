/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.RigidTreeProperties
public import TopologyByExample.Theorems.ConnectednessExtremes

/-!
# Witnesses from the dense point extension of the rigid cardinal tree

Adjoin to the rigid labelled tree one point whose neighbourhoods are the sets with nowhere dense
complement. The resulting space is rigid, connected, sequentially discrete and has the fixed point
property; it is meagre in itself, not Lindelöf, not normal and fails the countable chain condition.
Hence it is not `σ`-compact and not fully $T_4$. A connected extremally disconnected space is
hyperconnected, and a hyperconnected space satisfies the countable chain condition, so the space
is not extremally disconnected.

These facts settle TBE-OP-7922, 9083 and 10850 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace
  TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.RigidCardinalTreeDensePointExtension

open FrontierMined TopologyByExample.Spaces

/-- The dense point extension of the rigid cardinal tree, as a carrier for the witnesses below. -/
abbrev X : Type := RigidTree.DenseExtension

/-- TBE-OP-7922: a rigid sequentially discrete space that is not extremally disconnected. -/
theorem op7922 : Curated100Frontier7922 :=
  ⟨X, inferInstance, inferInstance, inferInstance, fun _ =>
    have := preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace (X := X)
    RigidTree.DenseExtension.not_countableChainCondition
      countableChainCondition_of_preirreducibleSpace⟩

/-- TBE-OP-9083: a rigid space that fails the countable chain condition and is not fully
`T₄`. -/
theorem op9083 : Curated100Frontier9083 :=
  ⟨X, inferInstance, inferInstance, RigidTree.DenseExtension.not_countableChainCondition,
    fun _ => RigidTree.DenseExtension.not_normalSpace inferInstance⟩

/-- TBE-OP-10850: a space with the fixed point property that is meagre in itself and is not
`σ`-compact. -/
theorem op10850 : Curated100Frontier10850 :=
  ⟨X, inferInstance, inferInstance, RigidTree.DenseExtension.not_not_isMeagre_univ,
    fun _ => RigidTree.DenseExtension.not_lindelofSpace inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.RigidCardinalTreeDensePointExtension

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Spaces.RigidTreeProperties
public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Witnesses from the rigid ordered tree

The rigid ordered tree is rigid and linearly orderable, hence radial, but it is not countably
tight. A sequential space is countably tight and a first-countable space is sequential, so the
tree is neither sequential nor first-countable.

These facts settle TBE-OP-8832 and 8920 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.RigidOrderedTree

open FrontierMined TopologyByExample.Spaces

/-- The rigid ordered tree, as a carrier for the witnesses below. -/
abbrev X : Type := OrderedTree.X

private theorem radialSpace : RadialSpace X :=
  CompactHausdorff.linearlyOrderable_radial OrderedTree.linearlyOrderable

private theorem not_sequentialSpace : ¬SequentialSpace X := fun _ =>
  OrderedTree.not_countablyTightSpace CompactHausdorff.sequential_countablyTight

/-- TBE-OP-8832: a radial rigid space that is not first-countable. -/
theorem op8832 : Curated100Frontier8832 :=
  ⟨X, inferInstance, radialSpace, inferInstance, fun _ => not_sequentialSpace inferInstance⟩

/-- TBE-OP-8920: a radial rigid space that is not sequential. -/
theorem op8920 : Curated100Frontier8920 :=
  ⟨X, inferInstance, radialSpace, inferInstance, not_sequentialSpace⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.RigidOrderedTree

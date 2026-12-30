/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveFree.Normal
public import TopologyByExample.Theorems.ProjectiveFree.Reflection
import TopologyByExample.Theorems.ProjectiveFree.Diamond

/-!
# Binary Souslin trees with reflection for pairs

Jensen's diamond construction followed by projection to two
letters gives a normal binary Souslin tree retaining pair
reflection. The integer tree comes from Deklan Webster's theorem
`exists_free`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveFree

open SuslinLine

open OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {f : Ω → Row} {E : Encoding}

/-- The projected binary tree. -/
def tree (E : Encoding) (hf : Free f) : BinarySouslinTree where
  nodes := nodes E f
  nonempty := range_nonempty _
  height := height
  binary := binary
  zero := zero
  initial := initial hf
  split := split hf
  normal := normal hf
  antichains := antichains hf

/-- The projected tree retains reflection for pairs of nodes. -/
theorem reflects_pairs (E : Encoding) (hf : Free f) : ReflectsPairs (tree E hf) :=
  reflect hf

/-- Under diamond there exists a normal binary Souslin tree in
which relations on pairs reflect at arbitrarily high levels. -/
theorem exists_reflecting_tree (h : OrdinalCombinatorics.Diamond) :
    ∃ T : BinarySouslinTree, ReflectsPairs T := by
  obtain ⟨f,hf⟩ := exists_free h
  let A : Encoding := ⟨fun k ↦ decide (k = 1),fun b ↦ by
    cases b
    · exact ⟨0,by decide⟩
    exact ⟨1,by decide⟩⟩
  exact ⟨tree A hf,reflects_pairs A hf⟩

end TopologyByExample.ProjectiveFree

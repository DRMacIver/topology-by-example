/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OneSidedCoding.Extend
public import TopologyByExample.Forcing.PartitionQSet.Preserve

/-!
# The one-sided coding forcing preserves the lines

The conditions of the one-sided coding are partial functions with a requirement on each row of an
almost disjoint family. Therefore the general one-step preservation theorem for such forcings
applies.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OneSidedLines

open TransitiveModel PartitionTight PartitionQSet OneSidedCoding PPointLimit PartitionForcing
open BoundedQSet (IsCode IsTower)

variable {M : CTM.{u}} {C Ω B A e Y X : ZFSet.{u}}

/-- **One-step preservation.** The forcing which codes a set by a tower preserves the lines, for
submodels which contain a parameter for the tower. The coded set need not be a parameter. -/
theorem preservesLines_codePoset {hB : B ∈ M.carrier} {hA : A ∈ M.carrier} {he : e ∈ M.carrier}
    {hY : Y ∈ M.carrier} (hX : ∀ θ N, ArithModel M.carrier θ N → X ∈ N →
      A ∈ N ∧ e ∈ N ∧ rndBinSeqs.{u} ∈ N) :
    PreservesLines M.carrier (codePoset M.carrier aleph1In_mem hB hA he hY) C Ω B X := by
  by_cases hset : IsCode e ∧ IsTower M.carrier (aleph1In M.carrier) B A .unbounded
  · exact preservesLines_of_rowCoding
      (OneSidedCoding.Setting.coding ⟨⟨hB, hA, he, hY, hset.1, hset.2⟩⟩)
      (fun a ha b hb ↦ codePoset_le.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨ha, hb, h⟩⟩) rfl hX
  · exact preservesLines_of_single (fun p hp ↦ (mem_codeP.mp hp).2.resolve_right fun h ↦ hset h.1)
      C Ω B X

end TopologyByExample.Forcing.OneSidedLines

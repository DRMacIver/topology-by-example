/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Reset
import TopologyByExample.Theorems.RichTrees.Selection
import TopologyByExample.Theorems.RichTrees.Hurewicz
import all TopologyByExample.Theorems.TinyBundle002
import all TopologyByExample.Theorems.SparseTwin006
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Strict implications for selections on branches under CH

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped MeasureTheory

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149 CardinalCharacteristics

variable {T : Set Bits}

open SelectionPrinciples RichTrees

/-- Under CH, some labels pass the α₂ test for continuous images of
all subspaces and fail uniform closed-membership α₄. -/
theorem hereditary_not_uniform (hCH : continuum.{0} = aleph 1) :
    ∃ T : Set Bits,
      (∀ D ⊆ T, ∀ g : D → Bits, Continuous g → Space .two (branches (range g)).compactum) ∧
      ¬OnFamilies .four (fun U : Set T ↦ IsClosed U) ∧
      Space .two (branches T).compactum ∧ ¬Space .half (branches T).compactum := by
  obtain ⟨S, h, 𝒰, h𝒰, hn⟩ := exists_hurewicz hCH
  refine hereditary_not_uniform_of_real (S := S) h ?_
  intro hs
  obtain ⟨U, hU, hg⟩ := hs 𝒰 (fun n ↦ (h𝒰 n).1)
  exact hn U hU hg.2

/-- Under CH, uniform closed-membership α₂ on all subspaces need not
give the first branch property. -/
theorem uniform_not_half (hCH : continuum.{0} = aleph 1) :
    ∃ T : Set Bits, (∀ D ⊆ T, OnFamilies .two (fun U : Set D ↦ IsClosed U)) ∧
      Space .two (branches T).compactum ∧ ¬Space .half (branches T).compactum := by
  obtain ⟨S, h, r, hr, hu⟩ := exists_selective hCH
  obtain ⟨f, hf, hfu⟩ := reset_unbounded hr hu
  exact uniform_not_half_of_real (S := S) h hf hfu

end TopologyByExample.Alpha.Branch

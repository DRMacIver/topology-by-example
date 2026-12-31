/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoTorusTest
public import TopologyByExample.Spaces.AlphaTwoTorusExamples
public import TopologyByExample.Spaces.AlphaTwoTorusLarge
public import TopologyByExample.Spaces.AlphaTwoTorusCompact
public import TopologyByExample.Spaces.AlphaTwoTree
public import TopologyByExample.Spaces.AlphaRoot
public import TopologyByExample.Theorems.AlphaProductsTestSpace
import all TopologyByExample.Theorems.AlphaTwoTorusSpace
import all TopologyByExample.Theorems.AlphaTwoTorusTest
import all TopologyByExample.Spaces.LeafBundle013

/-!
# Connected extensions of almost discrete spaces

Use a fixed family of paired rows to extend the increasing word tree,
the labelled almost-disjoint space and the matrix with two ultrafilter
tests. The first two inputs are available in ZFC.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Cardinal

namespace TopologyByExample.Alpha.Torus.Branch

variable {X : Type} [TopologicalSpace X] [Countable X] [Nontrivial X]
  (h : T1Space X ∧ AlmostDiscreteSpace X)

include h in
theorem embeds : ∃ f : X → K, IsEmbedding f ∧ 0 ∈ range f := by
  have := h.1
  have := h.2
  obtain ⟨g, hg⟩ := UniversalSpaces.exists_isEmbedding_tychonoffCube
    ((small_weight (X := X)).trans_eq card.symm)
  obtain ⟨u, hu⟩ := arc
  let v : X → K := fun x ↦ u ∘ g x
  have hv : IsEmbedding v := (IsEmbedding.piMap fun _ : I ↦ hu).comp hg
  let x := Classical.arbitrary X
  exact ⟨fun y ↦ v y - v x, (Homeomorph.subRight _).isEmbedding.comp hv, x, sub_self _⟩

/-- A chosen embedding with zero in its range. -/
def f : X → K := (embeds h).choose

/-- A fixed matrix with full countable projections. -/
def a := Classical.choice matrix

/-- The matrix and embedded copy used in the extension. -/
def input : Input := ⟨a, range (f h), (embeds h).choose_spec.2⟩

theorem countable : Countable (input h).S := (countable_range (f h)).to_subtype

/-- The extension of the chosen image of the input. -/
abbrev Carrier := ↥(a.extension (range (f h)))

private theorem embedding : IsEmbedding (f h) := (embeds h).choose_spec.1

/-- The input embeds as the closed fibre above zero. -/
theorem closed : ∃ g : X → Carrier h, IsClosedEmbedding g :=
  ⟨_, (a.closed_copy _ 0).comp (embedding h).toHomeomorph.isClosedEmbedding⟩

instance : Nontrivial (Carrier h) := by
  obtain ⟨g, hg⟩ := closed h
  exact hg.injective.nontrivial

instance : ConnectedSpace (Carrier h) := a.connected_extension _ (range_nonempty (f h))

instance : PseudocompactSpace (Carrier h) :=
  (a.full_extension _ (range_nonempty (f h))).pseudocompact

/-- All five sequence amalgamation properties transfer exactly. -/
theorem alpha (k : Kind) : Space k (Carrier h) ↔ Space k X := by
  let e := (embedding h).toHomeomorph
  exact (a.copies _).space_iff.trans (space_iff e).symm

/-- The same is true of Ramsey selection. -/
theorem ramsey : Ramsey (Carrier h) ↔ Ramsey X := by
  let e := (embedding h).toHomeomorph
  exact (a.copies _).ramsey_iff.trans
    ⟨fun hr ↦ hr.inducing e.isInducing, fun hr ↦ hr.inducing e.symm.isInducing⟩

open PowerMatrices CardinalCharacteristics

/-- A countable input with the two ultrafilter tests. -/
abbrev upper (ht : towerNumber = 𝔠) := model Alpha.Matrix.half ht

theorem separation (ht : towerNumber = 𝔠) :
    T1Space (Point (upper ht)) ∧ AlmostDiscreteSpace (Point (upper ht)) :=
  ⟨t1 _, almostDiscrete _⟩

theorem positive (ht : towerNumber = 𝔠) : Space .half (Point (upper ht)) :=
  positive_of_plan _ (model_plan Alpha.Matrix.half ht)

theorem negative (ht : towerNumber = 𝔠) : ¬Space .one (Point (upper ht)) :=
  negative_of_plan _ (model_plan Alpha.Matrix.half ht)

end TopologyByExample.Alpha.Torus.Branch

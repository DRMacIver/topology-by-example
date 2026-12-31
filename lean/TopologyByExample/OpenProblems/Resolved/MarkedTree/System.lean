/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MarkedTree.Compact
public import TopologyByExample.Theorems.MarkedTree.Normal
public import TopologyByExample.Theorems.MarkedTree.Selection

/-!
# A completely normal Corson compactum from a marked tree

Use the space of paths at each level, with the cone of all paths through a tip's
height. An ancestor gives a larger cone, so the finite selections from the
marked ladders yield the required covers. In the one-point compactification the
open subspace of levels and tips fails to be paracompact.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.MarkedTree

open Cardinal CardinalCharacteristics Set LadderCones

namespace Labels

variable (T : Labels)

private def layer : GruenhageKoszmider.Layer Height where
  Pt := T.Path
  cone := T.cone
  clopen := T.clopen_cone
  base := root
  root := T.cone_root
  separates _ _ h := path_ext h

private def system (h : ∀ A, ∃ D, IsClub D ∧ T.Covers A D)
    (hp : ℵ₁ < pseudoIntersectionNumber) : LSys Tip Level where
  Label := Height
  L _ := T.layer
  p := rank
  X := T.ladder
  low := T.ladder_low
  unbounded := T.ladder_unbounded
  word a _ := a.val
  nonempty a _ _ := T.cone_nonempty a.val
  inj _ := Subtype.val_injective.injOn
  select S := by
    obtain ⟨F, hf, hs, hv⟩ := T.select h hp S
    refine ⟨F, hf, hs, fun a ↦ ?_⟩
    obtain ⟨k, hk⟩ := hv a
    refine ⟨k, fun l hl hn ↦ ⟨fun ha x hx ↦ ?_, (hk l hl hn).2⟩⟩
    obtain ⟨b, hb, hba⟩ := (hk l hl hn).1 ha
    exact mem_iUnion₂.mpr ⟨b, hb, hba.cone_subset hx⟩
  crowded := T.ladder_crowded

end Labels

/-- The compactification from the marked tree principle when `ℵ₁ < 𝔭`. -/
theorem exists_counterexample (h : MarkedTreePrinciple) (hp : ℵ₁ < pseudoIntersectionNumber) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      CompletelyNormalSpace X ∧ CorsonCompactSpace X ∧ ¬ HereditarilyParacompactSpace X := by
  obtain ⟨T, hT⟩ := h
  let G := T.system hT hp
  exact ⟨OnePoint (Sp G), inferInstance, inferInstance, inferInstance, completelyNormal G,
    corson G (fun _ x ↦ Labels.countable_cones (T := T) x), not_hereditarilyParacompact G⟩

end TopologyByExample.MarkedTree

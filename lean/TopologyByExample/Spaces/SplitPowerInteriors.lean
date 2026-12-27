/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerOpen
public import TopologyByExample.Spaces.SplitPowerWitness

/-!
# Open subspaces of split Cantor powers

The supported matching argument supplies separable countable dense
homogeneous open subspaces. Starting with the cube, some of these
open subspaces are not normal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

namespace SplitSet

variable (A : SplitSet) (I : Type) [Countable I]

theorem open_cdh (U : Set (I → A.Point)) (ho : IsOpen U) :
    SeparableSpace U ∧ CountableDenseHomogeneousSpace U := by
  have := A.separable I
  exact ⟨ho.isOpenEmbedding_subtypeVal.separableSpace,
    (schedulable A.saturated A.oscillates A.lambda).open_cdh ho⟩

theorem nonnormal (h : Three I) : ∃ U : Set (I → A.Point),
    IsOpen U ∧ LocallyCompactSpace U ∧ SeparableSpace U ∧
      CountableDenseHomogeneousSpace U ∧ ¬NormalSpace U := by
  have ha := A.fails_complete I h
  rw [completelyNormalSpace_iff_forall_isOpen_normalSpace] at ha
  push Not at ha
  obtain ⟨U, ho, hn⟩ := ha
  obtain ⟨hs, hc⟩ := A.open_cdh I U ho
  exact ⟨U, ho, ho.locallyCompactSpace, hs, hc, hn⟩

end SplitSet

end TopologyByExample.SplitPower

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.Branching
public import TopologyByExample.Theorems.CoreBase.Homotopy
public import TopologyByExample.Theorems.CoreBase.RealTests
import Mathlib.Tactic.NormNum

/-!
# A uniform base for all choices of the four signs

A countable path-connected Alexandrov space supplies the desired homotopy
type. The integer grid and time axis provide the remaining properties,
including two distinguished incomparable marks over one and two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace ContinuousMap

namespace TopologyByExample.CoreBase

open Space

/-- The marked base built on the time axis, with the given vertex retained on the final
interval when the cut-point parameter is set. -/
def Space.data {F : Type} [TopologicalSpace F] [Countable F] [T0Space F]
    [PathConnectedSpace F] [AlexandrovDiscrete F] (v : F × Grid) (P C Q N : Bool) :
    Data F P C Q N := by
  let p : marks v P C Q := ⟨axis v C Q 1 ⟨zero_le_one, fun _ ↦ by norm_num⟩,
    1, Rat.cast_one⟩
  let q : marks v P C Q := ⟨axis v C Q 2 ⟨by norm_num, fun _ ↦ by norm_num⟩,
    2, by norm_num [time, axis, ordinary]⟩
  have ht : p.val.time ≠ q.val.time := by
    change (1 : ℝ) ≠ 2
    norm_num
  have hc : ConnectedSpace (Space v P C Q) := connected
  exact {
    B := Space v P C Q
    connected := hc
    second := second
    sigma := sigma
    dim := dim
    homotopy := ⟨equivalence v P C Q⟩
    cozero := cozero
    pseudo := pseudo
    D := marks v P C Q
    countable := countable_marks
    dense := dense_marks
    p := p
    q := q
    not_pq := fun h ↦ ht (spec_time h)
    not_qp := fun h ↦ ht (spec_time h).symm
    above_p := fun _ ↦ above_mark p.property
    above_q := fun _ ↦ above_mark q.property
    rigid := rigid
    off := fun x _ ↦ branching x
    cut := cut
    puncture := puncture
    Active := active v P C Q N
    active_all := active_all
    inactive := inactive
    active_many := active_many }

/-- The space required for the base exists for every choice of the four
signs and every supplied countable path-connected T₀ Alexandrov space. -/
theorem exists_data (F : Type) [TopologicalSpace F] [Countable F] [T0Space F]
    [PathConnectedSpace F] [AlexandrovDiscrete F] (P C Q N : Bool) :
    Nonempty (Data F P C Q N) := by
  obtain ⟨f⟩ := (inferInstance : Nonempty F)
  exact ⟨Space.data (f, Grid.origin) P C Q N⟩

end TopologyByExample.CoreBase

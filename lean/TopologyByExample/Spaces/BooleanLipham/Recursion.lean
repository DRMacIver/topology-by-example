/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.MeetTask
public import TopologyByExample.Spaces.BooleanLipham.Process

/-!
# The recursion through all cuts and tests

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups CardinalCharacteristics

variable {X : Type} [AddCommGroup X] [TopologicalSpace X] {f : X → ℝ}
  {H : AddSubgroup (Coordinate → X)} {B : Set X}

variable {D : Set (Set X)} {d : ℕ → Coordinate → X} {m : Coordinate → ℕ}

variable [IsTopologicalAddGroup X] [PolishSpace X] [LocallyConnectedSpace X] [ConnectedSpace X]

theorem process_exists (w : Wall f) (hm : meagreCoveringNumber = 𝔠)
    (hd : DenseRange d) (hw : WallDense f d m) (hD : D.Countable) (T : Stage → Task D) :
    ∃ p, Process f d T p := by
  have ex (a : Stage) (r : ∀ b, b < a → Entry X) :
      ∃ z : Entry X, Step f d (T a) a (history d a r) (bans a r) z.1 z.2 := by
    obtain ⟨x,b,h⟩ := step_exists w hm hd hw hD (small_history d a r) (small_bans a r)
      (fun n ↦ AddSubgroup.subset_closure (.inl (mem_range_self n))) (T a) a
    exact ⟨(x,b), h⟩
  let p : Stage → Entry X := wellFounded_lt.fix fun a r ↦ (ex a r).choose
  refine ⟨p, fun a ↦ ?_⟩
  have hp : p a = (ex a fun b _ ↦ p b).choose := by
    unfold p
    rw [WellFounded.fix_eq]
  rw [hp, built, rows, image_eq_range]
  exact (ex a fun b _ ↦ p b).choose_spec

end TopologyByExample.BooleanLipham

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Expanded.Choquet
public import TopologyByExample.Theorems.ScottGames.WAnchors.Exact
public import TopologyByExample.Theorems.QuasiForward

/-!
# Adding W to the twenty-seven coordinates of PR 3112

For a W-space without first countability, all four properties
introduced in PR 3112 must fail. Thus all witnesses and exclusions
in the old trial for this case transfer exactly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Study

/-- The four extra bits, inserted immediately before W in the data file. -/
def four (X : Type) [TopologicalSpace X] : List Prop :=
  [QuasiMetrizableSpace X, CompletelyQuasiMetrizableSpace X,
    ConvergentlyStronglyChoquetSpace X, QuasiPolishSpace X]

/-- A signed 28-coordinate realization, split at the four inserted bits.
The first argument lists the original 23 properties and W in that order.
The second argument lists the inserted bits in the order of PR 3112. -/
def Extended (r v : List Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), T0Space X ∧ values X = r ∧ four X = v

variable {r v : List Prop}

theorem four_of_win (hw : r.getD 23 False) (hf : ¬r.getD 20 False) :
    Extended r v ↔ Realized r ∧ v = [False, False, False, False] := by
  have base (X : Type) [TopologicalSpace X] (hr : values X = r) :
      four X = [False, False, False, False] := by
    have : WSpace X := show (values X).getD 23 False from hr.symm ▸ hw
    have hn : ¬FirstCountableTopology X :=
      show ¬(values X).getD 20 False from hr.symm ▸ hf
    have hq : ¬QuasiMetrizableSpace X := fun h ↦ hn h.firstCountable
    have hc : ¬CompletelyQuasiMetrizableSpace X := fun ⟨q, _⟩ ↦ hq ⟨q⟩
    have hp : ¬QuasiPolishSpace X := fun h ↦ hc h.2
    have hg : ¬ConvergentlyStronglyChoquetSpace X := fun h ↦ hn h.first_of_wSpace
    simp only [four, hq, hc, hp, hg]
  constructor
  · rintro ⟨X, t, h, hx, rfl⟩
    exact ⟨⟨X, t, h, hx⟩, base X hx⟩
  rintro ⟨⟨X, t, h, hx⟩, rfl⟩
  exact ⟨X, t, h, hx, base X hx⟩

theorem transfer_all (hw : r.getD 23 False) (hf : ¬r.getD 20 False) :
    Extended r [False, False, False, False] ↔ Realized r := by
  rw [four_of_win hw hf, and_iff_left rfl]

theorem game_exclusion (hw : r.getD 23 False) (hf : ¬r.getD 20 False)
    (hg : v.getD 2 False) : ¬Extended r v := by
  intro h
  have hv := ((four_of_win hw hf).mp h).2
  rw [hv] at hg
  exact hg

theorem compact_exclusion (hs : r.getD 8 False) (hp : r.getD 14 False)
    (hw : r.getD 23 False) (hf : ¬r.getD 20 False) : ¬Extended r v :=
  fun h ↦ compact_open_exclusion hs hp hw hf ((four_of_win hw hf).mp h).1

theorem extended_nonsober_iff (k b : Prop) :
    Extended (nonsoberRow k b) [False, False, False, False] ↔ ¬Sobriety :=
  (transfer_all (r := nonsoberRow k b) trivial id).trans (nonsober_iff k b)

theorem extended_core_iff {d w s k l c b : Prop}
    (hr : Realized (scottRow d w s True k l c True b)) :
    Extended (scottRow d w s True k l c False b)
      [False, False, False, False] ↔ ¬Sobriety :=
  (transfer_all (r := scottRow d w s True k l c False b) trivial id).trans (core_iff hr)

/-- A failure of the first-countable assertion in PR 3112 forces
the other 28 conditional profiles, including the four nonsober ones. -/
theorem all_of_choquet_failure (h : ¬Choquet) (k b : Prop) :
    Extended (nonsoberRow k b) [False, False, False, False] ∧
    ∀ d w s k' l c b' : Prop, Realized (scottRow d w s True k' l c True b') →
      Extended (scottRow d w s True k' l c False b') [False, False, False, False] := by
  have hs := mt choquet_of_sobriety h
  exact ⟨(extended_nonsober_iff k b).mpr hs,
    fun _ _ _ _ _ _ _ hr ↦ (extended_core_iff hr).mpr hs⟩

end TopologyByExample.ScottGame.Study

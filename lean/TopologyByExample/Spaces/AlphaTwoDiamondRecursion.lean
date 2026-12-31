/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondHistory

/-!
# The diamond recursion

At countable limits take the directed union of the earlier states.
A final directed union gives the full chart and the recorded witnesses
for every correctly anticipated table.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

/-- Completion of every stage, with all row and column tags present. -/
structure Complete (G : Agenda) (s : State) : Prop where
  good : Good s
  rows : s.rows = univ
  cols : s.cols = univ
  step : ∀ a, ∃ t u, Before a t ∧ After G a t u ∧ Ext u s

variable (G : Agenda)

private theorem next_state (a : I) (s : State) :
    ∃ t, Before a s → After G a s t := by
  by_cases h : Before a s
  · obtain ⟨t,ht⟩ := stage G h
    exact ⟨t,fun _ ↦ ht⟩
  · exact ⟨initial,fun hs ↦ (h hs).elim⟩

/-- The states immediately after the individual stages. -/
private def schedule : I → State :=
  wellFounded_lt.fix fun a f ↦
    (next_state G a (merged (insert initial (range fun i : Iio a ↦ f i i.property)))).choose

private theorem done (a : I) : Done G (schedule G) a := by
  induction a using (wellFounded_lt (α := I)).induction with
  | h a ih =>
    have hp := history_before (a := a) ih
    have he : schedule G a = (next_state G a (prior (schedule G) a)).choose := by
      rw [schedule, WellFounded.fix_eq]
      rfl
    have ha : After G a (prior (schedule G) a) (schedule G a) := by
      rw [he]
      exact (next_state G a _).choose_spec hp
    exact ⟨hp,ha,fun _ ht ↦
      (merged_ext (history_directed (D := Iio a) ih) ht).trans ha.ext⟩

theorem finish : ∃ s, Complete G s := by
  let z := schedule G
  let s := merged (history z univ)
  have h : ∀ a ∈ (univ : Set I), Done G z a := fun a _ ↦ done G a
  have hd := history_directed h
  have he (a : I) : Ext (z a) s := merged_ext hd (stage_history _ (mem_univ a))
  have hp (a : I) : Ext (prior z a) s := (done G a).after.ext.trans (he a)
  refine ⟨s,merged_good ⟨_,initial_history ..⟩ hd (history_good h),?_,?_,?_⟩
  · refine eq_univ_of_forall fun r ↦ ?_
    obtain ⟨a,ha⟩ := allR r
    apply (hp a).rows
    rw [(h a (mem_univ _)).before.rows]
    exact ha
  · refine eq_univ_of_forall fun j ↦ ?_
    obtain ⟨a,ha⟩ := allJ j
    apply (hp a).cols
    rw [(h a (mem_univ _)).before.cols]
    exact ha
  · exact fun a ↦ ⟨_,_,(done G a).before,(done G a).after,he a⟩

end TopologyByExample.Alpha.DiamondGroup

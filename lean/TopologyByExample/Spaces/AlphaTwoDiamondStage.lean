/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondObstruct
public import TopologyByExample.Spaces.AlphaTwoDiamondRegister
public import TopologyByExample.Spaces.AlphaTwoDiamondMeet
public import TopologyByExample.Spaces.AlphaTwoDiamondRow

/-!
# One countable successor step

First record a cover selection, then append the selected row of sums,
then test the guessed sequence for compact containment. A sequence
already captured by the new row does not need an obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

/-- Input to a stage of the recursion. -/
structure Before (a : I) (s : State) : Prop where
  good : Good s
  rows : s.rows = oldR a
  cols : s.cols = oldJ a
  req : s.req.Countable

/-- The state after all three operations, with the witnesses they provide. -/
structure After (G : Agenda) (a : I) (s t : State) : Prop where
  good : Good t
  ext : Ext s t
  rows : t.rows = throughR a
  cols : t.cols = throughJ a
  req : t.req.Countable
  cover : ValidCover s (G.cover a) → ∃ o ∈ t.req, FromTable s (G.cover a) o
  point : ValidPoint s (G.point a) → ∀ n, ∃ d : Finset J, ↑d ⊆ s.cols ∧
    val t.M (G.point a n d) = row t.M (.inr a) (unit n)
  generators : ∀ n, ∃ c, Lives c s.rows ∧ val t.M c = row t.M (.inr a) (unit n)
  test : Old s.rows (test (G.point a)) → Tested t a (test (G.point a))

variable {a : I} {s t u : State}

theorem Ext.trans (h : Ext s t) (k : Ext t u) : Ext s u :=
  le_trans (a := s) (b := t) (c := u) h k

theorem Ext.eq_row (h : Ext s t) {c : Code} (hc : Lives c s.rows)
    {r : R} (hr : r ∈ s.rows) {p : P} (he : val s.M c = row s.M r p) :
    val t.M c = row t.M r p := by
  simpa using h.rel c [(r,p)] hc (by simp [hr]) (by simpa using he)

theorem stage (G : Agenda) (h : Before a s) : ∃ t, After G a s t := by
  have sr : s.rows.Countable := h.rows.symm ▸ countable_oldR a
  have sc : s.cols.Countable := h.cols.symm ▸ countable_oldJ a
  obtain ⟨o,ho,hoc⟩ := choose_cover sr (G.cover a)
  obtain ⟨A,ha,hap⟩ := choose_sets h.good (G.point a)
  have gr := register_good h.good ho
  have sm : Small (register s o) := ⟨sr,sc,h.req.insert _⟩
  obtain ⟨q⟩ := select gr sm ha
  let u := appendRow q (.inr a)
  have hr : (.inr a : R) ∉ (register s o).rows := by
    change (.inr a : R) ∉ s.rows
    rw [h.rows]
    exact newR a
  have gu : Good u := appendRow_good q hr gr
  have eu : Ext (register s o) u := appendRow_ext q hr
  have hu : Ext s u := (register_ext ..).trans eu
  have hc : ∀ i, fresh a i ∉ u.cols := by
    change ∀ i, fresh a i ∉ s.cols
    rw [h.cols]
    exact newJ a
  obtain ⟨C,hC,hct⟩ := choose_columns (s := u) (sr.insert _) hc (test (G.point a))
  have e := appendCols_ext hc hC
  refine ⟨appendCols u a C,appendCols_good gu hc hC,hu.trans e,?_,?_,
    (sm.req.insert _),?_,?_,?_,?_⟩
  · change insert (.inr a) s.rows = _
    rw [h.rows]
    rfl
  · change s.cols ∪ range (fresh a) = _
    rw [h.cols]
    rfl
  · exact fun hv ↦ ⟨o,e.req (eu.req (mem_insert ..)),hoc hv⟩
  · intro hv n
    obtain ⟨d,hd,he⟩ := hap hv _ _ (q.mem n)
    have hl := (hv n d hd).1
    refine ⟨d,hd,e.eq_row (hl.mono hu.rows) (mem_insert ..) ?_⟩
    rw [appendRow_val q hr hl, appendRow_unit]
    exact he
  · intro n
    obtain ⟨c,hc,he⟩ := q.old n
    refine ⟨c,hc,e.eq_row (hc.mono eu.rows) (mem_insert ..) ?_⟩
    rw [appendRow_val q hr hc, appendRow_unit]
    exact he
  · exact fun hv ↦ hct fun i ↦ (hv i).mono hu.rows

end TopologyByExample.Alpha.DiamondGroup

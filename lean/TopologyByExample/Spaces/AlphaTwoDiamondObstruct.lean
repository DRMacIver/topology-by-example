/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondColumn

/-!
# Passing the compactness obstruction to all later stages

The negative step either captures the sequence in one finite block or
reserves a countable projection accumulating at an omitted point. Both
alternatives remain valid at every later stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

/-- All marked terms eventually take the value one in each new column,
while the zero cylinders of these columns belong to the covering list. -/
structure Obstructs (s : State) (a : I) (v : ℕ → Code) : Prop where
  listed : avoid a ∈ s.req
  cols : ∀ i, fresh a i ∈ s.cols
  marked : ∃ b : ℕ → ℕ, ∀ i j, j ≤ i → val s.M (v (b i)) (fresh a j) = 1

/-- A successful response to the compactness test. -/
def Tested (s : State) (a : I) (v : ℕ → Code) : Prop :=
  Bounded s v ∨ Obstructs s a v

variable {s t : State} {a : I} {v : ℕ → Code}

theorem Ext.bounded (h : Ext s t) (hv : Old s.rows v) (hb : Bounded s v) : Bounded t v := by
  obtain ⟨d,hd,hh⟩ := hb
  refine ⟨d,hd.trans h.rows,fun n ↦ ?_⟩
  obtain ⟨c,hc,he⟩ := hh n
  exact ⟨c,hc,h.rel _ _ (hc.mono hd) (hv n) he⟩

theorem Ext.tested (h : Ext s t) (hv : Old s.rows v) (ht : Tested s a v) : Tested t a v := by
  rcases ht with hb | ho
  · exact .inl (h.bounded hv hb)
  obtain ⟨b,hb⟩ := ho.marked
  exact .inr ⟨h.req ho.listed,fun i ↦ h.cols (ho.cols i), b,fun i j hj ↦
    ((h.eqOn (hv _)) (ho.cols j)).symm.trans (hb i j hj)⟩

theorem choose_columns (hs : s.rows.Countable) (ha : ∀ i, fresh a i ∉ s.cols)
    (v : ℕ → Code) :
    ∃ C, Legal s C ∧ (Old s.rows v → Tested (appendCols s a C) a v) := by
  by_cases h : Old s.rows v ∧ ¬ Bounded s v
  · obtain ⟨u⟩ := escape hs h.1 h.2
    refine ⟨u.cell,u.legal,fun _ ↦ .inr ⟨mem_insert ..,fresh_mem _ _ _,u.b,?_⟩⟩
    intro i j hj
    rw [appendCols_read]
    exact u.marks h.1 i j hj
  · refine ⟨0,legal_zero s,fun hv ↦ .inl ?_⟩
    exact (appendCols_ext ha (legal_zero s)).bounded hv
      (not_not.mp fun hn ↦ h ⟨hv,hn⟩)

end TopologyByExample.Alpha.DiamondGroup

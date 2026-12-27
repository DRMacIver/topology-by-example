/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SnakeDg.Profile
import Mathlib.Tactic.Linarith

/-!
# Simultaneous completed graphs

Over a fixed code and height each coordinate has a connected set
of values. Only one coordinate at most can have more than one value.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.SnakeDg

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval

/-- The additional coordinates, one for each candidate transversal. -/
abbrev Cube := Transversal → I

/-- Admissible values at a fixed code and height. -/
def allowed (c : Codes) (t : I) : Set Cube :=
  univ.pi fun j ↦ {r | Ramp ((profile j).start c) ((profile j).width c) t r}

theorem connected_allowed (c : Codes) (t : I) : IsConnected (allowed c t) :=
  isConnected_univ_pi.mpr fun j ↦ Ramp.connected ((profile j).range_width c).1 _ _

/-- The compact graph before identification at the endpoints. -/
def graph : Set (Codes × I × Cube) := {z | z.2.2 ∈ allowed z.1 z.2.1}

theorem closed_graph : IsClosed graph := by
  change IsClosed {z : Codes × I × Cube | ∀ j ∈ (univ : Set Transversal),
    Ramp ((profile j).start z.1) ((profile j).width z.1) z.2.1 (z.2.2 j)}
  simp only [mem_univ, forall_const, ofPred_forall]
  exact isClosed_iInter fun j ↦
    Ramp.closed ((profile j).start.continuous.comp continuous_fst)
      ((profile j).width.continuous.comp continuous_fst) (continuous_fst.comp continuous_snd)
      ((continuous_apply j).comp (continuous_snd.comp continuous_snd))

/-- Points of the simultaneous graph. -/
abbrev Graph := ↥graph

instance : CompactSpace Graph := isCompact_iff_compactSpace.mp closed_graph.isCompact

namespace Graph

/-- Branch of a graph point. -/
def code : C(Graph, Codes) := ⟨fun z ↦ z.val.1, by fun_prop⟩

/-- Original height. -/
def height : C(Graph, I) := ⟨fun z ↦ z.val.2.1, by fun_prop⟩

/-- Values of the additional coordinates. -/
def values : C(Graph, Cube) := ⟨fun z ↦ z.val.2.2, by fun_prop⟩

theorem exists_above (c : Codes) (t : I) : ∃ z : Graph, code z = c ∧ height z = t := by
  obtain ⟨r, hr⟩ := (connected_allowed c t).nonempty
  exact ⟨⟨(c, t, r), hr⟩, rfl, rfl⟩

theorem ramp (z : Graph) (j : Transversal) :
    Ramp ((profile j).start (code z)) ((profile j).width (code z))
      (height z) (values z j) :=
  z.property j trivial

variable {z w : Graph}

theorem endpoint_zero (h : height z = 0) (j : Transversal) : values z j = 0 := by
  have hz := z.ramp j
  rw [h] at hz
  exact Ramp.at_zero (lt_of_lt_of_le (by norm_num) ((profile j).range_start _).1)
    ((profile j).range_width _).1 hz

theorem endpoint_one (h : height z = 1) (j : Transversal) : values z j = 1 := by
  have hz := z.ramp j
  rw [h] at hz
  exact Ramp.at_one (by
    linarith [((profile j).range_start (code z)).2, ((profile j).range_width (code z)).2])
    ((profile j).range_width _).1 hz

theorem increasing (hc : code z = code w) (ht : height z < height w)
    (j : Transversal) : values z j ≤ values w j := by
  have hz := z.ramp j
  rw [hc] at hz
  exact Ramp.mono ((profile j).range_width _).1 hz (w.ramp j) ht

theorem agree (hc : code z = code w) (ht : height z = height w) (j : Transversal)
    (hn : code w ≠ label j) : values z j = values w j := by
  have hz := z.ramp j
  rw [hc, ht] at hz
  exact Ramp.uniq ((profile j).positive _ hn) hz (w.ramp j)

end Graph

end TopologyByExample.SnakeDg

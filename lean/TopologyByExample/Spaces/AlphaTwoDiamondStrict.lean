/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondRecursion
public import TopologyByExample.Spaces.AlphaTwoDiamondPoints
public import TopologyByExample.Theorems.CpDevelopable

/-!
# Strict Fréchet selection in the final group

At a correct guess the finite tests for a closure point restrict to
old points. The selected terms converge in the final group because
they are still the images of the standard unit vectors in one row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

variable {G : Agenda} {s : State}

theorem Complete.select_codes (h : Complete G s) (T : PointTable)
    (ht : ∀ n d, EqOn (val s.M (T n d)) 0 ↑d) :
    ∃ r : R, ∀ n, ∃ d, val s.M (T n d) = row s.M r (unit n) := by
  obtain ⟨a,ha⟩ := G.points T
  obtain ⟨t,u,hb,hu,he⟩ := h.step a
  have e := hu.ext.trans he
  have hv : ValidPoint t (G.point a) := by
    intro n d hd
    obtain ⟨hT,hl⟩ := ha n d (hb.cols ▸ hd)
    rw [hT]
    have hl' : Lives (T n d) t.rows := by rw [hb.rows]; exact hl
    exact ⟨hl',((e.eqOn hl').mono hd).trans (ht n d)⟩
  refine ⟨.inr a,fun n ↦ ?_⟩
  obtain ⟨d,hd,hx⟩ := hu.point hv n
  have hr : (.inr a : R) ∈ u.rows := by rw [hu.rows]; exact mem_insert ..
  have he' := he.eq_row ((hv n d hd).1.mono hu.ext.rows) hr hx
  rw [(ha n d (hb.cols ▸ hd)).1] at he'
  exact ⟨d,he'⟩

theorem Complete.strict (h : Complete G s) : StrictlyFrechetUrysohn (Points s) := by
  intro A x hx
  choose y hy hz using fun n d ↦ points_test (hx n) d
  choose T _ he using fun n d ↦ mem_block.mp (y n d - x).property
  have ht (n d) : EqOn (val s.M (T n d)) 0 ↑d := by
    rw [he]
    exact hz n d
  obtain ⟨r,hr⟩ := h.select_codes T ht
  refine ⟨fun n ↦ gen s r (unit n) + x, ?_, ?_⟩
  · intro n
    obtain ⟨d,hd⟩ := hr n
    have he' : gen s r (unit n) = y n d - x := Subtype.ext (hd.symm.trans (he n d))
    dsimp only
    rw [he', sub_add_cancel]
    exact hy n d
  · simpa using (gen_tendsto s r).add (tendsto_const_nhds (x := x))

end TopologyByExample.Alpha.DiamondGroup

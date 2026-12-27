/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceFinite
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Analytic copies of the encoded Cantor set

Two different analytic diffeomorphisms give Cantor copies
with only finitely many common points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

/-- A homeomorphism of the line analytic in both directions. -/
abbrev Motion := {g : ℝ ≃ₜ ℝ // BiAnalytic g}

namespace Motion

/-- The identity motion. -/
def unit : Motion := ⟨.refl _, analyticOnNhd_id, analyticOnNhd_id⟩

/-- Follow one motion by a second one. -/
def thenMove (g h : Motion) : Motion :=
  ⟨g.val.trans h.val, h.property.1.comp g.property.1 (mapsTo_univ _ _),
    g.property.2.comp h.property.2 (mapsTo_univ _ _)⟩

/-- Reverse a motion. -/
def reverse (g : Motion) : Motion := ⟨g.val.symm, g.property.2, g.property.1⟩

/-- The Cantor set moved by this analytic homeomorphism. -/
noncomputable def copy (g : Motion) : Set ℝ := range (g.val ∘ code)

theorem compact (g : Motion) : IsCompact g.copy :=
  isCompact_range (g.val.continuous.comp code_continuous)

theorem intersection {g h : Motion} (hne : g ≠ h) : (g.copy ∩ h.copy).Finite := by
  let f := g.thenMove h.reverse
  have hn : (f.val : ℝ → ℝ) ≠ id := by
    intro he
    apply hne
    refine Subtype.ext (Homeomorph.ext fun x ↦ ?_)
    exact h.val.symm_apply_eq.mp (congrFun he x)
  refine ((finite_graph f.property hn).image (fun p ↦ g.val (code p.1))).subset ?_
  rintro _ ⟨⟨a, rfl⟩, b, hb⟩
  exact ⟨(a, b), h.val.symm_apply_eq.mpr hb.symm, rfl⟩

end Motion

theorem finite_trace (g : ℝ ≃ₜ ℝ) (hg : BiAnalytic g) (hne : (g : ℝ → ℝ) ≠ id) :
    (range code ∩ g '' range code).Finite := by
  rw [← range_comp]
  exact Motion.intersection (g := Motion.unit) (h := ⟨g, hg⟩)
    fun he ↦ hne (congrArg (fun p : Motion ↦ (p.val : ℝ → ℝ)) he.symm)

end TopologyByExample.RankedTrace

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveRecursion
public import TopologyByExample.Spaces.JonesGraphPieces
import Mathlib.Algebra.Module.Rat

/-!
# A countable dense homogeneous additive Jones graph

A solution at the last stage is additive and its graph meets all
the closed tests. Restriction of ambient matches supplies the
countable dense homogeneity of the subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open JonesGraph Cardinal

theorem graph_linear {f : ℝ → ℝ} (h : ∀ x y, f (x + y) = f x + f y) :
    Linear (System.graph f) := by
  have hz : f 0 = 0 := by
    have he := h 0 0
    simpa using he.symm
  let g : ℝ →+ ℝ := ⟨⟨f, hz⟩, h⟩
  intro x hx y hy r
  change f x.1 = x.2 at hx
  change f y.1 = y.2 at hy
  change f (x.1 + r • y.1) = x.2 + r • y.2
  rw [h, hx, ← hy]
  exact congrArg (x.2 + ·) (map_rat_smul g r y.1)

theorem exists_cdh (ch : continuum.{0} = ℵ₁) :
    ∃ A : Example, Linear A.graph ∧ CountableDenseHomogeneousSpace A.graph := by
  obtain ⟨f, h, hh, hm⟩ := System.construct ch
  have hs : Single (System.graph f) := by
    intro x hx y hy he
    exact Prod.ext he ((show f x.1 = x.2 from hx).symm.trans ((congrArg f he).trans hy))
  have ht (x : ℝ) : ∃ p ∈ System.graph f, p.1 = x := ⟨(x, f x), rfl, rfl⟩
  exact ⟨⟨_, hs, ht, hh⟩, graph_linear h, hm.cdh hh.dense⟩

/-- An additive Jones graph whose countable dense sets all lie in one orbit. -/
noncomputable def witness (ch : continuum.{0} = ℵ₁) : Example := (exists_cdh ch).choose

theorem linear (ch : continuum.{0} = ℵ₁) : Linear (witness ch).graph :=
  (exists_cdh ch).choose_spec.1

theorem cdh (ch : continuum.{0} = ℵ₁) : CountableDenseHomogeneousSpace (witness ch).graph :=
  (exists_cdh ch).choose_spec.2

end TopologyByExample.JonesAdditive

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Order

/-!
# Countable coordinate tests for powers of the natural numbers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.WideDiscrete

variable {X D : Type} [TopologicalSpace X] (f : X → D → ℕ)

/-- A countable prescription of values with no solution in the range of f. -/
abbrev Test := {t : ℕ → D × ℕ // ∀ x, ∃ n, f x (t n).1 ≠ (t n).2}

/-- Read the old coordinates and add one position per inconsistent
countable prescription. -/
abbrev Positions := D ⊕ Test f

/-- The first position at which agreement fails. -/
def first (t : Test f) (x : X) : ℕ := Nat.find (t.property x)

omit [TopologicalSpace X] in
theorem differs (t : Test f) (x : X) :
    f x (t.val (first f t x)).1 ≠ (t.val (first f t x)).2 :=
  Nat.find_spec (t.property x)

theorem continuous_first (h : Continuous f) (t : Test f) : Continuous (first f t) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  have hc (n : ℕ) : ∀ᶠ y in 𝓝 x, f y (t.val n).1 = f x (t.val n).1 :=
    ((continuous_apply _).comp h).continuousAt
      ((isOpen_discrete _).mem_nhds (mem_singleton (f x (t.val n).1)))
  have he : ∀ᶠ y in 𝓝 x, first f t y = first f t x := by
    filter_upwards [(eventually_all_finite (finite_Iic (first f t x))).mpr
      fun n _ ↦ hc n] with y hy
    have hu : first f t y ≤ first f t x :=
      Nat.find_min' (t.property y) (by
        rw [hy _ (mem_Iic.mpr le_rfl)]
        exact differs f t x)
    exact le_antisymm hu (Nat.find_min' (t.property x) (by
      rw [← hy _ (mem_Iic.mpr hu)]
      exact differs f t y))
  exact tendsto_const_nhds.congr' (he.mono fun _ h ↦ h.symm)

/-- The map into the enlarged product. -/
def expand (x : X) : Positions f → ℕ := Sum.elim (f x) (fun t ↦ first f t x)

theorem continuous_expand (h : Continuous f) : Continuous (expand f) := by
  apply continuous_pi
  rintro (d | t)
  · exact (continuous_apply d).comp h
  exact continuous_first f h t

/-- Read only the old coordinates. -/
def old (y : Positions f → ℕ) (d : D) := y (.inl d)

omit [TopologicalSpace X] in
theorem continuous_old : Continuous (old f) :=
  continuous_pi fun _ ↦ continuous_apply _

theorem embedding (hf : IsEmbedding f) : IsEmbedding (expand f) :=
  IsEmbedding.of_comp (continuous_expand f hf.continuous) (continuous_old f) hf

end TopologyByExample.WideDiscrete

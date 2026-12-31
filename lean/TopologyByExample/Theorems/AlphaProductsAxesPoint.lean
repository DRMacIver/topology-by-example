/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsAxesSides
public import TopologyByExample.Theorems.SmallClasses
import all TopologyByExample.Spaces.LeafBundle013

/-!
# The union of the coordinate axes in a countable product of matrices

We use the subspace topology. All points off the origin are isolated,
and the space is countable. In any one sequence at most one coordinate
can be eventually nonzero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Axes

open TopologyByExample.Alpha.Matrix

variable {I : Type} (P : Supports I)

/-- In a vector on an axis, any two nonzero coordinates have the same index. -/
def OnAxis (u : ∀ b, Side P b) : Prop :=
  ∀ b c, u b ≠ origin → u c ≠ origin → b = c

/-- The union of the axes as a subspace of the countable product. -/
abbrev Point := {u : ∀ b, Side P b // OnAxis P u}

/-- The all-zero vector. -/
def root : Point P := ⟨fun _ ↦ origin, fun _ _ h ↦ (h rfl).elim⟩

/-- The all-zero vector is a point of the space. -/
instance : Nonempty (Point P) := ⟨root P⟩

/-- Insert a matrix cell on a given axis. -/
def axis (b : ℕ) (d : Side P b) : Point P := by
  refine ⟨fun i ↦ if i = b then d else origin, fun i j hi hj ↦ ?_⟩
  have h (k : ℕ) : (if k = b then d else origin) ≠ origin → k = b :=
    fun h ↦ by_contra fun hn ↦ h (ite_eq_right hn)
  exact (h _ hi).trans (h _ hj).symm

/-- An inserted point has the specified cell as its coordinate. -/
theorem axis_self (b : ℕ) (d : Side P b) : (axis P b d).val b = d := by
  simp [axis]

private theorem axis_other {i b : ℕ} (h : i ≠ b) (d : Side P b) :
    (axis P b d).val i = origin := by
  change (if i = b then (d : D) else origin) = origin
  exact ite_eq_right h

/-- All the axes meet at the common origin. -/
theorem axis_zero (b : ℕ) : axis P b origin = root P := by
  refine Subtype.ext (funext fun i ↦ ?_)
  by_cases h : i = b
  · subst i
    exact axis_self P b origin
  exact axis_other P h origin

/-- Each coordinate projection on the axes is continuous. -/
theorem continuous_cell (b : ℕ) : Continuous fun x : Point P ↦ x.val b :=
  (continuous_apply b).comp continuous_subtypeVal

/-- The map from one side onto its axis is continuous. -/
theorem continuous_axis (b : ℕ) : Continuous (axis P b) := by
  refine continuous_induced_rng.mpr (continuous_pi fun i ↦ ?_)
  change Continuous fun d : Side P b ↦ (axis P b d).val i
  by_cases h : i = b
  · subst i
    rw [show (fun d : Side P b ↦ (axis P b d).val b) = id from funext (axis_self P b)]
    exact continuous_id
  rw [show (fun d : Side P b ↦ (axis P b d).val i) = fun _ ↦ origin from
    funext (axis_other P h)]
  exact continuous_const

/-- A point with a nonzero coordinate is determined by that coordinate. -/
theorem axis_of_ne {x : Point P} {b : ℕ} (h : x.val b ≠ origin) :
    axis P b (x.val b) = x := by
  refine Subtype.ext (funext fun i ↦ ?_)
  by_cases hi : i = b
  · subst i
    exact axis_self P _ _
  have he : x.val i = origin := by_contra fun hn ↦ hi (x.property i b hn h)
  exact (axis_other P hi (x.val b)).trans he.symm

/-- The all-zero vector is the only point with no nonzero coordinate. -/
theorem exists_cell {x : Point P} (h : x ≠ root P) : ∃ b, x.val b ≠ origin := by
  by_contra! hn
  exact h (Subtype.ext (funext hn))

/-- Countably many countable axes cover the space. -/
instance : Countable (Point P) := by
  let f (a : ℕ × D) := axis P a.1 a.2
  rw [← countable_univ_iff]
  refine (countable_range f).mono fun x _ ↦ ?_
  by_cases h : x = root P
  · exact ⟨(0, origin), (axis_zero P 0).trans h.symm⟩
  obtain ⟨b, hb⟩ := exists_cell P h
  exact ⟨(b, x.val b), axis_of_ne P hb⟩

/-- Every point off the origin is isolated in the union of the axes. -/
theorem isolated_point {x : Point P} (h : x ≠ root P) : IsOpen {x} := by
  obtain ⟨b, hb⟩ := exists_cell P h
  have he : (fun y : Point P ↦ y.val b) ⁻¹' {x.val b} = {x} := by
    ext y
    constructor
    · intro hy
      have h' : y.val b = x.val b := hy
      have hy' : y.val b ≠ origin := h'.symm ▸ hb
      exact (axis_of_ne P hy').symm.trans ((congrArg (axis P b) h').trans (axis_of_ne P hb))
    rintro (rfl : y = x)
    exact rfl
  rw [← he]
  exact (isolated P hb).preimage (continuous_cell P b)

/-- The origin is the unique nonisolated point. -/
theorem almostDiscrete : AlmostDiscreteSpace (Point P) := by
  refine ⟨root P, fun ho ↦ ?_, fun _ h ↦ isolated_point P h⟩
  have h := ho.preimage (continuous_axis P 0)
  have hf := h (axis_zero P 0) _ (rows_pass P 0 1)
  apply row_infinite 1
  apply hf.subset
  intro d hd
  refine ⟨hd, fun he ↦ Nat.one_ne_zero ?_⟩
  have he' : axis P 0 d = root P := he
  have hz : d = origin := (axis_self P 0 d).symm.trans (congrArg
    (fun y : Point P ↦ y.val 0) he')
  exact (show d.1 = 1 from hd).symm.trans (congrArg Prod.fst hz)

end TopologyByExample.Alpha.Axes

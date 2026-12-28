/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapSpace
public import Mathlib.Order.Filter.SmallSets
import Mathlib.Tactic

/-!
# The mixed-difference cocycle near the diagonal

At a point of the compactum all nearby maximal labels come from its support.
All sheets meeting a sufficiently small neighborhood contain the point, where
their mixed differences on that support coincide.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

open Set Topology Filter

/-- An arbitrary sheet representing a point. -/
def chart (x : Z) : Index := (exists_cell x).choose

/-- The chosen cell contains the point. -/
theorem mem_chart (x : Z) : x ∈ range (cell (chart x)) := (exists_cell x).choose_spec

/-- A label belongs to the support when both its weights are positive. -/
def Carried (x : Z) (l : Vertex) : Prop := 0 < row x l.1 ∧ 0 < col x l.2

/-- Mixed differences on the support are independent of the chart. -/
theorem box_eq {x : Z} {a b : Index} (ha : x ∈ range (cell a)) (hb : x ∈ range (cell b))
    {i j k l : Fin 3} (hi : 0 < row x i) (hj : 0 < row x j)
    (hk : 0 < col x k) (hl : 0 < col x l) :
    box a.1 i j k l = box b.1 i j k l := by
  have h : ∀ c : Index, x ∈ range (cell c) →
      x.val.2.2 i j k l = row x i * row x j * col x k * col x l *
        ((box c.1 i j k l).val : ℝ) := by
    rintro c ⟨t, rfl⟩
    rfl
  have e := mul_left_cancel₀ (show row x i * row x j * col x k * col x l ≠ 0 by positivity)
    ((h a ha).symm.trans (h b hb))
  exact ZMod.val_injective 2 (Nat.cast_injective (R := ℝ) e)

/-- The relevant data about a point near x. -/
def Fits (x y : Z) : Prop :=
  Carried x (label y) ∧ ∀ a, y ∈ range (cell a) → x ∈ range (cell a)

private theorem near_max (p : Z → Vec) (hp : Continuous p) (i : Z → Fin 3)
    (hi : ∀ x, 0 < p x (i x) ∧ ∀ j, p x j ≤ p x (i x)) (x : Z) :
    ∀ᶠ y in 𝓝 x, 0 < p x (i y) := by
  have h : ∀ᶠ y in 𝓝 x, ∀ j, p x j ≤ 0 → p y j < p y (i x) := by
    refine eventually_all.mpr fun j ↦ ?_
    by_cases he : p x j ≤ 0
    · have ht : ∀ᶠ y in 𝓝 x, p y j < p y (i x) :=
        (isOpen_lt ((continuous_apply j).comp hp)
          ((continuous_apply (i x)).comp hp)).mem_nhds (x := x)
          (show p x j < p x (i x) from he.trans_lt (hi x).1)
      exact Eventually.mono ht fun _ hy _ ↦ hy
    · exact Eventually.of_forall fun _ h' ↦ (he h').elim
  exact h.mono fun y hy ↦ lt_of_not_ge fun e ↦ (hy (i y) e).not_ge ((hi y).2 (i x))

/-- Both support and chart control hold on some neighborhood of x. -/
theorem near_fits (x : Z) : ∀ᶠ y in 𝓝 x, Fits x y := by
  have hm : ∀ᶠ y in 𝓝 x, ∀ a, y ∈ range (cell a) → x ∈ range (cell a) := by
    refine eventually_all.mpr fun a ↦ ?_
    by_cases h : x ∈ range (cell a)
    · exact Eventually.of_forall fun _ _ ↦ h
    · have hu := (isCompact_range (continuous_cell a)).isClosed.isOpen_compl.mem_nhds h
      exact Eventually.mono hu fun _ hy h' ↦ (hy h').elim
  exact ((near_max row continuous_row (fun y ↦ (label y).1) (fun y ↦ (label_spec y).1) x).and
    (near_max col continuous_col (fun y ↦ (label y).2) (fun y ↦ (label_spec y).2) x)).and hm

/-- A two-cochain on tuples of points. -/
abbrev Two (X : Type) := X → X → X → Bit

/-- The mixed-difference two-cochain. -/
def obstruction (x y z : Z) : Bit :=
  value (chart x).1 (label x) (label y) (label z)

/-- Evaluate using any cell carrying the central point of a small patch. -/
theorem obstruction_eq {p x y z : Z} (hx : Fits p x) (hy : Fits p y) (hz : Fits p z)
    {a : Index} (ha : p ∈ range (cell a)) :
    obstruction x y z = value a.1 (label x) (label y) (label z) :=
  box_eq (hx.2 _ (mem_chart x)) ha hx.1.1 hy.1.1 hy.1.2 hz.1.2

/-- Mixed differences satisfy the two-cocycle identity. -/
theorem value_closed (s : Fin 6) (x y z t : Vertex) :
    value s y z t + value s x z t + value s x y t + value s x y z = 0 := by
  unfold value box
  grind only

/-- Closure on a patch. -/
def ClosedOn {X : Type} (h : Two X) (U : Set X) : Prop :=
  ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, ∀ t ∈ U, h y z t + h x z t + h x y t + h x y z = 0

/-- Alexander–Spanier cocycle condition. -/
def Closed {X : Type} [TopologicalSpace X] (h : Two X) : Prop :=
  ∀ p : X, ∀ᶠ U in (𝓝 p).smallSets, ClosedOn h U

/-- The obstruction is closed on all sufficiently small tuples. -/
theorem obstruction_closed : Closed obstruction := by
  intro p
  filter_upwards [(near_fits p).smallSets] with U hu
  intro x hx y hy z hz t ht
  rw [obstruction_eq (hu _ hy) (hu _ hz) (hu _ ht) (mem_chart p),
    obstruction_eq (hu _ hx) (hu _ hz) (hu _ ht) (mem_chart p),
    obstruction_eq (hu _ hx) (hu _ hy) (hu _ ht) (mem_chart p),
    obstruction_eq (hu _ hx) (hu _ hy) (hu _ hz) (mem_chart p)]
  exact value_closed _ _ _ _ _

end TopologyByExample.OpenProblems.Resolved.Gap

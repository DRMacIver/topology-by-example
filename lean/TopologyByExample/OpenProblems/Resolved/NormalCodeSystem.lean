/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalCodeBoxes

/-!
# Recursive coordinate systems

At each stage we inspect only the topology of earlier coordinates. A partial labelling
may be extended if every point has a neighbourhood meeting only its own label, if any.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CodedSpaces

/-- The initial restrictions and the two optional separation operations. -/
structure Config where
  /-- Prescribed real values at the base coordinates. -/
  preset : Pt → Pt → Option ℝ
  /-- Which partial labellings to separate. -/
  permit : (Pt → Option Pt) → Prop
  /-- Whether to open closures of open sets. -/
  cuts : Prop

/-- Compatibility with the label of the centre. -/
def agrees (f : Pt → Option Pt) (x y : Pt) : Prop := ∀ j, f y = some j → f x = some j

/-- Discreteness and closedness of the fibres of a partial labelling. -/
def guarded (τ : TopologicalSpace Pt) (f : Pt → Option Pt) : Prop :=
  ∀ x, ∃ W, IsOpen[τ] W ∧ x ∈ W ∧ W ⊆ {y | agrees f x y}

/-- The instruction actually used. Failed requests become zero functions. -/
inductive Rule
  /-- The original coordinate at x. -/
  | base (x : Pt)
  /-- A function positive precisely on U. -/
  | pos (U : Set Pt)
  /-- A discrete extension of f. -/
  | sep (f : Pt → Option Pt)
  /-- An indicator vanishing on the stage closure W of U. -/
  | cut (U W : Set Pt)

/-- Normalize to a positive real, preserving each positive input. -/
def positive (r : ℝ) : ℝ := if 0 < r then r else 1

/-- Normalized inputs are strictly positive. -/
theorem positive_pos (r : ℝ) : 0 < positive r := by
  unfold positive
  split
  · assumption
  · exact zero_lt_one

open Classical in
/-- Evaluation at a point with the indicated free value. -/
def evaluate (c : Config) (a : Rule) (x : Pt) (v : Value) : Value :=
  match a with
  | .base y => ((c.preset y x).getD v.1, none)
  | .pos U => (if x ∈ U then positive v.1 else 0, none)
  | .sep f => (0, (f x).or v.2)
  | .cut _ W => (if x ∈ W then 0 else 1, none)

open Classical in
/-- Process one request. -/
def process (c : Config) (i : Idx) (τ : TopologicalSpace Pt) : Rule :=
  match listing i with
  | .inl y => .base y
  | .inr (_, .inl U) => if IsOpen[τ] U then .pos U else .pos ∅
  | .inr (_, .inr (.inl f)) => if c.permit f ∧ guarded τ f then .sep f else .pos ∅
  | .inr (_, .inr (.inr U)) =>
      if c.cuts ∧ IsOpen[τ] U then .cut U (closure[τ] U) else .pos ∅

/-- A system satisfying the recursion equations. -/
structure System (c : Config) where
  /-- Coordinate maps. -/
  k : MatrixX
  /-- The value follows the instruction read at its stage. -/
  eqn : ∀ i x, k i x = evaluate c (process c i (top k (Iio i))) x (free i x)

/-- Well-founded recursion produces a system for every configuration. -/
theorem system_exists (c : Config) : Nonempty (System c) := by
  let prev (i : Idx) (g : ∀ j, j < i → Pt → Value) : MatrixX :=
    fun j => if h : j < i then g j h else fun _ => (0, none)
  let step (i : Idx) (g : ∀ j, j < i → Pt → Value) (x : Pt) :=
    evaluate c (process c i (top (prev i g) (Iio i))) x (free i x)
  let k : MatrixX := wellFounded_lt.fix (C := fun _ => Pt → Value) step
  refine ⟨k, fun i x => ?_⟩
  have he : k i = step i (fun j _ => k j) :=
    WellFounded.fix_eq wellFounded_lt (C := fun _ => Pt → Value) step i
  have ht : top (prev i fun j _ => k j) (Iio i) = top k (Iio i) :=
    top_eq fun j hj => dite_eq_left (show j < i from hj)
  rw [he]
  unfold step
  rw [ht]

namespace System

variable {c : Config} (s : System c)

/-- Topology at the end of the recursion. -/
@[instance_reducible] def space := top s.k univ

/-- Topology at the beginning of a stage. -/
@[instance_reducible] def before (i : Idx) := top s.k (Iio i)

/-- The active rule. -/
def rule (i : Idx) := process c i (s.before i)

/-- Evaluate a coordinate using the active rule. -/
theorem value (i : Idx) (x : Pt) : s.k i x = evaluate c (s.rule i) x (free i x) := s.eqn i x

/-- The base rule at a given name is unconditional. -/
theorem base (y : Pt) : s.rule (b y) = .base y := by simp [rule, process]

/-- A preset value takes precedence over the free input. -/
theorem base_val (x y : Pt) :
    s.k (b y) x = ((c.preset y x).getD (free (b y) x).1, none) := by
  rw [s.value, s.base]
  rfl

/-- Each active rule satisfies the side conditions at its stage. -/
theorem valid (i : Idx) :
    match s.rule i with
    | .base y => i = b y
    | .pos U => IsOpen[s.before i] U
    | .sep f => c.permit f ∧ guarded (s.before i) f
    | .cut U W => c.cuts ∧ IsOpen[s.before i] U ∧ W = closure[s.before i] U := by
  unfold rule process
  rcases e : listing i with y | ⟨_, U | f | U⟩
  · exact listing.injective (e.trans (listing_b y).symm)
  · dsimp only
    split_ifs with h
    · exact h
    · exact @isOpen_empty Pt (s.before i)
  · dsimp only
    split_ifs with h
    · exact h
    · exact @isOpen_empty Pt (s.before i)
  · dsimp only
    split_ifs with h
    · exact ⟨h.1, h.2, rfl⟩
    · exact @isOpen_empty Pt (s.before i)

/-- Every allowable guarded partial labelling occurs. -/
theorem separates (f : Pt → Option Pt) (hp : c.permit f) (hg : guarded s.space f) :
    ∃ i, s.rule i = .sep f := by
  choose W ho hm hw using hg
  obtain ⟨i, j, e, hi⟩ := capture s.k W ho hm (.inr (.inl f))
  have h : guarded (s.before i) f := by
    intro x
    obtain ⟨V, hv, hx, hh⟩ := hi x
    exact ⟨V, hv, hx, hh.trans (hw x)⟩
  exact ⟨i, by simp only [rule, process, e, ite_eq_left (And.intro hp h)]⟩

/-- Every open set is the positive locus of a coordinate. -/
theorem positives (U : Set Pt) (hu : IsOpen[s.space] U) : ∃ i, s.rule i = .pos U := by
  classical
  let W (x : Pt) := if x ∈ U then U else univ
  have ho (x : Pt) : IsOpen[s.space] (W x) := by
    unfold W
    split
    · exact hu
    · exact @isOpen_univ Pt s.space
  have hm (x : Pt) : x ∈ W x := by simp [W]
  obtain ⟨i, j, e, hi⟩ := capture s.k W ho hm (.inl U)
  have h : IsOpen[s.before i] U := by
    let := s.before i
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨V, hv, hvx, hh⟩ := hi x
    exact ⟨V, by simpa [W, hx] using hh, hv, hvx⟩
  exact ⟨i, by simp only [rule, process, e, ite_eq_left h]⟩

/-- Each closed set becomes a zero set. -/
theorem perfect : @PerfectlyNormalSpace Pt s.space := by
  let := s.space
  classical
  apply perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.mpr
  intro H hH
  obtain ⟨i, hi⟩ := s.positives Hᶜ hH.isOpen_compl
  have h (x : Pt) : (s.k i x).1 = if x ∈ Hᶜ then positive (free i x).1 else 0 := by
    rw [s.value, hi]
    simp [evaluate]
  refine ⟨⟨fun x => min (s.k i x).1 1, (coord_cont s.k i).min continuous_const⟩, ?_, ?_⟩
  · ext x
    change x ∈ H ↔ min (s.k i x).1 1 = 0
    rw [h]
    by_cases hx : x ∈ H
    · simp [hx]
    · simp [hx, (lt_min (positive_pos (free i x).1) zero_lt_one).ne']
  · intro x
    change min (s.k i x).1 1 ∈ Icc (0 : ℝ) 1
    rw [h]
    refine ⟨le_min ?_ zero_le_one, min_le_right _ _⟩
    split
    · exact (positive_pos _).le
    · exact le_rfl

end System

end TopologyByExample.OpenProblems.Resolved.CodedSpaces

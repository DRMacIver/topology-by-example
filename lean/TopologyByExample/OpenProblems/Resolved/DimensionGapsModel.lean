/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsCodes
public import TopologyByExample.OpenProblems.Resolved.ContinuaAndDimension
import Mathlib.Tactic

/-!
# Two sequences of labels on the interval

The ambient coordinates use the recording vectors of Lucas Wiman's labelled extension.
A frontier label now records all earlier labels and its contemporary of the other colour.
The later labels of its own colour are unrestricted at a frontier.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Tagged

open DimensionGap

/-- A sequence of supports with finite frontiers. -/
structure Row extends Supports unitInterval where
  /-- There are only finitely many boundary conditions at one stage. -/
  fin : ∀ n, (frontier (U n)).Finite

/-- The space of label sequences. -/
abbrev Seq := ℕ → C

/-- Coordinates for one colour. -/
abbrev Box := Supports.Ambient unitInterval C

/-- Extend a finite initial segment by a fixed default. -/
def take (n : ℕ) (a : Seq) : Seq := fun j ↦ if j < n then a j else default

/-- The tag at a frontier in one row. -/
def tag (n : ℕ) (t : unitInterval) (a b : Seq) : Tag := (t, take n a, take (n + 1) b)

/-- Fill in the current label and the tail. -/
def fill (a : Seq) (n : ℕ) (c : C) (k : Seq) : Seq :=
  fun j ↦ if j < n then a j else if j = n then c else k j

/-- The tag ignores the current label and its tail. -/
theorem tag_fill (n : ℕ) (t : unitInterval) (a b : Seq) (c : C) (k : Seq) :
    tag n t (fill a n c k) b = tag n t a b := by
  have e : take n (fill a n c k) = take n a := by
    funext j
    by_cases h : j < n <;> simp [take, fill, h]
  rw [tag, e, tag]

/-- Select successive labels subject to conditions on the previous labels. -/
theorem choose_seq {D : Type} [Nonempty D] (P : ℕ → (ℕ → D) → D → Prop)
    (h : ∀ n a, ∃ c, P n a c) :
    ∃ a : ℕ → D, ∀ n, ∃ u, (∀ j < n, u j = a j) ∧ P n u (a n) := by
  classical
  choose g hg using h
  let b : ℕ → ℕ → D := Nat.rec (fun _ ↦ Classical.arbitrary D) fun n u ↦
    Function.update u n (g n u)
  let a (i : ℕ) := g i (b i)
  refine ⟨a, fun n ↦ ⟨b n, ?_, hg n (b n)⟩⟩
  intro j hj
  induction n with
  | zero => omega
  | succ n ih =>
    change Function.update (b n) n (g n (b n)) j = _
    rcases (Nat.le_of_lt_succ hj).eq_or_lt with rfl | h'
    · exact Function.update_self ..
    rw [Function.update_of_ne h'.ne, ih h']

/-- Filling the current label and tail of the final sequence restores it. -/
theorem fill_eq {a u : Seq} {n : ℕ} (h : ∀ j < n, u j = a j) : fill u n (a n) a = a := by
  funext j
  unfold fill
  split_ifs with hj hj
  · exact h j hj
  · rw [hj]
  · rfl

namespace Row

variable (s : Row)

/-- Coordinates of a point in one row. -/
abbrev atHeight (t : unitInterval) (a : Seq) : Box := s.toSupports.point t a

/-- The labels of a point are ordinary on active supports and bear tags on frontiers. -/
def Legal (A : Alphabet) (t : unitInterval) (a b : Seq) : Prop :=
  ∀ n, (t ∈ s.U n → A.read (a n) = none) ∧
    (t ∈ frontier (s.U n) → A.read (a n) = some (tag n t a b))

/-- Away from all frontiers ordinary labels suffice. -/
theorem legal_of_off {A : Alphabet} {t : unitInterval} {a : Seq} (b : Seq)
    (ha : ∀ j, A.read (a j) = none) (ht : ∀ j, t ∉ frontier (s.U j)) :
    s.Legal A t a b := fun j ↦ ⟨fun _ ↦ ha j, fun h ↦ absurd h (ht j)⟩

/-- At a frontier it is enough to meet the single tag requirement there. -/
theorem legal_fill {A : Alphabet} {t : unitInterval} {a : Seq} (b k : Seq)
    {n : ℕ} {c : C} (ha : ∀ j, A.read (a j) = none) (ht : t ∈ frontier (s.U n))
    (hc : A.read c = some (tag n t a b)) : s.Legal A t (fill a n c k) b := by
  intro j
  rcases lt_trichotomy j n with h | rfl | h
  · exact ⟨fun _ ↦ by simpa [fill, h] using ha j,
      fun h' ↦ (disjoint_left.mp (s.sep j n h) h' (frontier_subset_closure ht)).elim⟩
  · rw [tag_fill]
    rw [(s.op _).frontier_eq] at ht
    exact ⟨fun hu ↦ (ht.2 hu).elim, fun _ ↦ by simpa [fill] using hc⟩
  · have hn := disjoint_left.mp (s.sep n j h) ht
    exact ⟨fun hu ↦ (hn (subset_closure hu)).elim, fun hf ↦ (hn (frontier_subset_closure hf)).elim⟩

/-- The label and passive tail vary continuously at a frontier. -/
theorem continuous_fill {t : unitInterval} {n : ℕ} (ht : t ∈ frontier (s.U n)) (a : Seq) :
    Continuous (fun p : C × Seq ↦ s.atHeight t (fill a n p.1 p.2)) := by
  classical
  refine continuous_const.prodMk ((continuous_pi fun j ↦ ?_).prodMk (continuous_pi fun j ↦ ?_))
  · unfold fill
    split_ifs
    · exact continuous_const
    · exact continuous_fst
    · exact (continuous_apply j).comp continuous_snd
  · by_cases hj : j < n
    · simp only [fill, ite_eq_left hj]
      exact continuous_const
    have hz : s.d j t = 0 := by
      by_contra hne
      have hmem := (s.nz _ _).mp hne
      rcases (le_of_not_gt hj).eq_or_lt with rfl | h
      · rw [(s.op _).frontier_eq] at ht
        exact ht.2 hmem
      exact disjoint_left.mp (s.sep n j h) ht (subset_closure hmem)
    simp only [hz, lp.single_zero]
    exact continuous_const

/-- Labels chosen from a discrete list can be varied continuously. -/
theorem continuous_list (t : unitInterval) (d : ℕ → C) :
    Continuous fun a : ℕ → ℕ ↦ s.atHeight t (d ∘ a) := by
  classical
  refine continuous_const.prodMk ((continuous_pi fun j ↦ ?_).prodMk (continuous_pi fun j ↦ ?_))
  · exact (continuous_of_discreteTopology (f := d)).comp (continuous_apply j)
  · exact (continuous_of_discreteTopology (f := fun i ↦
      (lp.single 1 (d i) (s.d j t) : Supports.Spine C))).comp
      (continuous_apply j)

end Row

/-- All pairs of compatible rows at a common height. -/
def model (s r : Row) (A B : Alphabet) : Set (Box × Box) :=
  {x | ∃ t a b, s.Legal A t a b ∧ r.Legal B t b a ∧ x = (s.atHeight t a, r.atHeight t b)}

end TopologyByExample.OpenProblems.Resolved.Tagged

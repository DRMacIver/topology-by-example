/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Reduction
import Mathlib.Tactic.DeriveCountable

/-!
# Alternating rows of contacts

A countable set of vertices carries countably many rows of contacts. Only
the positive even positions in each row are required to converge to its
target. Eventual agreement and respect for all but finitely many contacts
force constancy, yet some colour class of any two-colouring supports all
the changes of a nonconstant function with eventual agreement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

noncomputable section

open Filter
namespace AlternatingRows

/-- Two initial vertices. Each row with parameters x,y,r adds new vertices. -/
inductive Vertex where
  | root (b : Bool)
  | step (x y : Vertex) (r n : ℕ)
  deriving Countable

/-- The last coordinate allows fresh rows for any ordered pair. -/
abbrev Row := Vertex × Vertex × ℕ

/-- The n-th contact joins positions n and n+1 in a row. -/
abbrev Contact := Row × ℕ

open Vertex

open Classical in
/-- Membership bits of the groups. Odd positions acquire the row's own
bit, while positive even positions have the target's bits. -/
def bits : Vertex → Row → Bool
  | root _, _ => false
  | step x y r n, i =>
    if n % 2 = 0 ∧ (x, y, r) = i then true else bits y i

open Classical in
/-- Run from x to y only if they have the same bits. -/
def start (x y : Vertex) := if bits x = bits y then x else y

theorem bits_start (x y : Vertex) : bits (start x y) = bits y := by
  unfold start
  split <;> simp_all

/-- Position zero is old, all later positions are new. -/
def pos (i : Row) : ℕ → Vertex
  | 0 => start i.1 i.2.1
  | n + 1 => step i.1 i.2.1 i.2.2 n

theorem bits_even (i : Row) (k : ℕ) : bits (pos i (2 * k + 2)) = bits i.2.1 := by
  funext j
  rw [pos, bits, ite_eq_right]
  omega

theorem bits_odd (i : Row) (k : ℕ) : bits (pos i (2 * k + 1)) = bits (pos i 1) := by
  funext j
  rw [pos, pos, bits, bits, show 2 * k % 2 = 0 by omega]

/-- The sole limit requirement, one convergent sequence per row. -/
def Stable (f : Vertex → Bool) : Prop :=
  ∀ i : Row, ∀ᶠ k : ℕ in atTop, f (pos i (2 * k + 2)) = f i.2.1

/-- A contact is respected if both its incident vertices have the same value. -/
def Respects (f : Vertex → Bool) (e : Contact) : Prop :=
  f (pos e.1 e.2) = f (pos e.1 (e.2 + 1))

variable {f : Vertex → Bool}

private theorem same_bits (hs : Stable f) (hf : {e | ¬Respects f e}.Finite)
    {x y : Vertex} (he : bits x = bits y) : f x = f y := by
  obtain ⟨r, hr⟩ := (hf.image (fun e ↦ e.1.2.2)).exists_notMem
  let i : Row := (x, y, r)
  have h (n) : f (pos i n) = f (pos i (n + 1)) := by
    by_contra hn
    exact hr ⟨(i, n), hn, rfl⟩
  have h' (n) : f x = f (pos i n) := by
    induction n with
    | zero => simp [i, pos, start, he]
    | succ n ih => exact ih.trans (h n)
  obtain ⟨k, hk⟩ := (hs i).exists
  exact (h' (2 * k + 2)).trans hk

private theorem step_target (hs : Stable f) (hf : {e | ¬Respects f e}.Finite)
    (i : Row) (n : ℕ) : f (pos i (n + 1)) = f i.2.1 := by
  obtain ⟨N, hN⟩ := (hf.image Prod.snd).bddAbove
  have h : f (pos i (2 * N + 1)) = f (pos i (2 * N + 2)) := by
    by_contra hn
    have : 2 * N + 1 ≤ N := hN ⟨(i, 2 * N + 1), hn, rfl⟩
    omega
  rcases (show n = 2 * (n / 2) ∨ n = 2 * (n / 2) + 1 by omega) with he | he
  · rw [he]
    exact (same_bits hs hf ((bits_odd i _).trans (bits_odd i N).symm)).trans
      (h.trans (same_bits hs hf (bits_even i N)))
  · rw [he]
    exact same_bits hs hf (bits_even i _)

/-- Finitely many broken contacts do not suffice for a nonconstant colouring. -/
theorem constant (hs : Stable f) (hf : {e | ¬Respects f e}.Finite)
    (v : Vertex) : f v = f (root false) := by
  induction v with
  | root b => exact same_bits hs hf rfl
  | step x y r n _ ih => exact (step_target hs hf (x, y, r) n).trans ih

private theorem bits_off {i j : Row} (hne : j ≠ i) (n : ℕ) :
    bits (pos j n) i = bits j.2.1 i := by
  cases n with
  | zero => rw [pos, bits_start]
  | succ n => simp [pos, bits, hne]

open Classical in
/-- With a prescribed place to change in each row, interpolate recursively
between the start and target. -/
def interpolate (c : Row → ℕ) : Vertex → Bool
  | root b => b
  | step x y r n =>
    if n < c (x, y, r) ∧ bits x = bits y then interpolate c x else interpolate c y

private theorem interpolated (c : Row → ℕ) (i : Row) (n : ℕ) :
    interpolate c (pos i (n + 1)) =
      if n < c i then interpolate c (pos i 0) else interpolate c i.2.1 := by
  rcases i with ⟨x, y, r⟩
  by_cases h : bits x = bits y <;> simp [pos, interpolate, start, h]

theorem stable_interpolate (c : Row → ℕ) : Stable (interpolate c) := by
  intro i
  filter_upwards [eventually_ge_atTop (c i)] with k hk
  rw [interpolated, ite_eq_right]
  omega

theorem respects_interpolate (c : Row → ℕ) (i : Row) (n : ℕ) (hn : n ≠ c i) :
    Respects (interpolate c) (i, n) := by
  change interpolate c (pos i n) = interpolate c (pos i (n + 1))
  rw [interpolated]
  cases n with
  | zero => rw [ite_eq_left (by omega)]
  | succ n =>
    rw [interpolated]
    split <;> split <;> first | rfl | omega

/-- Either a whole row has the first colour, or every row contains a
contact of the other colour. In either case all changes can be confined
to one colour. -/
theorem monochrome (a : Contact → Bool) :
    ∃ (b : Bool) (g : Vertex → Bool), Stable g ∧ (∃ x y, g x ≠ g y) ∧
      ∀ e, a e ≠ b → Respects g e := by
  by_cases h : ∀ i : Row, ∃ n, a (i, n) = true
  · let c (i : Row) := (h i).choose
    refine ⟨true, interpolate c, stable_interpolate c,
      ⟨root false, root true, by simp [interpolate]⟩,
      fun e he ↦ respects_interpolate c e.1 e.2 ?_⟩
    exact fun h' ↦ he ((congrArg (fun n ↦ a (e.1, n)) h').trans (h e.1).choose_spec)
  push Not at h
  obtain ⟨i, hi⟩ := h
  refine ⟨false, fun v ↦ bits v i, fun j ↦ Eventually.of_forall fun k ↦ congrFun (bits_even j k) i,
    ⟨root false, pos i 1, by simp [pos, bits]⟩, ?_⟩
  rintro ⟨j, n⟩ hn
  have hne : j ≠ i := fun he ↦ hn (he ▸ Bool.eq_false_iff.mpr (hi n))
  exact (bits_off hne n).trans (bits_off hne (n + 1)).symm

end AlternatingRows
end
end TopologyByExample.LiphamComplexity

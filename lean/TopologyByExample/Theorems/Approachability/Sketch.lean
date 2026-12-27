/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.SearchRestriction
public import TopologyByExample.Theorems.Approachability.SearchQueries
public import Mathlib.Tactic.DeriveCountable

/-!
# Finite compositions of least-witness operations

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

/-- A finite list of outputs computed from independent inputs and a shared
parameter tuple. A search uses the output of its argument as the list of
parameters, and returns one chosen coordinate of the solution. -/
inductive Sketch where
  | nil
  | input
  | param (i : ℕ)
  | join (a b : Sketch)
  | step (j k n i : ℕ) (a : Sketch)
  deriving Countable

namespace Sketch

/-- Number of independent inputs. -/
def arity : Sketch → ℕ
  | nil | param _ => 0
  | input => 1
  | join a b => a.arity + b.arity
  | step _ _ _ _ a => a.arity

/-- Number of outputs. -/
def width : Sketch → ℕ
  | nil => 0
  | input | param _ | step .. => 1
  | join a b => a.width + b.width

variable {T : Type} [LinearOrder T] {D : ℕ → Query} {M : Frame T}
    {S : Set T} {p v w : List T} {a : Sketch}

/-- Select a single coordinate, requiring it to exist. -/
def single {Y : Type} (i : ℕ) (v w : List Y) : Prop :=
  w.length = 1 ∧ w = select [i] v

omit [LinearOrder T] in
theorem single_iff {i : ℕ} : single i v w ↔ ∃ x, v[i]? = some x ∧ w = [x] := by
  unfold single select
  cases h : v[i]? <;> simp [h] <;> grind

/-- Run with intermediate variables in S. The restriction applies to the
witness and its arguments, while minimality is always checked in M. -/
def Run (M : Frame T) (D : ℕ → Query) (S : Set T) (p : List T) :
    Sketch → List T → List T → Prop
  | nil, v, w => v = [] ∧ w = []
  | input, v, w => v.length = 1 ∧ w = v
  | param i, v, w => v = [] ∧ single i p w
  | join a b, v, w =>
    Run M D S p a (v.take a.arity) (w.take a.width) ∧
    Run M D S p b (v.drop a.arity) (w.drop a.width)
  | step j k n i a, v, w =>
    ∃ z : List T, z.length = a.width ∧ Inside S z ∧ Run M D S p a v z ∧
    ∃ r : List T, r.length = n ∧ Inside S r ∧ First M (D j) k z r ∧ single i r w

/-- A computation with all witnesses admitted. -/
abbrev Computes (M : Frame T) (D : ℕ → Query) (p : List T)
    (a : Sketch) (v w : List T) := a.Run M D M.carrier p v w

theorem Run.shape (h : a.Run M D S p v w) : v.length = a.arity ∧ w.length = a.width := by
  induction a generalizing v w with
  | nil => obtain ⟨rfl, rfl⟩ := h; exact ⟨rfl, rfl⟩
  | input => exact ⟨h.1, h.2.symm ▸ h.1⟩
  | param => exact ⟨by rw [h.1]; rfl, h.2.1⟩
  | join a b ih jh =>
    obtain ⟨hv, hw⟩ := ih h.1
    obtain ⟨hv', hw'⟩ := jh h.2
    simp only [List.length_take, List.length_drop] at hv hw hv' hw'
    simp only [arity, width]
    omega
  | step _ _ _ _ a ih =>
    obtain ⟨z, _, _, hz, _, _, _, _, h'⟩ := h
    exact ⟨(ih hz).1, h'.1⟩

end Sketch

end TopologyByExample.Approachability

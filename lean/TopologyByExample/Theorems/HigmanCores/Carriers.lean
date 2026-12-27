/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Ambient

/-!
# The forty finite orders and their quotient maps

Keep one of the new minima and all the original points except the
edge it represents and the two endpoints of that edge. Each old point
has a greatest retained point below it. This gives a monotone quotient
map from the original order to the order remaining after the merger.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores

open MapSearch

/-- Points of the ambient order selected by a bit mask. -/
def carrier (s : ℕ) : Set ambient.Space := {x | s.testBit x.val = true}

/-- The next vertex round the same crown. -/
def next (j : ℕ) := 10 * (j / 10) + (j + 1) % 10

/-- The mask of points retained when the j-th edge is contracted. -/
def keep (j : ℕ) : ℕ :=
  Nat.lor (Nat.shiftLeft 1 j) (diff (Nat.shiftLeft (full 298) 40)
    (Nat.lor (Nat.shiftLeft 1 (40 + j)) (Nat.lor (Nat.shiftLeft 1 (40 + next j))
      (Nat.shiftLeft 1 (142 + j)))))

/-- The 296-point core of the indicated contraction. -/
abbrev Core (i : Fin 40) := ↥(carrier (keep i.val))

variable (i : Fin 40)

/-- The minimum inserted at the merger. -/
def merged : ambient.Space := ⟨i.val, by rw [ambient_n]; omega⟩

theorem merged_mem : merged i ∈ carrier (keep i.val) := by
  change (keep i.val).testBit i.val = true
  unfold keep
  change ((1 <<< i.val) ||| _).testBit i.val = true
  rw [Nat.testBit_lor, Nat.one_shiftLeft, Nat.testBit_two_pow, decide_eq_true rfl, Bool.true_or]

/-- Project an old point down to its greatest retained predecessor. -/
def gate (x : base.Space) : Core i :=
  if h : (keep i.val).testBit (old x).val = true then ⟨old x, h⟩
  else ⟨merged i, merged_mem i⟩

theorem gate_old {x : base.Space} (h : old x ∈ carrier (keep i.val)) :
    (gate i x).val = old x := by
  unfold gate
  change (keep i.val).testBit (old x).val = true at h
  rw [dite_eq_left h]

private def atVertex (j x : ℕ) : Bool :=
  let r := ambient.row (x + 40)
  MapSearch.bit (keep j) (x + 40) ||
    (MapSearch.bit r j && Nat.beq (Nat.land r (keep j)) (ambient.row j))

set_option maxRecDepth 6000 in
-- Check the lower sets of all vertices removed by the forty contractions.
private theorem lower_sets :
    natAll (fun j ↦ natAll (atVertex j) base.n) 40 = true := by decide +kernel

theorem gate_spec (x : base.Space) :
    (gate i x).val ≤ old x ∧ ∀ y : Core i, y.val ≤ old x → y ≤ gate i x := by
  by_cases h : old x ∈ carrier (keep i.val)
  · exact ⟨(gate_old i h).le, fun _ hy ↦ hy.trans (gate_old i h).ge⟩
  have v := natAll_sound (natAll_sound lower_sets i.val i.isLt) x.val x.lt
  change ¬(keep i.val).testBit (x.val + 40) = true at h
  simp only [atVertex, MapSearch.bit_eq, Bool.eq_false_iff.mpr h, Bool.false_or,
    Bool.and_eq_true, Nat.beq_eq] at v
  unfold gate
  change ¬(keep i.val).testBit (old x).val = true at h
  rw [dite_eq_right h]
  refine ⟨Code.le_iff_testBit.mpr v.1, fun y hy ↦ ?_⟩
  change y.val ≤ merged i
  rw [Code.le_iff_testBit]
  change (ambient.row i.val).testBit y.val.val = true
  rw [← v.2]
  change (ambient.row (x.val + 40) &&& keep i.val).testBit y.val.val = true
  rw [Nat.testBit_land, Bool.and_eq_true]
  exact ⟨Code.le_iff_testBit.mp hy, y.property⟩

theorem gate_mono : Monotone (gate i) :=
  fun x y h ↦ (gate_spec i y).2 _ ((gate_spec i x).1.trans (old_mono h))

/-- A fixed-point-free map on the core gives a map into the ambient
order taking every input to an incomparable point. -/
theorem misses {f : Core i → Core i} (hf : Monotone f) (hn : ∀ x, f x ≠ x)
    (x : base.Space) :
    ¬ old x ≤ (f (gate i x)).val ∧ ¬ (f (gate i x)).val ≤ old x := by
  obtain ⟨h, h'⟩ := Arc.incomparable hf hn (gate i x)
  exact ⟨fun e ↦ h ((gate_spec i x).1.trans e), fun e ↦ h' ((gate_spec i x).2 _ e)⟩

end TopologyByExample.FinitePoset.HigmanCores

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Std.Sat.CNF.Sat
public import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.ByContra

/-!
# Checking reverse unit propagation in chunks

To derive a clause, assume its literals false and inspect the listed clauses in order.
A clause with one surviving literal forces that literal. A clause with no surviving
literals gives a contradiction. The inferred clauses and their hints are stored
separately so checks for successive ranges can be evaluated independently.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Rup

open Std.Sat

/-- Store known true and false literals in separate bitsets. -/
abbrev Assignment := Nat × Nat

/-- Clauses consist of signed variable indices. -/
abbrev Clause := List (Nat × Bool)

/-- Test whether a literal is already true. -/
def knows (s : Assignment) (l : Nat × Bool) : Bool :=
  (if l.2 then s.1 else s.2).testBit l.1

/-- Record a literal as true. -/
def learn (s : Assignment) (l : Nat × Bool) : Assignment :=
  if l.2 then (s.1 ||| (1 <<< l.1), s.2) else (s.1, s.2 ||| (1 <<< l.1))

/-- Negate a literal. -/
def neg (l : Nat × Bool) : Nat × Bool := (l.1, !l.2)

private def Consistent (a : Nat → Bool) (s : Assignment) : Prop :=
  ∀ l, knows s l = true → a l.1 = l.2

private theorem consistent_learn {a : Nat → Bool} {s : Assignment} (h : Consistent a s)
    {l : Nat × Bool} (hl : a l.1 = l.2) : Consistent a (learn s l) := by
  rintro ⟨i, b⟩ hb
  rcases l with ⟨j, c⟩
  cases b <;> cases c <;> simp only [learn, knows, Bool.false_eq_true, ↓reduceIte,
    Nat.testBit_or, Nat.shiftLeft_eq, Nat.one_mul, Nat.testBit_two_pow, Bool.or_eq_true,
    decide_eq_true_eq] at hb
  · rcases hb with hb | hj
    · exact h (i, false) hb
    · obtain rfl : i = j := by omega
      exact hl
  · exact h (i, false) hb
  · exact h (i, true) hb
  · rcases hb with hb | hj
    · exact h (i, true) hb
    · obtain rfl : i = j := by omega
      exact hl

/-- A clause is satisfied if some literal is true. -/
def Sat (a : Nat → Bool) (c : Clause) : Prop :=
  ∃ l ∈ c, a l.1 = l.2

private theorem remaining_sat {a : Nat → Bool} {s : Assignment} (hs : Consistent a s)
    {c : Clause} (hc : Sat a c) : Sat a (c.filter fun l ↦ !knows s (neg l)) := by
  obtain ⟨l, hm, he⟩ := hc
  refine ⟨l, List.mem_filter.mpr ⟨hm, ?_⟩, he⟩
  cases hb : knows s (neg l)
  · rfl
  · have e := hs _ hb
    rw [neg, he] at e
    cases l.2 <;> simp at e

/-- Record each literal of the clause as false. -/
def falsify (c : Clause) (s : Assignment) : Assignment :=
  c.foldl (fun t l ↦ learn t (neg l)) s

private theorem falsify_consistent {a : Nat → Bool} {c : Clause} (hc : ¬ Sat a c)
    {s : Assignment} (hs : Consistent a s) : Consistent a (falsify c s) := by
  induction c generalizing s with
  | nil => exact hs
  | cons l ls ih =>
    apply ih (fun ⟨x, hm, he⟩ ↦ hc ⟨x, List.mem_cons_of_mem _ hm, he⟩)
    apply consistent_learn hs
    have hn : a l.1 ≠ l.2 := fun h ↦ hc ⟨l, List.mem_cons_self, h⟩
    cases l.2 <;> cases he : a l.1 <;> simp_all [neg]

/-- Check that the given ordered hints force a conflict. -/
def rup (table : Array Clause) (bound : Nat) : Assignment → List Nat → Bool
  | _, [] => false
  | s, i :: is =>
    if i < bound then
      match (table[i]?.getD []).filter (fun l ↦ !knows s (neg l)) with
      | [] => true
      | [l] => rup table bound (learn s l) is
      | _ => false
    else false

private theorem rup_sound {table : Array Clause} {bound : Nat} {a : Nat → Bool}
    (h : ∀ i < bound, Sat a (table[i]?.getD [])) {hints : List Nat} {s : Assignment}
    (hs : Consistent a s) (hr : rup table bound s hints = true) : False := by
  induction hints generalizing s with
  | nil => simp [rup] at hr
  | cons i is ih =>
    by_cases hi : i < bound
    · have hv := remaining_sat hs (h i hi)
      simp only [rup, hi, ↓reduceIte] at hr
      generalize (table[i]?.getD []).filter (fun l ↦ !knows s (neg l)) = c at hr hv
      cases c with
      | nil => simp [Sat] at hv
      | cons l ls =>
        cases ls with
        | nil =>
          have hl : a l.1 = l.2 := by simpa [Sat] using hv
          exact ih (consistent_learn hs hl) hr
        | cons => cases hr
    · simp [rup, hi] at hr

/-- Check a consecutive range of derived clauses. Each row refers only to earlier clauses. -/
def checkRange (table : Array Clause) : Nat → List (List Nat) → Bool
  | _, [] => true
  | i, hints :: rest =>
    rup table i (falsify (table[i]?.getD []) (0, 0)) hints &&
      checkRange table (i + 1) rest

/-- Every clause before the indicated index is satisfied by the assignment. -/
def PrefixSat (table : Array Clause) (a : Nat → Bool) (bound : Nat) : Prop :=
  ∀ i < bound, Sat a (table[i]?.getD [])

theorem checkRange_sound {table : Array Clause} {a : Nat → Bool} {start : Nat}
    {hints : List (List Nat)} (hc : checkRange table start hints = true)
    (ha : PrefixSat table a start) : PrefixSat table a (start + hints.length) := by
  induction hints generalizing start with
  | nil => simpa using ha
  | cons hs rest ih =>
    simp only [checkRange, Bool.and_eq_true] at hc
    have hcl : Sat a (table[start]?.getD []) := by
      by_contra h
      have hz : Consistent a (0, 0) := by
        rintro ⟨i, b⟩
        cases b <;> simp [knows]
      exact rup_sound ha (falsify_consistent h hz) hc.1
    have hp : PrefixSat table a (start + 1) := by
      intro i hi
      obtain h | rfl : i < start ∨ i = start := by omega
      · exact ha i h
      · exact hcl
    simpa [Nat.add_assoc, Nat.add_comm 1] using ih hc.2 hp

/-- A checked list of indices selects input clauses from a CNF. -/
theorem prefixSat_select {input derived : Array Clause} {indices : Array Nat}
    (hi : indices.all (· < input.size) = true) {a : Nat → Bool}
    (ha : (⟨input.map CNF.Clause.ofLiterals⟩ : CNF Nat).Sat a) :
    PrefixSat ((indices.map fun i ↦ input[i]?.getD []) ++ derived) a indices.size := by
  intro i h
  have hj := Array.all_eq_true_iff_forall_mem.mp hi indices[i] (Array.getElem_mem h)
  change decide (indices[i] < input.size) = true at hj
  have hj' := of_decide_eq_true hj
  rw [Array.getElem?_append_left (by simpa using h), Array.getElem?_map,
    Array.getElem?_eq_getElem h, Option.map_some, Option.getD_some,
    Array.getElem?_eq_getElem hj', Option.getD_some]
  have hm : CNF.Clause.ofLiterals input[indices[i]] ∈
      (⟨input.map CNF.Clause.ofLiterals⟩ : CNF Nat) := by
    exact CNF.Internal.mem_iff.mpr (Array.mem_map.mpr ⟨_, Array.getElem_mem hj', rfl⟩)
  obtain ⟨l, hl, he⟩ := CNF.Clause.sat_iff_exists_mem_eq.mp (CNF.sat_of_mem ha hm)
  exact ⟨l, by simpa only [← CNF.Clause.mem_literals_iff, CNF.Clause.literals_ofLiterals]
    using hl, he⟩

/-- A prefix justified from a CNF, and containing an empty clause, refutes the CNF. -/
theorem unsat_of_checked_empty {f : CNF Nat} {table : Array Clause} {bound i : Nat}
    (hp : ∀ a, f.Sat a → PrefixSat table a bound)
    (hi : i < bound) (he : table[i]?.getD [] = []) : f.Unsat := by
  rw [CNF.unsat_iff_not_sat]
  intro a ha
  have h := hp a ha i hi
  simp [he, Sat] at h

assert_standard_axioms checkRange_sound
assert_standard_axioms unsat_of_checked_empty

end TopologyByExample.Rup

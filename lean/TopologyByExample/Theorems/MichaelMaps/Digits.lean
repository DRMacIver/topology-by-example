/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MichaelMaps.Region

/-!
# The possible heights of a binary sequence

The even digits record a subset of the naturals. Its elements mark the
next positions. A marked position i allows height i + 1 if a later even
digit is on and no earlier odd digit is on. The limit height is allowed
when all odd digits are off.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.MichaelMaps

open scoped OnePoint

/-- Horizontal points with all odd digits off. -/
def plane : Set Bits := {x | ∀ k, x (2 * k + 1) ≠ true}

/-- An even digit at an index at least `i` is on. -/
def future (i : ℕ) : Set Bits := {x | ∃ j ≥ i, x (2 * j) = true}

/-- Infinitely many even digits are on. -/
def frequent : Set Bits := {x | ∀ i, x ∈ future i}

/-- Mark the initial position and each position just after an even digit that is on. -/
def marked : ℕ → Set Bits
  | 0 => univ
  | n + 1 => {x | x (2 * n) = true}

theorem plane_closed : IsClosed plane := by
  have h (k : ℕ) : IsClosed {x : Bits | x (2 * k + 1) ≠ true} :=
    (bit_clopen _).isOpen.isClosed_compl
  simpa only [plane, ofPred_forall] using isClosed_iInter h

theorem future_open (i : ℕ) : IsOpen (future i) := by
  have he : future i = ⋃ j ≥ i, {x : Bits | x (2 * j) = true} := by
    ext
    simp [future]
  rw [he]
  exact isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ (bit_clopen _).isOpen

theorem marked_clopen (i : ℕ) : IsClopen (marked i) := by
  cases i
  · exact isClopen_univ
  · exact bit_clopen _

/-- Rows at the isolated heights, before imposing the bound from the odd digits. -/
def rows : ℕ → Set Bits
  | 0 => (plane ∩ frequent)ᶜ
  | i + 1 => marked i ∩ future i

/-- The graph of possible heights. -/
def exampleGraph : Set (Bits × Height) := region rows

theorem fibers_compact (x : Bits) : IsCompact (fiber exampleGraph x) :=
  (region_fiber_closed rows x).isCompact

theorem at_limit {R : ℕ → Set Bits} {x : Bits} : (x, ∞) ∈ region R ↔ x ∈ plane := by
  constructor
  · exact fun h k hk ↦ limit_not_mem_front k (h.1 k hk)
  · exact fun hx ↦ ⟨fun k hk ↦ (hx k hk).elim, fun n hn ↦ (OnePoint.infty_ne_coe n hn).elim⟩

theorem at_height {R : ℕ → Set Bits} {x : Bits} {n : ℕ} :
    (x, (n : Height)) ∈ region R ↔ bounded x n ∧ x ∈ R n := by
  constructor
  · exact fun h ↦ ⟨h.1, h.2 n rfl⟩
  · exact fun h ↦ ⟨h.1, fun k he ↦ OnePoint.coe_injective he ▸ h.2⟩

theorem bounded_zero (x : Bits) : bounded x (0 : ℕ) :=
  fun _ _ ↦ mem_front.mpr (Nat.zero_le _)

theorem bounded_succ {x : Bits} {i : ℕ} :
    bounded x (i + 1 : ℕ) ↔ ∀ k < i, x (2 * k + 1) ≠ true := by
  constructor
  · exact fun h k hk he ↦ hk.not_ge (Nat.succ_le_succ_iff.mp (mem_front.mp (h k he)))
  · exact fun h k he ↦ mem_front.mpr (Nat.succ_le_succ (not_lt.mp fun hk ↦ h k hk he))

end TopologyByExample.MichaelMaps

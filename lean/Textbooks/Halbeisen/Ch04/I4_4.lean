/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.4: Schur's theorem

Corollary 4.4 (Schur's theorem): for every finite colouring of the positive integers there exist three
distinct positive integers of one colour, one of which is the sum of the other two.

A colouring with `r` colours is a function `ℕ → Fin r`; only its values on the positive integers enter
the statement, so the value at `0` plays no role. The degenerate case `r = 0` needs no extra hypothesis,
since no function `ℕ → Fin 0` exists and the statement is then vacuous. The statement is not generalised
and no hypothesis is added beyond the book's.

The proof does not go through the finite Ramsey theorem (Corollary 4.2), which is still unproved in this
formalization. Instead it uses Mathlib's Hindman theorem on finite sums: a finite colouring of the
positive integers has a monochromatic stream whose finite sums all share one colour, and two of those
sums already give the required triple.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

private theorem pnat_ne_add_right (a b : ℕ+) : a ≠ a + b := by
  intro h
  have h' := congrArg PNat.val h
  rw [PNat.add_coe] at h'
  have := b.pos
  omega

private theorem pnat_ne_add_left (a b : ℕ+) : b ≠ a + b := by
  intro h
  have h' := congrArg PNat.val h
  rw [PNat.add_coe] at h'
  have := a.pos
  omega

/-- A stream whose finite sums all satisfy a predicate yields a triple of distinct positive sums
`x, y, x + y` satisfying it. -/
private theorem exists_triple_of_FS (b : Stream' ℕ+) (P : ℕ+ → Prop)
    (hP : ∀ m, Hindman.FS b m → P m) :
    ∃ x y z : ℕ+, x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ x + y = z ∧ P x ∧ P y ∧ P z := by
  have hu : Hindman.FS b b.head := Hindman.FS.head b
  have hv : Hindman.FS b.tail b.tail.head := Hindman.FS.head b.tail
  have hvw : Hindman.FS b.tail (b.tail.head + b.tail.tail.head) :=
    Hindman.FS.cons b.tail b.tail.tail.head (Hindman.FS.head b.tail.tail)
  have hPv : P b.tail.head := hP _ (Hindman.FS.of_tail b _ hv)
  have hPvw : P (b.tail.head + b.tail.tail.head) := hP _ (Hindman.FS.of_tail b _ hvw)
  by_cases hvu : b.tail.head = b.head
  · refine ⟨b.head, b.tail.head + b.tail.tail.head, b.head + (b.tail.head + b.tail.tail.head),
      ?_, ?_, ?_, rfl, hP _ hu, hPvw, hP _ (Hindman.FS.cons b _ hvw)⟩
    · rw [hvu]
      exact pnat_ne_add_right _ _
    · exact pnat_ne_add_right _ _
    · exact pnat_ne_add_left _ _
  · refine ⟨b.head, b.tail.head, b.head + b.tail.head, fun h => hvu h.symm,
      (pnat_ne_add_right _ _), (pnat_ne_add_left _ _), rfl, hP _ hu, hPv,
      hP _ (Hindman.FS.cons b _ hv)⟩

/-- Halbeisen 4.4. If the positive integers are finitely coloured, there are three distinct positive
integers `x, y, z` of one colour with `x + y = z`. Schur's theorem. -/
theorem schur_monochromatic_sum (r : ℕ) (f : ℕ → Fin r) :
    ∃ x y z : ℕ, 0 < x ∧ 0 < y ∧ 0 < z ∧ x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ x + y = z ∧
      f x = f y ∧ f y = f z := by
  let s : Set (Set ℕ+) := Set.range (fun i : Fin r => {n : ℕ+ | f (n : ℕ) = i})
  have hs : s.Finite := Set.finite_range _
  have hcov : (⊤ : Set ℕ+) ⊆ ⋃₀ s := by
    intro n _
    exact Set.mem_sUnion.mpr ⟨{m : ℕ+ | f (m : ℕ) = f (n : ℕ)}, ⟨f (n : ℕ), rfl⟩, rfl⟩
  obtain ⟨c, hc, a, ha⟩ := Hindman.exists_FS_of_finite_cover s hs hcov
  obtain ⟨i, rfl⟩ := hc
  obtain ⟨x, y, z, hxy, hxz, hyz, hsum, hx, hy, hz⟩ :=
    exists_triple_of_FS a (fun n : ℕ+ => f (n : ℕ) = i) ha
  refine ⟨(x : ℕ), (y : ℕ), (z : ℕ), x.pos, y.pos, z.pos, fun h => hxy (PNat.eq h),
    fun h => hxz (PNat.eq h), fun h => hyz (PNat.eq h), ?_, hx.trans hy.symm, hy.trans hz.symm⟩
  have h' := congrArg PNat.val hsum
  rw [PNat.add_coe] at h'
  exact h'

end Halbeisen

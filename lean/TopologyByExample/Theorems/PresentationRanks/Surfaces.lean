/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationRanks.Lattice
public import TopologyByExample.Theorems.SmallCancellation.Examples
import Mathlib.Tactic.Abel

/-!
# The group coordinates for four surface words

The two commutator products of negative Euler characteristic have
nonabelian groups. For the Klein bottle the exponent column proves
the same conclusion. The commutator presentation of the torus gives
the rank-two lattice.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.PresentationHomology

open GroupCert Peaks Examples

namespace Identities.Tests

variable {P : Pres} {p q : ℕ}

private theorem all_facts (h : Cancellation.Test (words P) p q)
    (hne : P.gens ≠ P.rels.length) :
    TorsionFree P.Group ∧ Infinite P.Group ∧ ¬ Subsingleton P.Group := by
  have he : Nat.card (Fin P.gens) ≠ Nat.card (Fin P.rels.length) := by
    simpa only [Nat.card_fin] using hne
  have hi := (presents P).infinite_of_unbalanced (h.injective (presents _) (fun _ ↦ mk_decode _ _))
    he
  exact ⟨h.torsionFree (presents _) (fun _ ↦ mk_decode _ _), hi, not_subsingleton _⟩

private theorem negative (h : Cancellation.Test (words P) p q)
    (hn : P.rels.length + 1 < P.gens) : ¬ ∀ x y : P.Group, x * y = y * x := by
  apply (presents P).nonabelian_of_negative (h.injective (presents _) (fun _ ↦ mk_decode _ _))
  rw [Nat.card_fin, Nat.card_fin]
  omega

theorem genusTwo_group :
    (TorsionFree genusTwo.Group ∧ Infinite genusTwo.Group ∧ ¬ Subsingleton genusTwo.Group) ∧
      ¬ ∀ x y : genusTwo.Group, x * y = y * x :=
  ⟨all_facts genusTwo_small (by decide), negative genusTwo_small (by decide)⟩

theorem genusThree_group :
    (TorsionFree genusThree.Group ∧ Infinite genusThree.Group ∧ ¬ Subsingleton genusThree.Group) ∧
      ¬ ∀ x y : genusThree.Group, x * y = y * x :=
  ⟨all_facts genusThree_small (by decide), negative genusThree_small (by decide)⟩

section Klein

local instance : NeZero klein.gens := ⟨by decide⟩
local instance : NeZero klein.rels.length := ⟨by decide⟩

/-- The second standard vector. -/
def second : Fin klein.gens →₀ ℤ := Finsupp.single 1 1

theorem klein_exponents : exponents ℤ (rel klein 0) = (2 : ℤ) • second := by
  let a := FreeGroup.of (0 : Fin klein.gens)
  let b := FreeGroup.of (1 : Fin klein.gens)
  have h : rel klein 0 = a * b * a⁻¹ * b := rfl
  rw [h, exponents_mul, exponents_mul, exponents_mul, exponents_inv]
  simp only [a, b, second, exponents_of, two_smul]
  abel

private theorem image (m : ℤ) :
    exponentMap ℤ (rel klein) (Finsupp.single 0 m) = (m * 2) • second := by
  rw [exponentMap, Finsupp.linearCombination_single, comp_apply, klein_exponents, mul_smul]

theorem klein_even (n : ℤ) : n • second ∈ (exponentMap ℤ (rel klein)).range ↔ 2 ∣ n := by
  constructor
  · rintro ⟨u, h⟩
    have he : u = Finsupp.single 0 (u 0) := by
      apply Finsupp.ext
      intro i
      rw [(show ∀ i : Fin klein.rels.length, i = 0 by decide) i, Finsupp.single_eq_same]
    rw [he, image] at h
    have hf := DFunLike.congr_fun h (1 : Fin klein.gens)
    simp [second] at hf
    exact ⟨u 0, hf.symm.trans (mul_comm _ _)⟩
  · rintro ⟨m, rfl⟩
    exact ⟨_, (image m).trans (by rw [mul_comm])⟩

theorem klein_nonabelian : ¬ ∀ x y : klein.Group, x * y = y * x := by
  refine (presents klein).nonabelian_of_multiple
    (klein_small.injective (presents _) (fun _ ↦ mk_decode _ _)) (v := second)
    (n := 2) ?_ (by decide) ((klein_even 2).mpr dvd_rfl)
  exact fun h ↦ (show ¬ (2 : ℤ) ∣ 1 by decide) ((klein_even 1).mp (by simpa using h))

theorem klein_group :
    (TorsionFree klein.Group ∧ Infinite klein.Group ∧ ¬ Subsingleton klein.Group) ∧
      ¬ ∀ x y : klein.Group, x * y = y * x :=
  ⟨all_facts klein_small (by decide), klein_nonabelian⟩

end Klein

section Torus

local instance : NeZero torus.gens := ⟨by decide⟩
local instance : NeZero torus.rels.length := ⟨by decide⟩

private theorem torus_word :
    let a := FreeGroup.of (0 : Fin torus.gens)
    let b := FreeGroup.of (1 : Fin torus.gens)
    rel torus 0 = a * b * a⁻¹ * b⁻¹ := rfl

theorem torus_abelian : ∀ x y : torus.Group, x * y = y * x := by
  have h := (presents torus).rel 0
  simp only [torus_word, map_mul, map_inv, FreeGroup.lift_apply_of, mul_inv_eq_iff_eq_mul,
    one_mul] at h
  have hc : Commute (gen torus 0) (gen torus 1) := h
  apply (presents torus).commutative_of_generators
  have hall : ∀ i : Fin torus.gens, i = 0 ∨ i = 1 := by decide
  intro i j
  rcases hall i with rfl | rfl <;> rcases hall j with rfl | rfl
  · exact Commute.refl _
  · exact hc
  · exact hc.symm
  · exact Commute.refl _

theorem torus_rank : exponentRank (rel torus) = 2 := by
  rw [exponentRank_of_zero, Nat.card_fin]
  · rfl
  intro j
  rw [(show ∀ j : Fin torus.rels.length, j = 0 by decide) j]
  simp only [torus_word, exponents_mul, exponents_inv]
  abel

theorem torus_lattice : Nonempty (torus.Group ≃* Multiplicative (Fin 2 → ℤ)) := by
  have e := ((presents torus).abelian
    (torus_small.injective (presents _) (fun _ ↦ mk_decode _ _)) torus_abelian).2.1
  rwa [torus_rank] at e

theorem torus_group :
    (TorsionFree torus.Group ∧ Infinite torus.Group ∧ ¬ Subsingleton torus.Group) ∧
      ∀ x y : torus.Group, x * y = y * x :=
  ⟨all_facts torus_small (by decide), torus_abelian⟩

end Torus

end Identities.Tests

end TopologyByExample.PresentationHomology

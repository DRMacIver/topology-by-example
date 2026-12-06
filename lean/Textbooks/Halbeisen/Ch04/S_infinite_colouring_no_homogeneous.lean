/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.infinite_colouring_no_homogeneous: a two-colouring of the infinite subsets of ω with no infinite homogeneous set

This unnumbered example of the overture gives, in the presence of the Axiom of Choice, a two-colouring
of the infinite subsets of `ω` such that no infinite set has all of its infinite subsets of one colour.
The claim is formalized as a single theorem. The colouring is a total function `Set ℕ → Fin 2`, and the
statement mentions only its values on the infinite subsets of `ω`, through the glossary's `infSubsets`.
The book's background hypothesis, the Axiom of Choice, needs no explicit assumption here: the logic of
Lean is classical and includes the choice principle, so the theorem is stated without any hypothesis.
No degenerate-case hypothesis is added.

The construction follows the book's idea. Two subsets of `ω` are equivalent when their symmetric difference
is finite; a choice of representatives of the classes is fixed with `Quotient.out`. A subset is coloured by
the parity of the size of its symmetric difference with its representative. Removing one point from an
infinite set changes that parity, so an infinite set and one of its infinite subsets always get different
colours.

No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- The relation of finite symmetric difference on subsets of `ω`, as a setoid. -/
private def finSymmSetoid : Setoid (Set ℕ) where
  r x y := (symmDiff x y).Finite
  iseqv := by
    refine ⟨fun x => ?_, fun {x y} h => ?_, fun {x y z} hxy hyz => ?_⟩
    · simp
    · rw [symmDiff_comm]
      exact h
    · exact (hxy.union hyz).subset (symmDiff_triangle x y z)

/-- A chosen representative of the class of `x` under finite symmetric difference. -/
private noncomputable def symmRep (x : Set ℕ) : Set ℕ :=
  Quotient.out (Quotient.mk finSymmSetoid x)

private theorem symmRep_finite (x : Set ℕ) : (symmDiff (symmRep x) x).Finite :=
  Quotient.exact (Quotient.out_eq (Quotient.mk finSymmSetoid x))

private theorem symmRep_eq {x y : Set ℕ} (h : (symmDiff x y).Finite) : symmRep x = symmRep y := by
  unfold symmRep
  rw [Quotient.sound (s := finSymmSetoid) h]

/-- The colouring: the parity of the size of the symmetric difference with the representative. -/
private noncomputable def parityColour (x : Set ℕ) : Fin 2 :=
  if (symmDiff x (symmRep x)).ncard % 2 = 0 then 0 else 1

/-- Toggling one point of a finite set changes the parity of its size. -/
private theorem ncard_toggle_parity (S : Set ℕ) (hS : S.Finite) (a : ℕ) :
    (symmDiff S {a}).ncard % 2 ≠ S.ncard % 2 := by
  by_cases ha : a ∈ S
  · have heq : symmDiff S {a} = S \ {a} := by
      ext z
      rw [Set.mem_symmDiff]
      by_cases hz : z = a
      · subst hz
        simp [ha]
      · simp [hz]
    rw [heq, ncard_sdiff_singleton_of_mem ha]
    have hpos : 0 < S.ncard := (Set.ncard_pos hS).2 ⟨a, ha⟩
    omega
  · have heq : symmDiff S {a} = insert a S := by
      ext z
      rw [Set.mem_symmDiff]
      by_cases hz : z = a
      · subst hz
        simp [ha]
      · simp [hz]
    rw [heq, ncard_insert_of_notMem ha hS]
    omega

/-- Halbeisen 4.S.infinite_colouring_no_homogeneous. Some map `π` from the subsets of `ω` to two colours
has no infinite `x ⊆ ω` on whose infinite subsets it is constant. -/
theorem exists_colouring_no_infinite_homogeneous :
    ∃ π : Set ℕ → Fin 2, ∀ x : Set ℕ, x.Infinite → ¬ ∃ c : Fin 2, ∀ y ∈ infSubsets x, π y = c := by
  refine ⟨parityColour, ?_⟩
  rintro x hx ⟨c, hc⟩
  obtain ⟨a, ha⟩ := hx.nonempty
  have hsub : x \ {a} ∈ infSubsets x := by
    rw [mem_infSubsets_nat]
    exact ⟨sdiff_subset, hx.sdiff (finite_singleton a)⟩
  have hself : x ∈ infSubsets x := by
    rw [mem_infSubsets_nat]
    exact ⟨subset_rfl, hx⟩
  have h1 : parityColour x = c := hc x hself
  have h2 : parityColour (x \ {a}) = c := hc _ hsub
  -- the symmetric difference of `x \ {a}` with `x` lies in `{a}`
  have hfinD : symmDiff (x \ {a}) x ⊆ {a} := by
    intro z hz
    rw [Set.mem_symmDiff] at hz
    rcases hz with ⟨⟨h1', _⟩, h2'⟩ | ⟨h1', h2'⟩
    · exact absurd h1' h2'
    · by_contra hne
      exact h2' ⟨h1', hne⟩
  have hrep : symmRep (x \ {a}) = symmRep x := symmRep_eq ((finite_singleton a).subset hfinD)
  have hfin : (symmDiff x (symmRep x)).Finite := by
    rw [symmDiff_comm]
    exact symmRep_finite x
  -- removing `a` from `x` is toggling `a` in the symmetric difference with the representative
  have hsymm : symmDiff (x \ {a}) (symmRep x) = symmDiff (symmDiff x (symmRep x)) {a} := by
    ext z
    rw [Set.mem_symmDiff, Set.mem_symmDiff, Set.mem_symmDiff]
    by_cases hz : z = a
    · subst hz
      simp [ha]
    · simp [hz]
  have hpar := ncard_toggle_parity _ hfin a
  rw [← hsymm] at hpar
  have hne : parityColour (x \ {a}) ≠ parityColour x := by
    unfold parityColour
    rw [hrep]
    split_ifs <;> first | decide | (exfalso; omega)
  exact hne (h2.trans h1.symm)

end Halbeisen

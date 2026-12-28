/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorPatchActions
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.Algebra.Group.TypeTags.Basic
import Mathlib.GroupTheory.Perm.Fin

/-!
# Homeomorphism group obstructions from one Cantor piece

A clopen Cantor subspace contributes uncountably many symmetries,
including noncommuting elements and elements of infinite order.
The latter two conclusions use the symmetric group on three
letters and the infinite cyclic group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {U : Set X}

/-- The homeomorphism group is uncountable in the presence of a clopen Cantor part. -/
theorem not_countableHomeomorphismGroup_of_isClopen_cantor (hu : IsClopen U)
    (he : Nonempty (U ≃ₜ (ℕ → Bool))) : ¬CountableHomeomorphismGroup X := by
  intro hc
  obtain ⟨e⟩ := he
  obtain ⟨F, hf, -⟩ := exists_injective_clopen_homeomorphism_action hu e.symm
  have := hc.out
  have : CountableHomeomorphismGroup (ℕ → Bool) := ⟨hf.countable⟩
  have := PolishSpaces.cantorSet_admitsTopologicalGroupStructure
  have := PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous (X := ℕ → Bool)
  have := PolishSpaces.bihomogeneous_homogeneous (X := ℕ → Bool)
  exact Infinite.not_finite (HomeoGroups.compact_t2_homogeneous_countableHomeo_finite
    (X := ℕ → Bool))

/-- Two permutations of a clopen Cantor set do not commute. -/
theorem not_abelianHomeomorphismGroup_of_isClopen_cantor (hu : IsClopen U)
    (he : Nonempty (U ≃ₜ (ℕ → Bool))) : ¬AbelianHomeomorphismGroup X := by
  intro hc
  obtain ⟨F, hf, -⟩ := exists_injective_action_of_isClopen_cantor hu he (Equiv.Perm (Fin 3))
  let a := Equiv.swap (0 : Fin 3) 1
  let b := Equiv.swap (1 : Fin 3) 2
  have hh : a * b = b * a := hf (by
    rw [map_mul, map_mul]
    exact hc.out (F b) (F a))
  have hn : (a * b) 0 ≠ (b * a) 0 := by decide
  exact hn (congrArg (fun e : Equiv.Perm (Fin 3) ↦ e 0) hh)

/-- The action of the infinite cyclic group gives a homeomorphism of infinite order. -/
theorem not_torsionHomeomorphismGroup_of_isClopen_cantor (hu : IsClopen U)
    (he : Nonempty (U ≃ₜ (ℕ → Bool))) : ¬TorsionHomeomorphismGroup X := by
  intro hc
  have : Countable (Multiplicative ℤ) := inferInstanceAs (Countable ℤ)
  obtain ⟨F, hf, -⟩ := exists_injective_action_of_isClopen_cantor hu he (Multiplicative ℤ)
  let a := Multiplicative.ofAdd (1 : ℤ)
  have hp (n : ℕ) (x : X) : (F a ^ n) x = (F a : X → X)^[n] x := by
    induction n with
    | zero => rfl
    | succ n ih => rw [pow_succ', Homeomorph.mul_apply, ih, iterate_succ_apply']
  obtain ⟨n, hn, hi⟩ := hc.out (F a)
  have he : a ^ n = 1 := by
    apply hf
    rw [map_pow, map_one]
    ext x
    rw [hp, hi]
    rfl
  have hz := congrArg Multiplicative.toAdd he
  exact hn.ne' (by simpa [a] using hz)

/-- Every countable group acts faithfully on Cantor space fixing
any specified finite set of points. -/
theorem exists_injective_action_fixing_finite_cantor {S : Set (ℕ → Bool)} (hs : S.Finite)
    (G : Type*) [Group G] [Countable G] :
    ∃ F : G →* ((ℕ → Bool) ≃ₜ (ℕ → Bool)), Injective F ∧ ∀ g, ∀ x ∈ S, F g x = x := by
  have : PerfectSpace (ℕ → Bool) := perfectSpace_pi_of_infinite
  have hn (y : ℕ → Bool) (_ : y ∈ (univ : Set (ℕ → Bool))) : ¬IsOpen ({y} : Set (ℕ → Bool)) := by
    intro ho
    obtain ⟨a, ⟨ha, _⟩, h⟩ := preperfect_iff_nhds.mp PerfectSpace.univ_preperfect
      y (mem_univ _) _ (ho.mem_nhds (mem_singleton y))
    exact h ha
  obtain ⟨F, hf, hh⟩ := exists_injective_action_of_open_totallyDisconnected
    isOpen_univ univ_nonempty (isTotallyDisconnected_of_totallyDisconnectedSpace _) hn hs G
  exact ⟨F, hf, fun g x hx ↦ hh g x (Or.inl hx)⟩

end TopologyByExample

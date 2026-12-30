/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.First
public import TopologyByExample.Theorems.LineBridges.InfiniteRank

/-!
# Algebraic obstructions for all path connected roots

The new free factor suffices for all the infinite rank conclusions,
regardless of the old fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)

variable [PathConnectedSpace Y] [Nonempty I]

theorem noncommutative : ¬ AbelianFundamentalGroupSpace D.Space := by
  intro h
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  obtain ⟨q, s, he⟩ := D.free_quotient (D.base y)
  obtain ⟨a, b, hab⟩ := freeGroup_not_abelian (ι := I × ℕ)
  apply hab
  simpa only [map_mul, he _] using congrArg q (h.out (D.base y) (s a) (s b))

theorem infinite_generators : ¬ FinitelyGeneratedFundamentalGroupSpace D.Space := by
  intro h
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  obtain ⟨q, _, he⟩ := D.free_quotient (D.base y)
  have := h.out (D.base y)
  exact freeGroup_not_fg_of_infinite (ι := I × ℕ)
    (Group.fg_of_surjective (f := q) he.surjective)

theorem nonzero_first : ¬ TrivialFirstHomologySpace D.Space := by
  intro h
  obtain ⟨e⟩ := D.first_homology
  have := h.out
  have := e.surjective.subsingleton
  exact not_subsingleton ((I × ℕ) →₀ ℤ)
    (Prod.snd_surjective (α := SingularHomology ℤ Y 1)).subsingleton

theorem infinite_homology : ¬ FinitelyGeneratedHomologySpace D.Space := by
  intro h
  obtain ⟨e⟩ := D.first_homology
  have := h.fg 1
  let q : SingularHomology ℤ D.Space 1 →ₗ[ℤ] ((I × ℕ) →₀ ℤ) := {
    toFun x := (e x).2
    map_add' x y := congrArg Prod.snd (map_add e x y)
    map_smul' a x := congrArg Prod.snd (e.toLinearMap.map_smul' a x) }
  have : Module.Finite ℤ ((I × ℕ) →₀ ℤ) :=
    Module.Finite.of_surjective q (Prod.snd_surjective.comp e.surjective)
  let b : Module.Basis (I × ℕ) ℤ ((I × ℕ) →₀ ℤ) := Finsupp.basisSingleOne
  have : Finite (I × ℕ) := b.finite_index_of_rank_lt_aleph0 (Module.rank_lt_aleph0 ℤ _)
  exact _root_.not_finite (I × ℕ)

theorem infinite_betti : ¬ EulerCharacteristicZeroSpace D.Space := by
  obtain ⟨e⟩ := D.first_homology
  exact infinite_factor 0 e

end Rows

end TopologyByExample.LineBridges

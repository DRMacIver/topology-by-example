/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18

/-!
# Halbeisen 18.S.colourings_are_reals: colourings of finite sets and the reals

For integers `n, r ≥ 2` the colourings of the `n`-element subsets of `ℕ` with `r` colours are put in
bijection with the real numbers. A colouring of `[ω]^n` is rendered as a function on the subtype
`↥(finSubsets Set.univ n)` of finite sets of natural numbers of size `n`, taking values in `Fin r`;
only its values on `[ω]^n` matter, so this is the book's notion. The bijection is stated as
`Nonempty (… ≃ ℝ)`.

Not formalized, as deferred in the item: the reading of the same fact in the ground model and in a
generic extension, that every "old" colouring is encoded by an "old" real. This is a meta claim
about models (class `DEFERRED_META`).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 18.S.colourings_are_reals. For integers `n, r ≥ 2`, the set of colourings of the
`n`-element subsets of `ℕ` with `r` colours is in bijection with the real numbers. -/
theorem colourings_nonempty_equiv_reals (n r : ℕ) (hn : 2 ≤ n) (hr : 2 ≤ r) :
    Nonempty ((↥(finSubsets (Set.univ : Set ℕ) n) → Fin r) ≃ ℝ) := by
  have hinf : (finSubsets (Set.univ : Set ℕ) n).Infinite := by
    refine Set.infinite_of_injective_forall_mem (f := fun m : ℕ => Finset.Ico m (m + n)) ?_ ?_
    · intro m m' h
      have h' : Finset.Ico m (m + n) = Finset.Ico m' (m' + n) := h
      have h1 : m ∈ Finset.Ico m' (m' + n) := by
        rw [← h']; exact Finset.mem_Ico.mpr ⟨le_refl _, by omega⟩
      have h2 : m' ∈ Finset.Ico m (m + n) := by
        rw [h']; exact Finset.mem_Ico.mpr ⟨le_refl _, by omega⟩
      rw [Finset.mem_Ico] at h1 h2
      omega
    · intro m
      show (↑(Finset.Ico m (m + n)) : Set ℕ) ⊆ Set.univ ∧ (Finset.Ico m (m + n)).card = n
      exact ⟨Set.subset_univ _, by rw [Nat.card_Ico]; omega⟩
  have : Infinite ↥(finSubsets (Set.univ : Set ℕ) n) := Set.infinite_coe_iff.mpr hinf
  have : Countable ↥(finSubsets (Set.univ : Set ℕ) n) := inferInstance
  have hD : Cardinal.mk ↥(finSubsets (Set.univ : Set ℕ) n) = Cardinal.aleph0 :=
    Cardinal.mk_eq_aleph0 _
  have hpow : ((r : ℕ) : Cardinal.{0}) ^ Cardinal.aleph0 = Cardinal.continuum := by
    apply le_antisymm
    · calc ((r : ℕ) : Cardinal.{0}) ^ Cardinal.aleph0
          ≤ Cardinal.aleph0 ^ Cardinal.aleph0 :=
            Cardinal.power_le_power_right Cardinal.natCast_le_aleph0
        _ = Cardinal.continuum := Cardinal.aleph0_power_aleph0
    · calc Cardinal.continuum = (2 : Cardinal.{0}) ^ Cardinal.aleph0 :=
            Cardinal.two_power_aleph0.symm
        _ ≤ ((r : ℕ) : Cardinal.{0}) ^ Cardinal.aleph0 :=
            Cardinal.power_le_power_right (by exact_mod_cast hr)
  have hcard : Cardinal.mk (↥(finSubsets (Set.univ : Set ℕ) n) → Fin r) = Cardinal.continuum := by
    rw [← Cardinal.power_def, Cardinal.mk_fin, hD, hpow]
  exact Cardinal.eq.mp (hcard.trans Cardinal.mk_real.symm)

end Halbeisen

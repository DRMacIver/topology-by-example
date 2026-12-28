/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsDerivative
public import TopologyByExample.Spaces.FiniteLevelsPermute
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Exact orbits of the action by homeomorphisms

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

variable {D : Type} {k n : ℕ}

theorem finite_orbits : FinitelyManyOrbitsSpace (Point D k n) := by
  let Q := Quotient (homeoOrbitSetoid (Point D k n))
  let f : Q → Fin (n + 1) := fun q ↦ ⟨q.out.val.card, Nat.lt_succ_of_le q.out.upper⟩
  refine ⟨Finite.of_injective f ?_⟩
  intro p q he
  have h : p.out.val.card = q.out.val.card := congrArg Fin.val he
  exact (Quotient.out_eq p).symm.trans ((Quotient.sound (transitive _ _ h)).trans
    (Quotient.out_eq q))

variable [Infinite D]

/-- A continuous injection cannot increase the number of elements of a point. -/
theorem card_le {f : Point D k n → Point D k n} (hf : Continuous f)
    (hi : Injective f) (x : Point D k n) : (f x).val.card ≤ x.val.card := by
  let S (r : ℕ) := derivedSet^[r] (univ : Set (Point D k n))
  have hc (r : ℕ) : f '' S r ⊆ S r := by
    induction r with
    | zero => exact subset_univ _
    | succ r ih =>
      have he : S (r + 1) = derivedSet (S r) := iterate_succ_apply' _ _ _
      rw [he]
      exact (hf.image_derivedSet hi).trans (derivedSet_mono _ _ ih)
  have he : x ∈ S (n - x.val.card) := by
    rw [show S _ = _ from derivative _]
    exact le_of_eq (Nat.add_sub_of_le x.upper)
  have hb := hc _ (mem_image_of_mem f he)
  unfold S at hb
  rw [derivative] at hb
  change (f x).val.card + (n - x.val.card) ≤ n at hb
  omega

theorem preserves_card (e : Point D k n ≃ₜ Point D k n) (x : Point D k n) :
    (e x).val.card = x.val.card :=
  le_antisymm (card_le e.continuous e.injective x) (by
    simpa using card_le e.symm.continuous e.symm.injective (e x))

theorem orbit_iff (x y : Point D k n) :
    (∃ e : Point D k n ≃ₜ Point D k n, e x = y) ↔ x.val.card = y.val.card := by
  refine ⟨?_, transitive x y⟩
  rintro ⟨e, rfl⟩
  exact (preserves_card e x).symm

theorem fixed : HomeomorphismFixedPointProperty (Point D 0 n) := by
  let x : Point D 0 n := ⟨∅, le_rfl, Nat.zero_le _⟩
  refine ⟨fun e ↦ ⟨x, Point.ext ?_⟩⟩
  exact Finset.card_eq_zero.mp (preserves_card e x)

end Point

end TopologyByExample.FiniteLevels

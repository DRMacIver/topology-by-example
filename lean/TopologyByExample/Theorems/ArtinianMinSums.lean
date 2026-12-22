/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianActionEquiv
public import TopologyByExample.Theorems.ArtinianEnds
import all TopologyByExample.Theorems.ArtinianEndActions
import Mathlib.Tactic.TypeStar

/-!
# Homeomorphism group properties of Artinian ordinal sums

Commutativity and periodicity hold precisely when both factors have
the property. For fixed points it suffices that one factor has the property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.ArtinianEnds.End

open HomeoGroups

variable {Z T : Type*} [TopologicalSpace Z] [TopologicalSpace T]
  [ArtinianSpace Z] [ArtinianSpace T]

/-- A fixed-point-free homeomorphism exists precisely when both summands admit one. -/
theorem homeoFixed_iff :
    HomeomorphismFixedPointProperty (End Z T) ↔
      HomeomorphismFixedPointProperty Z ∨ HomeomorphismFixedPointProperty T := by
  constructor
  · intro h
    apply or_iff_not_imp_left.mpr
    intro hn
    have hf : ¬∀ f : Z ≃ₜ Z, ∃ z, f z = z := fun h ↦ hn ⟨h⟩
    push Not at hf
    obtain ⟨f, hf⟩ := hf
    refine ⟨fun g ↦ ?_⟩
    obtain ⟨z | t, h⟩ := h.out (combine f g)
    · exact (hf z (low.inj h)).elim
    exact ⟨t, high.inj h⟩
  intro h
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨f, g, rfl⟩ := split e
  rcases h with h | h
  · obtain ⟨z, hz⟩ := h.out f
    exact ⟨low z, congrArg low hz⟩
  obtain ⟨t, ht⟩ := h.out g
  exact ⟨high t, congrArg high ht⟩

/-- Commutativity is tested on the two factors independently. -/
theorem abelian_iff :
    AbelianHomeomorphismGroup (End Z T) ↔
      AbelianHomeomorphismGroup Z ∧ AbelianHomeomorphismGroup T := by
  let E := actionEquiv (Z := Z) (T := T)
  constructor
  · intro h
    have comm (p q) : p * q = q * p := E.injective (by
      rw [map_mul, map_mul]
      exact h.out (E q) (E p))
    exact ⟨⟨fun f g ↦ congrArg Prod.fst (comm (g, 1) (f, 1))⟩,
      ⟨fun f g ↦ congrArg Prod.snd (comm (1, g) (1, f))⟩⟩
  rintro ⟨hz, ht⟩
  refine ⟨fun f g ↦ ?_⟩
  obtain ⟨p, rfl⟩ := E.surjective f
  obtain ⟨q, rfl⟩ := E.surjective g
  change E q * E p = E p * E q
  rw [← map_mul, ← map_mul]
  exact congrArg E (Prod.ext (hz.out p.1 q.1) (ht.out p.2 q.2))

/-- The product of the two periods gives a common period. -/
theorem torsion_iff :
    TorsionHomeomorphismGroup (End Z T) ↔
      TorsionHomeomorphismGroup Z ∧ TorsionHomeomorphismGroup T := by
  let E := actionEquiv (Z := Z) (T := T)
  rw [torsion_iff_pow, torsion_iff_pow, torsion_iff_pow]
  constructor
  · intro h
    have aux (p : (Z ≃ₜ Z) × (T ≃ₜ T)) : ∃ n : ℕ, 0 < n ∧ p ^ n = 1 := by
      obtain ⟨n, hn, he⟩ := h (E p)
      exact ⟨n, hn, E.injective (by rw [map_pow, he, map_one])⟩
    constructor
    · intro f
      obtain ⟨n, hn, he⟩ := aux (f, 1)
      exact ⟨n, hn, congrArg Prod.fst he⟩
    intro g
    obtain ⟨n, hn, he⟩ := aux (1, g)
    exact ⟨n, hn, congrArg Prod.snd he⟩
  rintro ⟨hz, ht⟩ e
  obtain ⟨⟨f, g⟩, rfl⟩ := E.surjective e
  obtain ⟨m, hm, hf⟩ := hz f
  obtain ⟨n, hn, hg⟩ := ht g
  refine ⟨m * n, Nat.mul_pos hm hn, ?_⟩
  rw [← map_pow, ← map_one E]
  apply congrArg E
  refine Prod.ext ?_ ?_
  · change f ^ (m * n) = 1
    rw [pow_mul, hf, one_pow]
  change g ^ (m * n) = 1
  rw [Nat.mul_comm, pow_mul, hg, one_pow]

/-- The homeomorphism group is finite precisely when both factors are finite. -/
theorem finite_iff :
    FiniteHomeomorphismGroup (End Z T) ↔
      FiniteHomeomorphismGroup Z ∧ FiniteHomeomorphismGroup T := by
  let E := actionEquiv (Z := Z) (T := T)
  constructor
  · intro h
    have := h.out
    exact ⟨⟨Finite.of_injective (fun f ↦ E (f, 1))
      (fun _ _ he ↦ congrArg Prod.fst (E.injective he))⟩,
      ⟨Finite.of_injective (fun g ↦ E (1, g))
        (fun _ _ he ↦ congrArg Prod.snd (E.injective he))⟩⟩
  rintro ⟨hz, ht⟩
  have := hz.out
  have := ht.out
  exact ⟨Finite.of_surjective E E.surjective⟩

/-- Four simultaneous properties of the action of the ordinal sum. -/
theorem action_properties :
    (HomeomorphismFixedPointProperty (End Z T) ↔
      HomeomorphismFixedPointProperty Z ∨ HomeomorphismFixedPointProperty T) ∧
    (AbelianHomeomorphismGroup (End Z T) ↔
      AbelianHomeomorphismGroup Z ∧ AbelianHomeomorphismGroup T) ∧
    (TorsionHomeomorphismGroup (End Z T) ↔
      TorsionHomeomorphismGroup Z ∧ TorsionHomeomorphismGroup T) ∧
    (FiniteHomeomorphismGroup (End Z T) ↔
      FiniteHomeomorphismGroup Z ∧ FiniteHomeomorphismGroup T) :=
  ⟨homeoFixed_iff, abelian_iff, torsion_iff, finite_iff⟩

end TopologyByExample.ArtinianEnds.End

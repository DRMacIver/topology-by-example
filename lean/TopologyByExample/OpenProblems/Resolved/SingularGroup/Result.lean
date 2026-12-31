/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SingularGroup.Bound
import Mathlib.Data.ZMod.Basic
import Mathlib.SetTheory.Cardinal.Finsupp

/-!
# The algebraic conditions alone do not suffice at unrestricted size

The Boolean group of cardinality `ℶ_ω` satisfies `PS` by bounded exponent.
Each subgroup occurring in `CC` is trivial or the whole group. The
cardinality prevents a Hausdorff countably compact group topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Multiplicative

namespace TopologyByExample.OpenProblems.Resolved.SingularGroup

open scoped Cardinal
open Opit2Ch38To55

/-- Both algebraic conditions hold for any Boolean group of size at least
the continuum. -/
theorem boolean_conditions {G : Type} [CommGroup G] (h : ∀ x : G, x ^ 2 = 1) (hg : 𝔠 ≤ #G) :
    SatisfiesPS G ∧ SatisfiesCC G := by
  have alt (n : ℕ) : (∀ x : G, x ^ n = 1) ∨ (∀ x : G, x ^ n = x) := by
    rcases Nat.mod_two_eq_zero_or_one n with ht | ht
    · exact .inl fun x ↦ by rw [pow_eq_pow_mod n (h x), ht, pow_zero]
    · exact .inr fun x ↦ by rw [pow_eq_pow_mod n (h x), ht, pow_one]
  refine ⟨.inr ⟨2, by decide, h⟩, fun m n _ _ ↦ ?_⟩
  rcases alt m with h₁ | h₁
  · left
    refine (finite_singleton 1).subset ?_
    rintro x ⟨⟨y, rfl⟩, -⟩
    exact h₁ y
  rcases alt n with h₂ | h₂
  · right
    exact hg.trans (mk_le_of_injective (f := fun x : G ↦
      (⟨x, ⟨x, h₁ x⟩, h₂ x⟩ : {x : G // (∃ y, y ^ m = x) ∧ x ^ n = 1}))
      fun _ _ he ↦ congrArg Subtype.val he)
  · left
    exact (finite_singleton 1).subset fun x hx ↦ (h₂ x).symm.trans hx.2

/-- The unrestricted characterization in TBE-OP-0317 fails in ZFC. -/
theorem not_algebraic : ¬ DikranjanShakhmatovClassCIffPsAndCc := by
  let κ := beth Ordinal.omega0
  have hu : ℵ₀ < κ := by
    rw [← beth_zero]
    exact beth_lt_beth.mpr Ordinal.omega0_pos
  have hl : IsStrongLimit κ :=
    isStrongLimit_beth.mpr Ordinal.isSuccLimit_omega0.isSuccPrelimit
  have hω : κ.ord.cof = ℵ₀ :=
    (Ordinal.cof_map_of_isNormal (isNormal_ord.comp isNormal_beth)
      Ordinal.isSuccLimit_omega0).trans Ordinal.cof_omega0
  let I := κ.out
  have hi : #I = κ := mk_out _
  have : Infinite I := aleph0_le_mk_iff.mp (hu.le.trans_eq hi.symm)
  let G := Multiplicative (I →₀ ZMod 2)
  have he : #G = κ := by
    change #(I →₀ ZMod 2) = κ
    rw [mk_finsupp_of_infinite, hi]
    exact max_eq_left (mk_le_aleph0.trans hu.le)
  have h2 : ∀ x : G, x ^ 2 = 1 := by
    intro x
    apply toAdd.injective
    rw [toAdd_pow]
    exact ZModModule.char_nsmul_eq_zero 2 _
  have hg : 𝔠 ≤ #G := by
    rw [← two_power_aleph0, he]
    exact (hl.isStrongPrelimit hu).le
  intro h
  obtain ⟨t, ht, hT, hc⟩ := (h G).mpr (boolean_conditions h2 hg)
  exact obstruction (G := G) (hu.trans_eq he.symm) (he.symm ▸ hl) (by rw [he, hω])

end TopologyByExample.OpenProblems.Resolved.SingularGroup

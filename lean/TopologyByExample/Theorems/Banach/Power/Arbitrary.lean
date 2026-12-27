/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Power.Countable
public import TopologyByExample.Cardinals.PowerIndex

/-!
# Homeomorphism classification of arbitrary Banach powers

When the index or the dimension is infinite, bundle countably many
coordinates into one factor. The number of bundles, floored at the
countable cardinal, and their original factor density classify the
product. All powers have the product topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Cardinal TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals

universe u v w z

variable {I : Type u} {J : Type v} {E : Type w} {F : Type z}
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

theorem mk_prod_nat_eq_card (I : Type u) [Nonempty I] : #(I × ℕ) = card I := by
  rw [mk_prod, lift_uzero, mk_nat, lift_aleph0,
    mul_eq_max_of_aleph0_le_right (mk_ne_zero I) le_rfl, max_comm]
  rfl

theorem power_nat_bundles (I : Type u) [Infinite I] (E : Type*) [TopologicalSpace E] :
    Nonempty ((I → E) ≃ₜ (I → ℕ → E)) := by
  obtain ⟨e⟩ : Nonempty (I ≃ (I × ℕ)) := Cardinal.eq.mp
    ((card_eq_mk I).symm.trans (mk_prod_nat_eq_card I).symm)
  exact ⟨(Homeomorph.piCongrLeft (Y := fun _ ↦ E) e).trans Homeomorph.piCurry⟩

/-- Increasing the multiplicity of every coordinate to countably many
copies preserves a power with infinite index or infinite factor dimension. -/
theorem banach_bundle_power (h : Infinite I ∨ ¬ FiniteDimensional ℝ E) :
    Nonempty ((I → E) ≃ₜ (I × ℕ → ℕ → E)) := by
  rcases h with h | h
  · obtain ⟨e⟩ := power_nat_bundles I E
    exact ⟨e.trans (Homeomorph.piCurry.symm.trans (power_nat_bundles (I × ℕ) E).some)⟩
  let e := (banach_homeomorph_power h ℕ).some.symm
  exact ⟨(Homeomorph.piCongrRight fun _ ↦ e).trans
    (Homeomorph.piCurry.symm.trans (Homeomorph.piCongrRight fun _ ↦ e))⟩

/-- Classification of nontrivial Banach powers with infinite index
or infinite factor dimension. -/
theorem banach_power_homeomorph_iff [Nonempty I] [Nonempty J] [Nontrivial E] [Nontrivial F]
    (hi : Infinite I ∨ ¬ FiniteDimensional ℝ E) (hj : Infinite J ∨ ¬ FiniteDimensional ℝ F) :
    Nonempty ((I → E) ≃ₜ (J → F)) ↔
      lift.{v} (card I) = lift.{u} (card J) ∧
      lift.{z} (density E) = lift.{w} (density F) := by
  refine ⟨fun ⟨e⟩ ↦ ⟨lift_card_of_power_homeomorph e, lift_density_of_power_homeomorph e⟩, ?_⟩
  rintro ⟨h, hd⟩
  rw [← mk_prod_nat_eq_card, ← mk_prod_nat_eq_card] at h
  obtain ⟨e⟩ := lift_mk_eq'.mp h
  obtain ⟨g⟩ := banach_nat_power_iff.mpr hd
  exact ⟨(banach_bundle_power hi).some.trans (((Homeomorph.piCongrLeft
    (Y := fun _ ↦ ℕ → E) e).trans (Homeomorph.piCongrRight fun _ ↦ g)).trans
      (banach_bundle_power hj).some.symm)⟩

/-- For infinite powers of nonzero real Banach spaces, the two invariants
are the cardinality of the index and the density of the factor. -/
theorem banach_infinite_powers_iff [Infinite I] [Infinite J] [Nontrivial E] [Nontrivial F] :
    Nonempty ((I → E) ≃ₜ (J → F)) ↔
      Nonempty (I ≃ J) ∧ lift.{z} (density E) = lift.{w} (density F) := by
  rw [banach_power_homeomorph_iff (.inl inferInstance) (.inl inferInstance),
    card_eq_mk, card_eq_mk, lift_mk_eq']

end TopologyByExample.Banach

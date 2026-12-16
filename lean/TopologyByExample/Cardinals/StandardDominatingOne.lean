/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Spaces.OmegaOne

/-!
# Eventual domination at ω₁

Index any family of at most ℵ₁ functions by countable ordinals.
At each coordinate one can strictly exceed the values of the
functions indexed up to that coordinate. Hence no such family
dominates all functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter Order

/-- A family eventually dominates every map from ω₁ to itself. -/
def DominatesOne (F : Set (OmegaOne → OmegaOne)) : Prop :=
  ∀ g : OmegaOne → OmegaOne, ∃ f ∈ F, g ≤ᶠ[atTop] f

/-- The dominating number at ω₁, modulo bounded sets. -/
def dominatingOne : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ F, DominatesOne F ∧ #F = κ}

theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega (1 : Ordinal.{0})).ToType = ℵ₁
  rw [mk_toType, Ordinal.card_omega]

theorem DominatesOne.le {F : Set (OmegaOne → OmegaOne)} (h : DominatesOne F) :
    dominatingOne ≤ #F := csInf_le' ⟨F, h, rfl⟩

private theorem dominates_univ : DominatesOne Set.univ :=
  fun g ↦ ⟨g, mem_univ _, Eventually.of_forall fun _ ↦ le_rfl⟩

theorem exists_dominatingOne : ∃ F, DominatesOne F ∧ #F = dominatingOne := by
  change dominatingOne ∈ {κ : Cardinal.{0} | ∃ F, DominatesOne F ∧ #F = κ}
  exact csInf_mem ⟨_, Set.univ, dominates_univ, rfl⟩

theorem aleph_two_le_dominatingOne : aleph 2 ≤ dominatingOne := by
  rw [← one_add_one_eq_two, ← succ_aleph, Order.succ_le_iff]
  obtain ⟨F, hd, he⟩ := exists_dominatingOne
  by_contra! h
  obtain ⟨e⟩ : Nonempty (F ↪ OmegaOne) := (he.trans_le h).trans_eq mk_omegaOne.symm
  have hb (i : OmegaOne) : ∃ y, ∀ f : F, e f ≤ i → f.val i ≤ y := by
    have hc := ((OmegaOne.countable_Iic i).preimage e.injective).image fun f ↦ f.val i
    obtain ⟨y, hy⟩ := OmegaOne.bddAbove_of_countable hc
    exact ⟨y, fun f hf ↦ hy (mem_image_of_mem _ hf)⟩
  choose b hb using hb
  obtain ⟨f, hf, hle⟩ := hd (fun i ↦ succ (b i))
  obtain ⟨i, hi, hi'⟩ := (hle.and (eventually_ge_atTop (e ⟨f, hf⟩))).exists
  exact (lt_succ (b i)).not_ge (hi.trans (hb i ⟨f, hf⟩ hi'))

theorem dominatingOne_le_power_aleph_one : dominatingOne ≤ 2 ^ (ℵ₁ : Cardinal.{0}) := by
  refine dominates_univ.le.trans ?_
  rw [mk_univ, ← power_def, mk_omegaOne]
  calc
    (ℵ₁ : Cardinal.{0}) ^ ℵ₁ ≤ (2 ^ ℵ₁) ^ ℵ₁ := power_le_power_right (cantor _).le
    _ = 2 ^ ℵ₁ := by rw [← power_mul, mul_eq_self aleph0_lt_aleph_one.le]

theorem dominatingOne_le_power : dominatingOne ≤ 2 ^ (𝔠 : Cardinal.{0}) :=
  dominatingOne_le_power_aleph_one.trans (power_le_power_left two_ne_zero aleph_one_le_continuum)

end TopologyByExample.Cardinals.Standard

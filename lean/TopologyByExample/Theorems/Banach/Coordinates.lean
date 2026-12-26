/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.AndersonKadec
public import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# Countable products of separable real Banach spaces

Use finitely many real coordinates for each finite-dimensional factor and
a countable infinity of coordinates for each infinite-dimensional factor.
Zero factors cost no coordinates. This works for products of different
Banach spaces and for products indexed by types in arbitrary universes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Banach

/-- Topological real coordinates, recording when the coordinate set is
nonempty or infinite. No linearity is asserted in infinite dimension. -/
theorem exists_realCoordinates (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [SeparableSpace E] [CompleteSpace E] :
    ∃ J : Type, Countable J ∧ Nonempty (E ≃ₜ (J → ℝ)) ∧
      (Nontrivial E → Nonempty J) ∧ (¬ FiniteDimensional ℝ E → Infinite J) := by
  by_cases h : FiniteDimensional ℝ E
  · exact ⟨Fin (Module.finrank ℝ E), inferInstance,
      ⟨(Module.finBasis ℝ E).equivFun.toContinuousLinearEquiv.toHomeomorph⟩,
      fun _ ↦ ⟨⟨0, Module.finrank_pos⟩⟩, fun hn ↦ (hn h).elim⟩
  exact ⟨ℕ, inferInstance, homeomorph_realPower h, fun _ ↦ inferInstance, fun _ ↦ inferInstance⟩

/-- Currying the coordinates of a product whose factors have different
index sets. -/
def sigmaCoordinates {ι : Type*} (J : ι → Type*) (X : Type*) [TopologicalSpace X] :
    ((Σ i, J i) → X) ≃ₜ ((i : ι) → J i → X) where
  toFun f i j := f ⟨i, j⟩
  invFun g x := g x.1 x.2
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_pi fun i ↦ continuous_pi fun j ↦ continuous_apply (Sigma.mk i j)
  continuous_invFun := continuous_pi fun x ↦ (continuous_apply x.2).comp (continuous_apply x.1)

/-- A countable product of separable Banach spaces is a countable product
of real lines if one factor is infinite-dimensional, or if infinitely
many factors are nontrivial. -/
theorem homeomorph_realPower_pi {ι : Type*} [Countable ι] {E : ι → Type*}
    [∀ i, NormedAddCommGroup (E i)] [∀ i, NormedSpace ℝ (E i)]
    [∀ i, SeparableSpace (E i)] [∀ i, CompleteSpace (E i)]
    (h : (∃ i, ¬ FiniteDimensional ℝ (E i)) ∨ {i | Nontrivial (E i)}.Infinite) :
    Nonempty (((i : ι) → E i) ≃ₜ (ℕ → ℝ)) := by
  choose J hc he hn hi using fun i ↦ exists_realCoordinates (E i)
  have : Infinite (Σ i, J i) := by
    rcases h with ⟨i, hh⟩ | hs
    · have := hi i hh
      exact Infinite.of_injective (Sigma.mk i) sigma_mk_injective
    have : Infinite {i | Nontrivial (E i)} := hs.to_subtype
    exact Infinite.of_injective
      (fun i : {i | Nontrivial (E i)} ↦ (⟨i.val, (hn i.val i.property).some⟩ : Σ i, J i))
      (fun _ _ h ↦ Subtype.ext (congrArg Sigma.fst h))
  have : Countable (Σ i, J i) := inferInstance
  let e : (Σ i, J i) ≃ ℕ := Classical.choice nonempty_equiv_of_countable
  exact ⟨((Homeomorph.piCongrRight (fun i ↦ (he i).some)).trans
    (sigmaCoordinates J ℝ).symm).trans (Homeomorph.piCongrLeft (Y := fun _ ↦ ℝ) e)⟩

end TopologyByExample.Banach

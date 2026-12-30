/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Calculation
public import TopologyByExample.Theorems.HalfLineBridges.Rational

/-!
# Algebraic consequences of the bridge construction

One nonempty row suffices for infinitely many generators. This
obstructs finite generation in degree one with integral coefficients
and finite dimension over the rationals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)

variable [ContractibleSpace Y] [Nonempty I]

open Cardinal

/-- For countably many rows over a contractible locally path connected
space, both ranks are aleph zero. At least one row is required. -/
theorem countable_calculation [Countable I] [LocallyPathConnectedSpace Y] :
    #(I × ℕ) = ℵ₀ ∧
      (∀ y : D.Space, Nonempty (FundamentalGroup D.Space y ≃* FreeGroup (I × ℕ))) ∧
      Nonempty (SingularHomology ℤ D.Space 1 ≃ₗ[ℤ] ((I × ℕ) →₀ ℤ)) ∧
      (∀ (R : Type) [CommRing R] (n : ℕ), Subsingleton (SingularHomology R D.Space (n + 2))) ∧
      AsphericalSpace D.Space := by
  obtain ⟨hf, hi, hh, ha⟩ := D.calculation
  exact ⟨mk_eq_aleph0 _, hf, hi, hh, ha inferInstance⟩

theorem not_abelian : ¬ AbelianFundamentalGroupSpace D.Space := by
  apply D.from_cover
  intro _ _ C
  exact C.not_abelian

theorem not_fg : ¬ FinitelyGeneratedFundamentalGroupSpace D.Space := by
  apply D.from_cover
  intro _ _ C
  exact C.not_fg_pi

theorem not_fg_homology : ¬ FinitelyGeneratedHomologySpace D.Space := by
  apply D.from_cover
  intro _ _ C
  exact C.not_fg_homology

theorem not_trivial : ¬ TrivialFirstHomologySpace D.Space := by
  apply D.from_cover
  intro _ _ C
  exact C.not_trivial

theorem not_euler : ¬ EulerCharacteristicZeroSpace D.Space := by
  obtain ⟨e⟩ := D.calculation.2.1
  exact HalfLineBridges.not_euler 0 e

end Rows

end TopologyByExample.LineBridges

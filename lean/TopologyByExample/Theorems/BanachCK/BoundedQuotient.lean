/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.StoneCech
public import TopologyByExample.Theorems.BanachCK.SeparableQuotient
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Analysis.Normed.Lp.LpEquiv
import TopologyByExample.Theorems.BanachCK.TensorDense

/-!
# Separable quotients of bounded continuous functions

Restriction from the Stone–Čech compactification transfers the quotient
results to bounded continuous functions on arbitrary infinite Tychonoff
spaces. A dense map into a cube suffices for a Hilbert space quotient.
This applies in particular to bounded families on any infinite index set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set TopologicalSpace
open scoped BoundedContinuousFunction lp ENNReal

namespace TopologyByExample.BanachCK

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E]
  {X : Type*} [TopologicalSpace X]

/-- The real functions on the Stone–Čech compactification are a quotient
of the bounded vector-valued functions on the original space. -/
theorem exists_scalar_stoneCech_quotient : ∃ q : (X →ᵇ E) →L[ℝ] C(StoneCech X, ℝ),
    Surjective q := by
  obtain ⟨v, u, -, -, h⟩ := C0.exists_scalar_copy E
  let p := u.compLeftContinuousBounded X
  have hp : Surjective p := by
    intro f
    refine ⟨f • BoundedContinuousFunction.const X v, BoundedContinuousFunction.ext fun x ↦ ?_⟩
    change u (f x • v) = f x
    rw [map_smul, h, smul_eq_mul, mul_one]
  let e := (stoneCechEquiv (𝕜 := ℝ) (X := X) (E := ℝ)).symm
  exact ⟨e.toLinearIsometry.toContinuousLinearMap.comp p, e.surjective.comp hp⟩

/-- A dense map to a cube gives a quotient onto the corresponding
square-summable families. -/
theorem exists_l2_quotient_of_dense_cube {ι : Type*} {p : X → ι → unitInterval}
    (hp : Continuous p) (hd : DenseRange p) :
    ∃ q : (X →ᵇ E) →L[ℝ] ℓ²(ι, ℝ), Surjective q := by
  have hs : Surjective (stoneCechExtend hp) := by
    intro y
    apply closure_minimal _ (isCompact_range (continuous_stoneCechExtend hp)).isClosed (hd y)
    rintro _ ⟨x, rfl⟩
    exact ⟨stoneCechUnit x, stoneCechExtend_stoneCechUnit hp x⟩
  obtain ⟨q, hq, -⟩ := exists_l2_quotient_of_cube (continuous_stoneCechExtend hp) hs
  obtain ⟨r, hr⟩ := exists_scalar_stoneCech_quotient (X := X) E
  exact ⟨q.comp r, hq.comp hr⟩

/-- Bounded families indexed by any infinite set admit an ℓ² quotient. -/
theorem exists_l2_quotient_lInfty (I : Type*) [Infinite I] :
    ∃ q : ℓ^∞(I, E) →L[ℝ] ℓ²(ℕ, ℝ), Surjective q := by
  let : TopologicalSpace I := ⊥
  have : DiscreteTopology I := ⟨rfl⟩
  let j := Infinite.natEmbedding I
  let d := denseSeq (ℕ → unitInterval)
  have hd : DenseRange (d ∘ invFun j) := by
    refine (denseRange_denseSeq _).mono ?_
    rintro _ ⟨n, rfl⟩
    exact ⟨j n, congrArg d (leftInverse_invFun j.injective n)⟩
  obtain ⟨q, hq⟩ := exists_l2_quotient_of_dense_cube E continuous_of_discreteTopology hd
  let e := lpBCFₗᵢ (α := I) E ℝ
  exact ⟨q.comp e.toLinearIsometry.toContinuousLinearMap, hq.comp e.surjective⟩

variable (X) [CompleteSpace E]

/-- Infinitely many points in the Stone–Čech compactification suffice. -/
theorem hasSeparableQuotient_bounded_of_infinite_stoneCech [Infinite (StoneCech X)] :
    Banach.HasSeparableQuotient (X →ᵇ E) := by
  obtain ⟨q, hq⟩ := exists_scalar_stoneCech_quotient (X := X) E
  exact (hasSeparableQuotient (StoneCech X) ℝ).of_surjective q hq

/-- Bounded continuous functions on an infinite Tychonoff space have
an infinite-dimensional separable quotient. -/
theorem hasSeparableQuotient_bounded [Infinite X] [T35Space X] :
    Banach.HasSeparableQuotient (X →ᵇ E) := by
  have : Infinite (StoneCech X) := Infinite.of_injective _ injective_stoneCechUnit_of_t35Space
  exact hasSeparableQuotient_bounded_of_infinite_stoneCech E X

end TopologyByExample.BanachCK

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Asplund.Transfer
public import TopologyByExample.Theorems.BanachCK.StoneCechScattered
public import TopologyByExample.Theorems.BanachCK.Asplund
import TopologyByExample.Theorems.BanachCK.TensorDense

/-!
# Asplundness for bounded continuous functions

For nonempty X and nonzero real Banach E, the bounded continuous
functions form an Asplund space precisely when E is Asplund and the
Stone–Čech compactification of X is scattered.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function
open scoped BoundedContinuousFunction

namespace TopologyByExample.Banach

open BanachCK

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- If the bounded continuous functions are Asplund then the Stone–Čech
compactification is scattered. -/
theorem IsAsplund.scatteredSpace_stoneCech [Nontrivial E] (h : IsAsplund (X →ᵇ E)) :
    ScatteredSpace (StoneCech X) := by
  obtain ⟨v, u, -, -, hv⟩ := C0.exists_scalar_copy E
  let i := ((ContinuousLinearMap.id ℝ ℝ).smulRight v).compLeftContinuousBounded X
  let p := u.compLeftContinuousBounded X
  have hp : LeftInverse p i := by
    intro f
    refine BoundedContinuousFunction.ext fun x ↦ ?_
    change u (f x • v) = f x
    rw [map_smul, hv, smul_eq_mul, mul_one]
  have hs := h.of_isEmbedding
    (i := i) (hp.isEmbedding p.continuous i.continuous)
  exact (hs.of_equiv stoneCechEquiv.toContinuousLinearEquiv).scatteredSpace

variable [CompleteSpace E]

/-- With scattered compactification and Asplund coefficients, the bounded
continuous functions form an Asplund space. -/
theorem IsAsplund.boundedContinuousFunction [ScatteredSpace (StoneCech X)] (h : IsAsplund E) :
    IsAsplund (X →ᵇ E) :=
  h.continuousMap.of_equiv stoneCechEquivOfScattered.symm.toContinuousLinearEquiv

/-- The vector-valued Asplund criterion for bounded continuous functions. -/
theorem isAsplund_boundedContinuousFunction_iff [Nonempty X] [Nontrivial E] :
    IsAsplund (X →ᵇ E) ↔ ScatteredSpace (StoneCech X) ∧ IsAsplund E := by
  refine ⟨fun h ↦ ?_, fun ⟨_, h⟩ ↦ h.boundedContinuousFunction⟩
  have : ScatteredSpace (StoneCech X) := h.scatteredSpace_stoneCech
  have : Nonempty (StoneCech X) := Nonempty.map stoneCechUnit ‹Nonempty X›
  exact isAsplund_continuousMap_iff.mp
    (h.of_equiv stoneCechEquivOfScattered.toContinuousLinearEquiv)

/-- The scalar Asplund criterion for bounded continuous functions. -/
theorem isAsplund_boundedContinuousFunction_real_iff :
    IsAsplund (X →ᵇ ℝ) ↔ ScatteredSpace (StoneCech X) :=
  ⟨IsAsplund.scatteredSpace_stoneCech,
    fun _ ↦ (isAsplund_of_separableDual ℝ).boundedContinuousFunction⟩

end TopologyByExample.Banach

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Quotient
public import TopologyByExample.Theorems.Banach.SeparableQuotient
import TopologyByExample.Theorems.Banach.Sequence.Separable
import TopologyByExample.Theorems.Banach.HalfSpace.SquarePair
import TopologyByExample.Theorems.BanachCK.PsiSeparable

/-!
# Infinite-dimensional separable quotients of continuous function spaces

Real Banach-valued functions on an infinite compact Hausdorff space,
or functions vanishing at infinity on an infinite locally compact
Hausdorff space, admit an infinite-dimensional separable Banach quotient
whenever the value space is nonzero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function TopologicalSpace
open scoped lp ZeroAtInfty

namespace TopologyByExample.BanachCK

open Banach

variable (X E : Type*) [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [CompleteSpace E]

/-- A separable quotient of the value space pulls back by evaluation
at one point of a nonempty compactum. -/
theorem hasSeparableQuotient_of_values [CompactSpace X] [Nonempty X]
    (h : HasSeparableQuotient E) : HasSeparableQuotient C(X, E) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact h.of_surjective (ContinuousMap.evalCLM ℝ x) fun y ↦ ⟨ContinuousMap.const X y, rfl⟩

variable [T2Space X] [Infinite X] [Nontrivial E]

/-- Separable quotients for Banach-valued functions vanishing at infinity. -/
theorem C0.hasSeparableQuotient [WeaklyLocallyCompactSpace X] :
    HasSeparableQuotient C₀(X, E) := by
  rcases C0.exists_c0_or_l2_quotient E X with ⟨q, hq⟩ | ⟨q, hq⟩
  · have : SeparableSpace C₀(ℕ, ℝ) := C0.separableSpace_of_countable
    exact hasSeparableQuotient_of_surjective q hq (infiniteDimensional_c0 ℝ)
  · have : SeparableSpace ℓ²(ℕ, ℝ) := separableSpace_lp (p := 2) (by norm_num)
    exact hasSeparableQuotient_of_surjective q hq infiniteDimensional_lp

/-- Separable quotients for Banach-valued continuous functions on compacta. -/
theorem hasSeparableQuotient [CompactSpace X] : HasSeparableQuotient C(X, E) :=
  let e := vectorCompactEquivZeroAtInfty (K := X) E
  (C0.hasSeparableQuotient X E).of_surjective e.toLinearIsometry.toContinuousLinearMap e.surjective

end TopologyByExample.BanachCK

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.ClosureOrdinals

/-!
# Reaching sets of stages

A set of stages is reaching if, for every definable closure test, it contains a closed
stage of uncountable cofinality. The whole length of the iteration is reaching.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample

open Forcing Forcing.TransitiveModel Forcing.MillerReflect

namespace TrivialAutomorphisms

/-- A closure test on `ω₂` is a definable relation which is monotone in the second place and has
large witnesses. -/
structure ClosureTest (M : Set ZFSet.{u}) [TransitiveModel M]
    (P : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The test is definable. -/
  definable : Definable2 M P
  /-- Each ordinal is tested positively by a larger one. -/
  cofinal : ∀ x ∈ aleph2In M, ∃ y ∈ aleph2In M, x ∈ y ∧ P x y
  /-- Larger ordinals test positively. -/
  mono : ∀ x ∈ aleph2In M, ∀ y ∈ aleph2In M, ∀ z ∈ aleph2In M, y ∈ z → P x y → P x z

/-- The ordinal `α` is a limit of ordinals which `α` tests positively. -/
@[expose] def ClosedFor (P : ZFSet.{u} → ZFSet.{u} → Prop) (α : ZFSet.{u}) : Prop :=
  ∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ P γ α

end TrivialAutomorphisms

namespace TrivialGluing

open TrivialAutomorphisms

/-- For each closure test some closed stage of uncountable cofinality belongs to `T`. -/
@[expose] def Reaching (N : Set ZFSet.{u}) [TransitiveModel N] (T : ZFSet.{u}) : Prop :=
  ∀ P, ClosureTest N P → ∃ α ∈ aleph2In N, α ∈ T ∧ CountablyBounded N α ∧ ClosedFor P α

/-- All stages together form a reaching set. -/
theorem reaching_aleph2 {N : Set ZFSet.{u}} [TransitiveModel N] :
    Reaching N (aleph2In N) := fun _ hP ↦
  let ⟨α, h1, h2⟩ := exists_closure aleph2In_mem (isRegularCardinalIn_alephNatIn 1).1
    aleph1In_mem_aleph2In hP.definable hP.cofinal hP.mono
  ⟨α, h1, h1, h2⟩

end TrivialGluing

end TopologyByExample

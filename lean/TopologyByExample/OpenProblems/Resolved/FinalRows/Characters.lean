/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Orders
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Algebra.BigOperators.Finsupp.Basic
public import Mathlib.Topology.Instances.AddCircle.Real

/-!
# Simultaneous characters on direct sums

The two conditions on a homomorphism separate the realization of countable
projections from density on the remaining coordinates. A regular sequence
may have infinite order, represented by the exponent zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.FinalRows

variable {G : Type} [AddCommGroup G]

/-- Each countable projection realizes every prescribed tuple of values
annihilated by the exponent, by a point killed by the same exponent. -/
def Rich (χ : G →+ (OmegaOne → UnitAddCircle)) : Prop :=
  ∀ {m : ℕ} (s : ℕ → G), MixedGroups.Regular m s →
    ∀ J : Set OmegaOne, J.Countable → ∀ t : OmegaOne → UnitAddCircle,
      (∀ i, m • t i = 0) → ∃ x : G, m • x = 0 ∧ ∀ i ∈ J, χ x i = t i

/-- Off a countable set of coordinates, a regular sequence visits each
finite box about values of the appropriate exponent infinitely often. -/
def DenseTails (χ : G →+ (OmegaOne → UnitAddCircle)) : Prop :=
  ∀ {m : ℕ} (s : ℕ → G), MixedGroups.Regular m s →
    ∃ J : Set OmegaOne, J.Countable ∧ ∀ F : Finset OmegaOne, (∀ i ∈ F, i ∉ J) →
      ∀ t : OmegaOne → UnitAddCircle, (∀ i, m • t i = 0) →
        ∀ U : OmegaOne → Set UnitAddCircle, (∀ i, U i ∈ 𝓝 (t i)) →
          ∃ᶠ n in atTop, ∀ i ∈ F, χ (s n) i ∈ U i

/-- Every nonempty open set meets all but finitely many terms. -/
def Robust {I : Type} (U : ℕ → Set (I → ℕ → Bool)) : Prop :=
  ∀ V : Set (I → ℕ → Bool), IsOpen V → V.Nonempty → ∀ᶠ n in atTop, (V ∩ U n).Nonempty

/-- A Cantor parametrization of the characters, with eventual accessibility
of each neighbourhood along regular sequences in arbitrary direct sums. -/
structure Characters (A : Type) [AddCommGroup A] where
  /-- Character chosen by a binary sequence. -/
  map : (ℕ → Bool) → A →+ UnitAddCircle
  continuous : ∀ a, Continuous fun t ↦ map t a
  onto : ∀ ψ : A →+ UnitAddCircle, ∃ t, map t = ψ
  robust : ∀ {I : Type} {m : ℕ} (s : ℕ → (I →₀ A)), MixedGroups.Regular m s →
    ∀ t : UnitAddCircle, m • t = 0 → ∀ U ∈ 𝓝 t,
      Robust (fun n ↦ {x | (Finsupp.liftAddHom fun i ↦ map (x i)) (s n) ∈ U})

/-- Designated generators occur in the embedded group at every required order. -/
def Supported {I A : Type} [AddCommGroup A] (e : G →+ (I →₀ A)) (a : ℕ → A)
    (label : ℕ × OmegaOne ↪ I) : Prop :=
  ∀ {m : ℕ} (s : ℕ → G), MixedGroups.Regular m s → ∀ α : OmegaOne,
    ∃ x, e x = Finsupp.single (label (m, α)) (a m)

end TopologyByExample.OpenProblems.Resolved.FinalRows

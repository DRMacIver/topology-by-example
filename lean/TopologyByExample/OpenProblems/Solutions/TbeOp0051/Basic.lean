/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Wallace.TriangularPreprocess
public import Mathlib.Topology.Instances.AddCircle.Defs
public import Mathlib.Order.WellFoundedSet

/-!
# Tomita's free abelian group with non-countably-compact square: common definitions

This file fixes the index types and the predicates shared by the files of this directory, which
formalize the case `M = 1` of Theorem 10 of A. H. Tomita, *A van Douwen-like ZFC theorem for small
powers of countably compact groups without non-trivial convergent sequences*, Topology Appl. 259
(2019) 347–364 (arXiv:1909.03357).

* `Kap` is a well-ordered type whose order type is the initial ordinal of the continuum.
* `Idx = (Fin 2 ×ₗ ℕ) ⊕ Kap`, well-ordered lexicographically (all elements `badIdx p` first),
  indexes the free generators. The generators `bad n i = single (badIdx (n, i)) 1` carry the two
  sequences whose pair will have no cluster point; the generators `genIdx α` serve as cluster
  points of injective sequences.
* `supported I` is the subgroup of finitely supported functions with support in `I`.
* `TestEmbedding P` packages an injective homomorphism of the free group into a topological group
  `P` together with continuous characters `χ D : P → ℝ/ℤ`, one for each `D : Fin 2 × ℕ → ℝ/ℤ`,
  that take the value `D (n, i)` on the image of `bad n i`.
* `badUltrafilters E I` is the set of free ultrafilters `U` along which both sequences
  `e (bad 0 i)` and `e (bad 1 i)` converge to images of elements `ℓ₀, ℓ₁` of the free group, some
  nonzero integer combination of which lies in `supported I`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology
open scoped Cardinal

namespace TopologyByExample.Tomita

noncomputable section

/-- A well-ordered type of order type the initial ordinal of the continuum. -/
abbrev Kap : Type := TopologyByExample.Wallace.TriangularPreprocess.ContinuumIndex

/-- The index type of the free generators, ordered lexicographically. -/
abbrev Idx : Type := Lex ((Fin 2 ×ₗ ℕ) ⊕ Kap)

/-- The index of the `i`-th term of the `n`-th bad sequence. -/
def badIdx (p : Fin 2 × ℕ) : Idx := toLex (Sum.inl (toLex p))

/-- The index of the generator attached to `α : Kap`. -/
def genIdx (α : Kap) : Idx := toLex (Sum.inr α)

/-- The free abelian group on `Idx`. -/
abbrev Free : Type := Idx →₀ ℤ

/-- Injective sequences in the free group. -/
abbrev Seq : Type := {h : ℕ → Free // Function.Injective h}

/-- The `i`-th term of the `n`-th bad sequence. -/
def bad (n : Fin 2) (i : ℕ) : Free := Finsupp.single (badIdx (n, i)) 1

/-- The subgroup of elements of the free group supported in `I`. -/
def supported (I : Set Idx) : AddSubgroup Free :=
  (Finsupp.supported ℤ ℤ I).toAddSubgroup

theorem mem_supported {I : Set Idx} {v : Free} : v ∈ supported I ↔ ↑v.support ⊆ I :=
  Finsupp.mem_supported ℤ v

/-- The parameters of the test characters. -/
abbrev Dir : Type := Fin 2 × ℕ → UnitAddCircle

/-- An injective homomorphism of the free group into a topological group `P`, together with a
continuous character `χ D` for each `D : Dir` taking the value `D (n, i)` at `e (bad n i)`. -/
structure TestEmbedding (P : Type) [AddCommGroup P] [TopologicalSpace P] where
  /-- The embedding of the free group. -/
  e : Free →+ P
  e_injective : Function.Injective e
  /-- The test characters. -/
  χ : Dir → P →+ UnitAddCircle
  χ_continuous : ∀ D, Continuous (χ D)
  χ_bad : ∀ D n i, χ D (e (bad n i)) = D (n, i)

variable {P : Type} [AddCommGroup P] [TopologicalSpace P]

/-- `ℓ` is the `U`-limit (through `e`) of the combination `r 0 • bad 0 i + r 1 • bad 1 i`. -/
def IsComboLimit (E : TestEmbedding P) (U : Ultrafilter ℕ) (r : Fin 2 → ℤ) (ℓ : Free) : Prop :=
  Tendsto (fun i => E.e (r 0 • bad 0 i + r 1 • bad 1 i)) (U : Filter ℕ) (𝓝 (E.e ℓ))

/-- The free ultrafilters along which both bad sequences converge (through `e`) to images of
`ℓ₀, ℓ₁`, some nonzero combination of which is supported in `I`. -/
def badUltrafilters (E : TestEmbedding P) (I : Set Idx) : Set (Ultrafilter ℕ) :=
  {U | (U : Filter ℕ) ≤ cofinite ∧ ∃ ℓ₀ ℓ₁ : Free,
    Tendsto (fun i => E.e (bad 0 i)) (U : Filter ℕ) (𝓝 (E.e ℓ₀)) ∧
    Tendsto (fun i => E.e (bad 1 i)) (U : Filter ℕ) (𝓝 (E.e ℓ₁)) ∧
    ∃ r : Fin 2 → ℤ, r ≠ 0 ∧ r 0 • ℓ₀ + r 1 • ℓ₁ ∈ supported I}

end

end TopologyByExample.Tomita

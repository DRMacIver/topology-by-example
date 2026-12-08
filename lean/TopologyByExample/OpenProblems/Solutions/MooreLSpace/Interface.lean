/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Sort
public import Mathlib.LinearAlgebra.LinearIndependent.Defs
public import Mathlib.Topology.Instances.AddCircle.Real
public import TopologyByExample.Spaces.OmegaOne

/-!
# Moore's L-space: the shared interface

Moore's ZFC L-space is a regular, hereditarily Lindelöf, non-separable topology on the countable
ordinals `Ω = ω₁`, pulled back from a power of the circle along the map sending `β` to the point
`α ↦ (c α β + 1) • z α` (for `α < β`), where `z` is a `ℤ`-independent family in the circle and `c`
is Moore's oscillation colouring. This file fixes the definitions shared by the parts of the
proof.

## Main definitions

* `oscList s t l`: the number of consecutive pairs `x, y` of the list `l` with `s x ≤ t x` and
  `t y < s y`.
* `osc e L α β`: Moore's oscillation of `e α` over `e β` along the lower trace `L α β`.
* `CoherentFTO e`: `e` is a coherent sequence of finite-to-one functions.
* `LowerTraceAxioms L`: the properties of the lower trace of walks used by the oscillation
  theorem.
* `OscHypothesis c`: the conclusion of the oscillation theorem used to build the space.
* `UniformKronecker`: a uniform form of Kronecker's theorem on the torus.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-- The countable ordinals. -/
abbrev Ω := TopologyByExample.OmegaOne

/-- Oscillation count of `s` over `t` along a list (intended: an ascending list of ordinals):
the number of consecutive pairs `x, y` with `s x ≤ t x` and `t y < s y`. -/
def oscList (s t : Ω → ℕ) : List Ω → ℕ
  | x :: y :: rest => (if s x ≤ t x ∧ t y < s y then 1 else 0) + oscList s t (y :: rest)
  | _ => 0

/-- Moore's `osc(α, β)`: oscillations of `e α` over `e β` along the lower trace `L α β`, listed
in increasing order. -/
noncomputable def osc (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (α β : Ω) : ℕ :=
  oscList (e α) (e β) ((L α β).sort (· ≤ ·))

/-- A coherent sequence of finite-to-one functions (`e a` read on `Iio a`): each `e a` takes each
value only finitely often below `a`, and `e a`, `e μ` differ at only finitely many points below
`μ < a`. -/
structure CoherentFTO (e : Ω → Ω → ℕ) : Prop where
  finite_le : ∀ a n, {γ | γ < a ∧ e a γ ≤ n}.Finite
  finite_ne : ∀ a μ, μ < a → {γ | γ < μ ∧ e a γ ≠ e μ γ}.Finite

/-- The properties of the lower trace `L α β` (for `α ≤ β`) that the oscillation theorem uses:
it is empty on the diagonal, lies below `α` (for `⊥ < α`), is nonempty for `⊥ < α < β`,
concatenates along `α ≤ β ≤ γ` when the pieces are separated (Moore's Fact 1), and at a limit
`δ` the traces `L ξ δ` for `ξ` close to `δ` lie above any given `γ₀ < δ` (Moore's Fact 2). -/
structure LowerTraceAxioms (L : Ω → Ω → Finset Ω) : Prop where
  self : ∀ α, L α α = ∅
  lt : ∀ α β, ⊥ < α → ∀ ξ ∈ L α β, ξ < α
  nonempty : ∀ α β, ⊥ < α → α < β → (L α β).Nonempty
  concat : ∀ α β γ, α ≤ β → β ≤ γ → (∀ x ∈ L β γ, ∀ y ∈ L α β, x < y) →
    L α γ = L α β ∪ L β γ
  limit : ∀ δ, IsSuccLimit δ → ∀ γ₀ < δ, ∃ γ < δ, ∀ ξ, γ < ξ → ξ < δ → ∀ x ∈ L ξ δ, γ₀ < x

/-- The conclusion of the oscillation theorem used to build the space (Moore's Lemma 4.1, case
`l = 1`, conclusions (1)–(2), with families given as unbounded sets of `k`-tuples): for unbounded
families `A` of `k`-tuples and `B` of ordinals and every `n`, some `a ∈ A` lies below `n + 1`
members `b m` of `B` along which every `c (a i) (b m)` increases by exactly one at each step. -/
def OscHypothesis (c : Ω → Ω → ℕ) : Prop :=
  ∀ (k : ℕ) (A : Set (Fin k → Ω)) (B : Set Ω),
    (∀ γ, ∃ a ∈ A, ∀ i, γ < a i) → (∀ γ, ∃ b ∈ B, γ < b) →
    ∀ n : ℕ, ∃ a ∈ A, ∃ b : Fin (n + 1) → Ω, (∀ m, b m ∈ B) ∧ (∀ i m, a i < b m) ∧
      ∀ i m, c (a i) (b m) = c (a i) (b 0) + (m : ℕ)

/-- Uniform Kronecker theorem: for a `ℤ`-independent point `z` of the torus and a nonempty open
set `U`, a bounded number of steps along the orbit of `z` from any starting point `u` reaches
`U`. -/
def UniformKronecker : Prop :=
  ∀ (k : ℕ) (z : Fin k → UnitAddCircle), LinearIndependent ℤ z →
    ∀ U : Set (Fin k → UnitAddCircle), IsOpen U → U.Nonempty →
      ∃ N : ℕ, ∀ u : Fin k → UnitAddCircle, ∃ m ≤ N, u + m • z ∈ U

end TopologyByExample.OpenProblems.Solutions.MooreLSpace

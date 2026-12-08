/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.AddCircle.Real
public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.HereditarilyLindelof
public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.Interface

/-!
# Moore's L-space from a colouring

Given a family `z : Ω → UnitAddCircle` and a colouring `c : Ω → Ω → ℕ`, the space
`MooreSpace z c` is the set of countable ordinals with the topology induced by the map sending
`β` to the point `α ↦ (c α β + 1) • z α` (for `α < β`, and `0` otherwise) of the circle power
`Ω → UnitAddCircle`. It is regular, as a subspace of a regular space. If no `z α` has finite
order it is not separable: a countable set lies below some `δ`, and the open set of points with
nonzero coordinate `δ` misses it but contains `δ + 1`. If `z` is `ℤ`-independent, `c` satisfies
`OscHypothesis` and the uniform Kronecker theorem holds, it is hereditarily Lindelöf.

## Main results

* `not_separableSpace`: the space is not separable.
* `hereditarilyLindelofSpace`: the space is hereditarily Lindelöf.
* `perfectlyNormal_not_separable_lindelof`: the space is perfectly normal, not separable and
  Lindelöf.

## Proof of hereditary Lindelöfness

Suppose there is an uncountable right-separated sequence `β ξ ∈ U ξ`. Shrink each `U ξ` to a
basic neighbourhood depending on finitely many coordinates, apply the Δ-system lemma and
pigeonhole arguments to make the patterns uniform, and let `a ξ` enumerate the coordinates
outside the root. Kronecker's theorem for `z ∘ a ξ` gives a bound `N ξ`, made constant by a
further pigeonhole. Thinning makes `β η < min (a ξ)` for `η < ξ`. `OscHypothesis` then gives
`a ξ` and `n + 1` points `β η_m` above it along which the coordinates `(c (a ξ i) (β η_m) + 1) •
z (a ξ i)` move along an orbit of `z ∘ a ξ`, so one of them lies in `U ξ` with `ξ < η_m`,
contradicting right-separation.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Order

namespace TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-- Each member of a `ℤ`-independent family in the circle has infinite order. -/
theorem nsmul_ne_zero_of_linearIndependent {ι : Type*} {z : ι → UnitAddCircle}
    (hz : LinearIndependent ℤ z) (α : ι) {n : ℕ} (hn : n ≠ 0) : n • z α ≠ 0 := by
  intro h
  have := linearIndependent_iff'.mp hz {α} (fun _ ↦ (n : ℤ)) (by simpa [natCast_zsmul] using h)
    α (Finset.mem_singleton_self α)
  exact hn (by exact_mod_cast this)

/-- Pigeonhole for unbounded sets. -/
theorem exists_not_bddAbove_fiber {ι : Type*} [Countable ι] {S : Set Ω} (hS : ¬BddAbove S)
    (f : Ω → ι) : ∃ i, ¬BddAbove (S ∩ f ⁻¹' {i}) :=
  sorry

/-- Indexed Δ-system lemma, for an injectively indexed unbounded family of finite sets. -/
theorem exists_indexed_deltaSystem {S : Set Ω} (hS : ¬BddAbove S) (f : Ω → Finset Ω)
    (hf : InjOn f S) :
    ∃ S' ⊆ S, ¬BddAbove S' ∧ ∃ R : Finset Ω, ∀ ξ ∈ S', ∀ η ∈ S', ξ ≠ η → f ξ ∩ f η = R :=
  sorry

/-- An unbounded set splits into two disjoint unbounded sets. -/
theorem exists_split {S : Set Ω} (hS : ¬BddAbove S) :
    ∃ S₁ ⊆ S, ∃ S₂ ⊆ S, Disjoint S₁ S₂ ∧ ¬BddAbove S₁ ∧ ¬BddAbove S₂ :=
  sorry

/-- Thinning: `η < ξ` in the result implies `g η < h ξ`, when `h` has countable sublevels. -/
theorem exists_thin {S : Set Ω} (hS : ¬BddAbove S) (g h : Ω → Ω)
    (hh : ∀ γ, {ξ | h ξ < γ}.Countable) :
    ∃ S' ⊆ S, ¬BddAbove S' ∧ ∀ η ∈ S', ∀ ξ ∈ S', η < ξ → g η < h ξ :=
  sorry

/-- Basic neighbourhoods in the circle power: finitely many coordinates, each in a member of a
fixed countable basis of the circle. -/
theorem exists_basic_nhds {x : Ω → UnitAddCircle} {U : Set (Ω → UnitAddCircle)} (hU : IsOpen U)
    (hx : x ∈ U) :
    ∃ (F : Finset Ω) (V : Ω → Set UnitAddCircle),
      (∀ α ∈ F, V α ∈ countableBasis UnitAddCircle ∧ x α ∈ V α) ∧
      {y | ∀ α ∈ F, y α ∈ V α} ⊆ U :=
  sorry

variable (z : Ω → UnitAddCircle) (c : Ω → Ω → ℕ)

/-- The point of the circle power attached to `β`: `(c α β + 1) • z α` below `β`, `0` above. -/
noncomputable def point (β : Ω) : Ω → UnitAddCircle :=
  fun α ↦ if α < β then (c α β + 1) • z α else 0

/-- Moore's L-space: the countable ordinals with the topology pulled back from `point`
(a one-field structure, so that the order topology of `Ω` does not leak through). -/
structure MooreSpace (_z : Ω → UnitAddCircle) (_c : Ω → Ω → ℕ) : Type where
  /-- The underlying countable ordinal. -/
  toΩ : Ω

/-- The embedding into the circle power. -/
noncomputable def embed : MooreSpace z c → Ω → UnitAddCircle := fun x ↦ point z c x.toΩ

/-- The topology induced from the circle power. -/
noncomputable instance : TopologicalSpace (MooreSpace z c) :=
  TopologicalSpace.induced (embed z c) inferInstance

/-- The embedding into the circle power is inducing. -/
theorem isInducing_embed : IsInducing (embed z c) := ⟨rfl⟩

/-- The space is regular, as a subspace of a regular space. -/
instance : RegularSpace (MooreSpace z c) := (isInducing_embed z c).regularSpace

/-- Non-separability: a countable set lies below some `δ`, and `{x | x δ ≠ 0}` misses it. -/
theorem not_separableSpace (hz : ∀ α, ∀ n : ℕ, n ≠ 0 → n • z α ≠ 0) :
    ¬SeparableSpace (MooreSpace z c) :=
  sorry

/-- Hereditary Lindelöfness from the oscillation hypothesis and the uniform Kronecker theorem. -/
theorem hereditarilyLindelofSpace (hz : LinearIndependent ℤ z) (hc : OscHypothesis c)
    (hK : UniformKronecker) : HereditarilyLindelofSpace (MooreSpace z c) :=
  sorry

/-- The space is perfectly normal, not separable and Lindelöf. -/
theorem perfectlyNormal_not_separable_lindelof (hz : LinearIndependent ℤ z)
    (hc : OscHypothesis c) (hK : UniformKronecker) :
    PerfectlyNormalSpace (MooreSpace z c) ∧ ¬SeparableSpace (MooreSpace z c) ∧
      LindelofSpace (MooreSpace z c) :=
  have := hereditarilyLindelofSpace z c hz hc hK
  perfectlyNormalSpace_and_not_separableSpace_and_lindelofSpace
    (not_separableSpace z c fun α _ hn ↦ nsmul_ne_zero_of_linearIndependent hz α hn)

/-- Existence of a perfectly normal, non-separable Lindelöf space, from the hypotheses. -/
theorem exists_perfectlyNormalSpace_not_separableSpace_lindelofSpace_of
    (hz : LinearIndependent ℤ z) (hc : OscHypothesis c) (hK : UniformKronecker) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      PerfectlyNormalSpace X ∧ ¬SeparableSpace X ∧ LindelofSpace X :=
  ⟨MooreSpace z c, inferInstance, perfectlyNormal_not_separable_lindelof z c hz hc hK⟩

end TopologyByExample.OpenProblems.Solutions.MooreLSpace

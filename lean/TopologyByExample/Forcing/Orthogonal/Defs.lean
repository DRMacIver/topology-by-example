/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Combinatorics.Often

/-!
# Weak separation of orthogonal families in a transitive model

The rows of a relation on `ω₁ × ω` form a family of subsets of the natural numbers. We ask for
a set almost disjoint from all the specified rows which meets each infinite row orthogonal to
those rows infinitely often.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open Hechler

/-- `H` is almost disjoint from the rows of `B` indexed by `d` and meets every infinite row
orthogonal to them infinitely often. -/
@[expose] def WeaklySeparates (o B d H : ZFSet.{u}) : Prop :=
  (∀ i ∈ d, ¬ Often fun k ↦ k ∈ H ∧ ZFSet.pair i k ∈ B) ∧
  ∀ i ∈ o, Often (fun k ↦ ZFSet.pair i k ∈ B) →
    (∀ j ∈ d, ¬ Often fun k ↦ ZFSet.pair i k ∈ B ∧ ZFSet.pair j k ∈ B) →
      Often fun k ↦ k ∈ H ∧ ZFSet.pair i k ∈ B

/-- In `M` every two orthogonal families of subsets of `ω` of size at most `ℵ₁` can be weakly
separated. The two families are listed together, with `d` indexing the rows to avoid. -/
@[expose] def WeakSeparationIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ B ∈ M, B ⊆ ZFSet.prod (aleph1In M) ZFSet.omega → ∀ d ∈ M, d ⊆ aleph1In M →
    ∃ H ∈ M, H ⊆ ZFSet.omega ∧ WeaklySeparates (aleph1In M) B d H

end TopologyByExample.Forcing

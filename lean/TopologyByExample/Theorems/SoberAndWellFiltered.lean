/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
/-!
# Sobriety, saturated sets and well-filtered spaces

These definitions were written by Antigravity (Google's AI model) and factored out by
Codex (OpenAI's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems

universe u

/-- A topological space `X` is *sober* if every nonempty irreducible closed subset is the closure
of a unique point. -/
def IsSoberSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F → IsIrreducible F → ∃! x : X, closure ({x} : Set X) = F

/-- A subset `K` of `X` is *saturated* if it equals the intersection of all open sets containing
it. -/
def IsSaturatedSet {X : Type u} [TopologicalSpace X] (K : Set X) : Prop :=
  K = ⋂₀ {U : Set X | IsOpen U ∧ K ⊆ U}

/-- A topological space `X` is *well-filtered* if whenever a downward-directed family of compact
saturated sets has intersection inside an open set `U`, some member already lies inside `U`. -/
def IsWellFilteredSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (ℱ : Set (Set X)) (U : Set X), ℱ.Nonempty → IsOpen U →
    (∀ K ∈ ℱ, IsCompact K ∧ IsSaturatedSet K) →
    (∀ K₁ ∈ ℱ, ∀ K₂ ∈ ℱ, ∃ K₃ ∈ ℱ, K₃ ⊆ K₁ ∩ K₂) →
    ⋂₀ ℱ ⊆ U → ∃ K ∈ ℱ, K ⊆ U

end TopologyByExample.OpenProblems

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SoberAndWellFiltered
/-!
# Scott topologies and co-sobriety

These definitions were written by Antigravity (Google's AI model) and factored out by
Codex (OpenAI's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.SpmAndArxivSurveys

universe u

/-- Specialization preorder `x ≤_τ y` in a topological space (`x ∈ closure {y}`). -/
abbrev SpecLe {X : Type u} [TopologicalSpace X] (x y : X) : Prop :=
  x ∈ closure ({y} : Set X)

/-- A poset `P` is a *dcpo* if every nonempty directed subset has a least upper bound. -/
abbrev IsDCPO (P : Type u) [PartialOrder P] : Prop :=
  ∀ D : Set P, D.Nonempty → DirectedOn (· ≤ ·) D → ∃ s : P, IsLUB D s

/-- A subset `U` of a poset `P` is *Scott open*. -/
abbrev IsScottOpen {P : Type u} [PartialOrder P] (U : Set P) : Prop :=
  (∀ x ∈ U, ∀ y : P, x ≤ y → y ∈ U) ∧
  ∀ D : Set P, D.Nonempty → DirectedOn (· ≤ ·) D → ∀ s : P, IsLUB D s → s ∈ U → (D ∩ U).Nonempty

/-- A topology `t` on a poset `P` is its *Scott topology* `ΣP`. -/
abbrev IsScottTopology {P : Type u} [PartialOrder P] (t : TopologicalSpace P) : Prop :=
  ∀ U : Set P, @IsOpen P t U ↔ IsScottOpen U

/-- A `T₀` space `X` is *co-sober* if every `k`-irreducible nonempty compact saturated set is
the upper set `↑x` of a unique point `x ∈ X`. -/
abbrev IsCoSoberSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T0Space X ∧ ∀ K : Set X, K.Nonempty → IsCompact K → IsSaturatedSet K →
    (∀ K₁ K₂ : Set X, K₁.Nonempty → IsCompact K₁ → IsSaturatedSet K₁ →
      K₂.Nonempty → IsCompact K₂ → IsSaturatedSet K₂ → K = K₁ ∪ K₂ → K = K₁ ∨ K = K₂) →
    ∃! x : X, K = {y : X | SpecLe x y}

end TopologyByExample.OpenProblems.SpmAndArxivSurveys

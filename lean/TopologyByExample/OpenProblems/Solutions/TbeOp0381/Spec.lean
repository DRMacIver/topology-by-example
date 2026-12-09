/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.Setting

/-!
# The data of Balogh's reflection argument

Fix open sets `G k ⊇ (W k)ᶜ` in the space of a Balogh frame. The proof that their intersection is
nonempty goes through two layers of data, recorded here as structures.

* `ChoiceData`: the stages `ξs k` serving the binary covers `(W k, G k)`, the stages `θ β` serving
  the covers `({(β, 0)}ᶜ, univ)`, and for every point `x` a complete basic neighbourhood
  `nbhd (t x) (K x) x` containing all the `ξs j` with `j ≤ x.2` and `θ x.1`, monotone in the
  level, absorbing every binary stage used at the columns of the control pair of `x.1` when
  these columns lie below `x.1`, from a level depending only on that set of columns, and using
  family stages only above the level of `x`.
* `Models`: countable sets of stages `MI ⊆ NI` and a countable set `A` of columns (playing the
  roles of countable elementary submodels `M ∈ N` and of `N ∩ 𝔠`) closed under the choice
  data, on which traces separate served stages, and along which every sequence of columns above
  `A` can be reflected into `A`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.ScreenableDowker

variable {C I : Type} [LinearOrder C] [WellFoundedLT C] [LinearOrder I] [WellFoundedLT I]

/-- The stage `ξ` carries a binary cover. -/
def Frame.IsPair (F : Frame C I) (ξ : I) : Prop := ∃ S₀ S₁, F.req ξ = .pair S₀ S₁

/-- The choice of the stages `ξs`, `θ` and of complete neighbourhoods `nbhd (t x) (K x) x`. -/
structure ChoiceData (req : I → Request C) (ctrl : C → Ctrl C) (G : ℕ → Set (C × ℕ)) where
  /-- The stage serving the binary cover `(W k, G k)`. -/
  ξs : ℕ → I
  active_ξs : ∀ k, (baloghFrame req ctrl).Active (ξs k)
  req_ξs : ∀ k, req (ξs k) = .pair (W k) (G k)
  /-- The stage serving the binary cover `({(β, 0)}ᶜ, univ)`. -/
  θ : C → I
  active_θ : ∀ β, (baloghFrame req ctrl).Active (θ β)
  req_θ : ∀ β, req (θ β) = .pair {(β, 0)}ᶜ univ
  /-- The stages of the chosen neighbourhood of `x`. -/
  t : C × ℕ → Finset I
  /-- The excluded points of the chosen neighbourhood of `x`. -/
  K : C × ℕ → Finset (C × ℕ)
  active_t : ∀ x, ∀ ξ ∈ t x, (baloghFrame req ctrl).Active ξ
  not_mem_K : ∀ x, x ∉ K x
  ξs_mem : ∀ x, ∀ j ≤ x.2, ξs j ∈ t x
  uniform_mem : ∀ (A : Set C) (ξ : I), (∃ γ ∈ A, ∃ k', ξ ∈ t (γ, k')) →
    (baloghFrame req ctrl).IsPair ξ → ∃ k₀, ∀ β, (ctrl β).A = A → (∀ γ ∈ A, γ < β) →
      ∀ k, k₀ ≤ k → ξ ∈ t (β, k)
  mono : ∀ β j k, j ≤ k → ∀ ξ ∈ t (β, j), (baloghFrame req ctrl).IsPair ξ → ξ ∈ t (β, k)
  complete : ∀ x, (baloghFrame req ctrl).IsComplete (t x) (K x) x
  θ_mem : ∀ x, θ x.1 ∈ t x
  height_lt : ∀ x, ∀ ξ ∈ t x, ∀ n S, req ξ = .seq n S → x.2 < n

variable {req : I → Request C} {ctrl : C → Ctrl C} {G : ℕ → Set (C × ℕ)}

/-- Countable closure sets replacing countable elementary submodels `M ∈ N`, with the reflection
property (Balogh's Lemma 4.2) and the separation of served stages by traces (Proposition 4.3). -/
structure Models (D : ChoiceData req ctrl G) where
  /-- The stages of the small model `M`. -/
  MI : Set I
  /-- The stages of the large model `N`. -/
  NI : Set I
  /-- The columns of the large model `N`. -/
  A : Set C
  countable_A : A.Countable
  countable_MI : MI.Countable
  nonempty_A : A.Nonempty
  ξs_mem : ∀ k, D.ξs k ∈ MI
  MI_sub : MI ⊆ NI
  t_sub : ∀ α ∈ A, ∀ k, (D.t (α, k) : Set I) ⊆ NI
  K_col : ∀ α ∈ A, ∀ k, ∀ y ∈ D.K (α, k), y.1 ∈ A
  trace_inj : ∀ ξ ∈ NI, ∀ η ∈ NI, (baloghFrame req ctrl).Active ξ →
    (baloghFrame req ctrl).Active η → trace A (req ξ) = trace A (req η) → ξ = η
  reflect : ∀ β : ℕ → C, (∀ n, ∀ γ ∈ A, γ < β n) → ∃ (α : ℕ → C) (k : ℕ → ℕ),
    (∀ n, α n ∈ A) ∧ StrictMono k ∧
    (∀ n ξ, ξ ∈ MI → (baloghFrame req ctrl).IsPair ξ →
      (ξ ∈ D.t (β n, k n) ↔ ξ ∈ D.t (α n, k n))) ∧
    (∀ n ξ, ξ ∈ MI → (baloghFrame req ctrl).IsPair ξ → ξ ∈ D.t (β n, k n) →
      ((baloghFrame req ctrl).side ξ (α n, k n) ↔ (baloghFrame req ctrl).side ξ (β n, k n))) ∧
    (∀ m n, m ≠ n → ∀ ξ, (baloghFrame req ctrl).IsPair ξ → ξ ∈ D.t (α m, k m) →
      ξ ∈ D.t (α n, k n) → ξ ∈ MI) ∧
    (∀ m n, m < n → ∀ ξ ∈ D.t (α m, k m), (baloghFrame req ctrl).height ξ < k n)

end TopologyByExample.ScreenableDowker

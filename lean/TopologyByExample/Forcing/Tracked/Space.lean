/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# A compactification with decreasing fibres and distinguished continuations

Each point of the remainder has a decreasing family of closed subsets of the
dense space, indexed by the countable ordinals. Examples are terminal paths
agreeing with a given path up to a prescribed height, and ordinal tails for a
one-point compactification. The families express a tightness condition using
only sets of the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

/-- The sets describing the topology and the decreasing families. -/
structure Space where
  /-- The compact space. -/
  K : ZFSet.{u}
  /-- The dense subspace. -/
  X : ZFSet.{u}
  /-- The remainder. -/
  R : ZFSet.{u}
  /-- A clopen base of the compactification. -/
  B : ZFSet.{u}
  /-- Incidence of points of the dense space with the closed sets over the remainder. -/
  tails : ZFSet.{u}

namespace Space

variable (T : Space.{u})

/-- The point belongs to the closed set at the indicated height over the given point. -/
@[expose] def At (p a x : ZFSet.{u}) : Prop :=
  ZFSet.pair (ZFSet.pair p a) x ∈ T.tails

/-- Every basic neighbourhood meets the set. -/
@[expose] def Adh (D x : ZFSet.{u}) : Prop :=
  ∀ b ∈ T.B, x ∈ b → ∃ y ∈ D, y ∈ b

/-- A closed subset of the compactification. -/
@[expose] def Closed (D : ZFSet.{u}) : Prop :=
  D ⊆ T.K ∧ ∀ x ∈ T.K, T.Adh D x → x ∈ D

/-- A closed set with closed complement in the compactification. -/
@[expose] def Clopen (D : ZFSet.{u}) : Prop :=
  T.Closed D ∧ T.Closed (T.K \ D)

/-- The sets from the model used as parameters. -/
structure Internal (V : Set ZFSet.{u}) : Prop where
  k_mem : T.K ∈ V
  x_mem : T.X ∈ V
  r_mem : T.R ∈ V
  b_mem : T.B ∈ V
  tails_mem : T.tails ∈ V

/-- Every subset of the dense space has a countable dense subset. -/
@[expose] def HS (V : Set ZFSet.{u}) : Prop :=
  ∀ D ∈ V, D ⊆ T.X → ∃ d ∈ V, d ⊆ D ∧ IsCountableIn V d ∧ ∀ x ∈ D, T.Adh d x

variable (V : Set ZFSet.{u}) [TransitiveModel V]

/-- A set reaching all heights over a point contains a countable part adhering to it. -/
@[expose] def Close : Prop :=
  ∀ D ∈ V, D ⊆ T.X → ∀ p ∈ T.R,
    (∀ a ∈ aleph1In V, ∃ x ∈ D, T.At p a x) →
    ∃ d ∈ V, d ⊆ D ∧ IsCountableIn V d ∧ T.Adh d p

/-- The properties of the compactification used by the iteration. -/
structure Good : Prop extends T.Internal V where
  x_sub : T.X ⊆ T.K
  rem : T.R = T.K \ T.X
  nonempty : ∃ p, p ∈ T.R
  cover : ∀ x ∈ T.K, ∃ b ∈ T.B, x ∈ b
  clopen : ∀ b ∈ T.B, T.Clopen b
  refine : ∀ b ∈ T.B, ∀ c ∈ T.B, ∀ x ∈ b, x ∈ c → ∃ u ∈ T.B, x ∈ u ∧ u ⊆ b ∩ c
  separate : ∀ x ∈ T.K, ∀ y ∈ T.K, x ≠ y → ∃ b ∈ T.B, x ∈ b ∧ y ∉ b
  first : ∀ x ∈ T.X, ∃ C ∈ V, C ⊆ T.B ∧ IsCountableIn V C ∧
    ∀ b ∈ T.B, x ∈ b → ∃ c ∈ C, x ∈ c ∧ c ⊆ b
  cluster : ∀ f ∈ V, ZFSet.IsFunc ZFSet.omega T.X f → ∃ x ∈ T.X,
    ∀ b ∈ T.B, x ∈ b → ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ apply f m ∈ b
  compact : ∀ F ∈ V, (∀ D ∈ F, T.Closed D) →
    (∀ H ∈ V, H ⊆ F → IsFiniteIn V H → ∃ x ∈ T.K, ∀ D ∈ H, x ∈ D) →
    ∃ x ∈ T.K, ∀ D ∈ F, x ∈ D
  scattered : ∀ G ∈ V, T.Closed G → G ⊆ T.R → (∃ x, x ∈ G) →
    ∃ x ∈ G, ∃ b ∈ T.B, x ∈ b ∧ ∀ y ∈ G, y ∈ b → y = x
  at_sub : ∀ {p a x}, T.At p a x → p ∈ T.R ∧ a ∈ aleph1In V ∧ x ∈ T.X
  at_nonempty : ∀ p ∈ T.R, ∀ a ∈ aleph1In V, ∃ x ∈ T.X, T.At p a x
  at_mono : ∀ {p a c x}, a ∈ c → T.At p c x → T.At p a x
  at_closed : ∀ p ∈ T.R, ∀ a ∈ aleph1In V, ∀ x ∈ T.X, ¬ T.At p a x →
    ∃ b ∈ T.B, x ∈ b ∧ ∀ y ∈ b, ¬ T.At p a y
  small : ∀ p ∈ T.R, ∀ b ∈ T.B, p ∈ b →
    ∃ a ∈ aleph1In V, ∀ x ∈ T.X, T.At p a x → x ∈ b
  thin : ∀ p ∈ T.R, ∀ a ∈ aleph1In V, ∃ C ∈ V, C ⊆ T.B ∧ IsCountableIn V C ∧
    (∀ b ∈ C, p ∈ b) ∧ ∀ x ∈ T.X, (∀ b ∈ C, x ∈ b) → T.At p a x
  sat : ∀ D ∈ V, D ⊆ T.X → IsCountableIn V D → ∀ p ∈ T.R, T.Adh D p →
    ∃ a ∈ aleph1In V, ∀ x ∈ T.X, T.At p a x → T.Adh D x
  zero : ∀ D ∈ V, D ⊆ T.X → IsCountableIn V D →
    ∃ C ∈ V, C ⊆ T.B ∧ IsCountableIn V C ∧ ∀ x ∈ T.K, ¬ T.Adh D x ↔ ∃ b ∈ C, x ∈ b
  cut : ∀ f ∈ V, ZFSet.IsFunc T.R (aleph1In V) f →
    ∃ E ∈ V, E ⊆ T.R ∧ IsCountableIn V E ∧ ∃ C ∈ V, C ⊆ T.B ∧ IsCountableIn V C ∧
      ∀ x ∈ T.X, (∃ p ∈ E, T.At p (apply f p) x) ∨
        ∀ b ∈ T.B, x ∈ b → ∃ c ∈ C, x ∈ c ∧ c ⊆ b

/-- The additional property used when preparing lists without a restriction
on the omitted point. A track separates a section supported in the remainder. -/
structure WithTracks : Prop extends T.Good V where
  track : ∀ G ∈ V, T.Closed G → G ⊆ T.R → ∀ p ∈ G,
    ∃ t ∈ V, ZFSet.IsFunc (aleph1In V) T.R t ∧
      (∀ D ∈ V, D ⊆ T.X → IsCountableIn V D → T.Adh D p →
        ∃ a ∈ aleph1In V, ∀ c ∈ aleph1In V, a ∈ c → T.Adh D (apply t c)) ∧
      ∀ d ∈ aleph1In V, ∃ W ∈ V, T.Clopen W ∧ (∀ x ∈ W, x ∉ G) ∧ ∀ c ∈ d, apply t c ∈ W

end Space

end TopologyByExample.Forcing.Tracked

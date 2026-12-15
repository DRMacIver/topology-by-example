/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularBits

/-!
# Alignment of finite tuples with partially specified branches

At every changed slot the two vertices are disjoint from the opposite
support. The equality patterns coincide and the corresponding branches
agree wherever both values have been prescribed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

/-- Two partial assignments agree wherever both are defined. -/
def Agree (p q : ZFSet.{u}) : Prop :=
  ∀ z b c, ZFSet.pair z b ∈ p → ZFSet.pair z c ∈ q → b = c

/-- The vertices of a tuple and the vertices whose bits have been specified. -/
def vertices (x p : ZFSet.{u}) : ZFSet.{u} := ran x ∪ dom (dom p)

/-- Control conditions needed for amalgamating the partial assignments. -/
structure Aligned (n x y p q : ZFSet.{u}) : Prop where
  agree : Agree p q
  left : ∀ i ∈ n, apply x i ≠ apply y i → apply x i ∉ vertices y q
  right : ∀ i ∈ n, apply x i ≠ apply y i → apply y i ∉ vertices x p
  pattern : ∀ i ∈ n, ∀ j ∈ n, apply x i = apply x j ↔ apply y i = apply y j
  bits : ∀ i ∈ n, ∀ γ b c, ZFSet.pair (ZFSet.pair (apply x i) γ) b ∈ p →
    ZFSet.pair (ZFSet.pair (apply y i) γ) c ∈ q → b = c

end TopologyByExample.Forcing.Singular

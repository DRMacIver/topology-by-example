/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Regular

/-!
# Cardinal data for simultaneous thinning

Goldstern, Kellner, Mejía and Shelah, *Cichoń’s maximum without large cardinals*,
Theorems 2.4 and 3.1, use four pairs of relations on names. For each pair there
are long sequences witnessing escape and common bounds for small families.
Here the number of pairs is arbitrary and the relations are parameters. They
need not be negations of each other.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

open Cardinal

namespace TopologyByExample.Forcing.Thinning

/-- The generalized continuum hypothesis in the universe of the construction. -/
def GCH : Prop :=
  ∀ κ : Cardinal.{u}, ℵ₀ ≤ κ → 2 ^ κ = Order.succ κ

/-- The desired weakly nested intervals `[b i, d i]` and the size `c` of the continuum.
All four endpoints of two adjacent intervals are allowed to coincide. -/
structure Targets (n : ℕ) where
  /-- Unbounding numbers in increasing order. -/
  b : Fin n → Cardinal.{u}
  /-- Dominating numbers in decreasing order. -/
  d : Fin n → Cardinal.{u}
  /-- Continuum, possibly singular. -/
  c : Cardinal.{u}
  /-- Each left endpoint is uncountable. -/
  uncountable : ∀ i, ℵ₀ < b i
  /-- No interval is empty. -/
  le : ∀ i, b i ≤ d i
  /-- All intervals lie below or at the continuum. -/
  le_c : ∀ i, d i ≤ c
  /-- Left endpoints increase. -/
  b_mono : Monotone b
  /-- Right endpoints decrease. -/
  d_anti : Antitone d
  /-- Left endpoints are regular. -/
  b_regular : ∀ i, (b i).IsRegular
  /-- Right endpoints are regular. -/
  d_regular : ∀ i, (d i).IsRegular
  /-- Countable sequences from the continuum can be coded by reals. -/
  c_power : c ^ ℵ₀ = c
  /-- Uncountability, needed also when there are no intervals. -/
  c_uncountable : ℵ₀ < c

variable {n : ℕ}

/-- Auxiliary cardinals for the preparatory system. `hi` and `top` are its left
endpoints and continuum. The cardinal `lo i` separates adjacent left endpoints. -/
structure Heights (p : Targets.{u} n) where
  /-- Sizes of the sets in the chains producing left endpoints. -/
  lo : Fin n → Cardinal.{u}
  /-- Sizes of the sets in the chains producing right endpoints. -/
  hi : Fin n → Cardinal.{u}
  /-- Length of the longest escape sequences. -/
  top : Cardinal.{u}
  /-- The new continuum fits in every stage. -/
  above : ∀ i, p.c < lo i
  /-- A set of size `lo i` has a common bound for coordinate `i`. -/
  lt : ∀ i, lo i < hi i
  /-- The smaller auxiliary cardinals separate the larger ones. -/
  gap : ∀ i j, i < j → hi i < lo j
  /-- The longest escape sequence is longer than any individual stage. -/
  below : ∀ i, hi i < top
  /-- Regularity at the smaller steps. -/
  lo_regular : ∀ i, (lo i).IsRegular
  /-- Regularity at the larger steps. -/
  hi_regular : ∀ i, (hi i).IsRegular
  /-- Regularity at the top. -/
  top_regular : top.IsRegular
  /-- Countable sequences fit in the smaller steps. -/
  lo_power : ∀ i, lo i ^ ℵ₀ ≤ lo i
  /-- Countable sequences fit in the larger steps. -/
  hi_power : ∀ i, hi i ^ ℵ₀ ≤ hi i
  /-- Subsets smaller than an earlier threshold fit in the smaller steps. -/
  lo_below : ∀ i j, j < i → lo i ^< hi j ≤ lo i
  /-- Subsets smaller than an earlier threshold fit in the larger steps. -/
  hi_below : ∀ i j, j < i → hi i ^< hi j ≤ hi i

variable {p : Targets.{u} n} {X : Type u}

/-- Closure under each of a collection of countable operations. -/
def ClosedUnder (ops : Set ((ℕ → X) → X)) (Y : Set X) : Prop :=
  ∀ f ∈ ops, ∀ a : ℕ → X, (∀ k, a k ∈ Y) → f a ∈ Y

/-- Each family in `Y` of size below `κ` has a common `R`-bound in `D`. -/
def Bounds (R : X → X → Prop) (κ : Cardinal.{u}) (Y D : Set X) : Prop :=
  ∀ s ⊆ Y, #s < κ → ∃ y ∈ D, ∀ x ∈ s, R x y

/-- A sequence of length `κ` in `Y` eventually escaping each member of `Y`.
Forcing applications take `E x y` to mean that the top condition forces
the failure of a specified relation between the names `x` and `y`. -/
def Escape (E : X → X → Prop) (κ : Cardinal.{u}) (Y : Set X) : Prop :=
  ∃ f : κ.ord.ToType → X, (∀ i, f i ∈ Y) ∧
    ∀ y ∈ Y, ∃ i, ∀ j ≥ i, E (f j) y

/-- The part of the preparatory forcing used in thinning. The last coordinate
needs just two lengths of escape sequences. -/
structure Prepared (h : Heights p) (bound escape : Fin n → X → X → Prop) : Prop where
  /-- Small families have common bounds. -/
  bounds : ∀ i, Bounds (bound i) (h.hi i) Set.univ Set.univ
  /-- Escape at each coordinate's own threshold. -/
  self : ∀ i, Escape (escape i) (h.hi i) Set.univ
  /-- Escape at the intermediate lengths needed in later restrictions. -/
  longer : ∀ i j, i < j → Escape (escape i) (h.lo j) Set.univ
  /-- Escape at the largest length. -/
  top : ∀ i, Escape (escape i) h.top Set.univ

/-- Witnesses at the two endpoints of a single interval. -/
structure Witnesses (R E : X → X → Prop) (b d : Cardinal.{u}) (Y : Set X) : Prop where
  /-- A small family jointly covering every subfamily of size below `b`. -/
  bounds : ∃ D ⊆ Y, #D ≤ d ∧ Bounds R b Y D
  /-- An escaping sequence of the lower length. -/
  left : Escape E b Y
  /-- An escaping sequence of the upper length. -/
  right : Escape E d Y

/-- All the witnesses live in a single restricted domain. -/
def Realises (t : Targets.{u} n) (bound escape : Fin n → X → X → Prop) (Y : Set X) : Prop :=
  ∀ i, Witnesses (bound i) (escape i) (t.b i) (t.d i) Y

end TopologyByExample.Forcing.Thinning

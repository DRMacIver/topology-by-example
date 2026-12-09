/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Vocabulary for TBE-OP-4200

A tower of power sets above a type `R`, whose disjoint union `K R` has a cardinal `κ` with
`#R < κ` and `κ ^ ℵ₀ = 2 ^ κ`; sequences in `K R` (the Baire space of weight `κ`, with agreement
on initial segments in place of the usual metric); and the closed sets of that space described by
sets of finite prefixes.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.BrandenburgMysior

/-- The tower `R ⊕ ℕ`, its power set, the power set of that, and so on. -/
def Tower (R : Type) : ℕ → Type
  | 0 => R ⊕ ℕ
  | n + 1 => Set (Tower R n)

/-- The disjoint union of the tower. -/
def K (R : Type) : Type := Σ n, Tower R n

/-- Two sequences agree on their first `n` terms. -/
def Agree {α : Type} (n : ℕ) (x z : ℕ → α) : Prop := ∀ i < n, x i = z i

/-- The list of the first `n` terms of a sequence. -/
def prefixList {α : Type} (n : ℕ) (z : ℕ → α) : List α := List.ofFn fun i : Fin n => z i

/-- The sequences all of whose finite prefixes lie in `T`. -/
def closedOf {α : Type} (T : Set (List α)) : Set (ℕ → α) := {z | ∀ n, prefixList n z ∈ T}

/-- The sets `⋂ y, ⋃ n, closedOf (c y n)`, indexed by `c`. -/
def fam {α : Type} (R : Type) (c : R → ℕ → Set (List α)) : Set (ℕ → α) :=
  ⋂ y, ⋃ n, closedOf (c y n)

end TopologyByExample.BrandenburgMysior

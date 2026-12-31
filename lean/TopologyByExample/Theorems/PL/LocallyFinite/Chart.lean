/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Motion.Tube

/-!
# A finite neighborhood of a cover in an order

For sliding along a cover from `p` to `q` only the elements
comparable to either endpoint are needed. The order itself can have
arbitrary cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.PL.Edge

universe u

variable {P : Type u} [PartialOrder P]

/-- An edge chart in a finite suborder containing both closed stars. -/
structure FiniteChart (p q : P) where
  /-- The finite local order. -/
  carrier : Type u
  /-- The order structure on the labels of the local model. -/
  [order : PartialOrder carrier]
  /-- The local model is finite. -/
  [finite : Fintype carrier]
  /-- The inclusion in the ambient order. -/
  embed : carrier ↪o P
  /-- The lower endpoint in local coordinates. -/
  lo : carrier
  /-- The upper endpoint in local coordinates. -/
  hi : carrier
  /-- The lower endpoint represents `p`. -/
  embed_lo : embed lo = p
  /-- The upper endpoint represents `q`. -/
  embed_hi : embed hi = q
  /-- Every simplex meeting the edge at a vertex is in this model. -/
  contains : ∀ r : P, (r ≤ p ∨ p ≤ r) ∨ (r ≤ q ∨ q ≤ r) → r ∈ range embed
  /-- Coordinates for sliding along the edge in the finite order. -/
  chart : Chart lo hi

attribute [instance] FiniteChart.order FiniteChart.finite

end TopologyByExample.PL.Edge

/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.SystemPoset
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Copying systems along an isomorphism

An isomorphism of two submodels carries their parts of the forest to each other.
A node and a node of the image can be comparable across the two parts only in a
component fixed by the isomorphism. Pairing each choice with its image then gives
a system on the union of the two domains.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel

/-- An injection on the domain of a system with downward closed image. A comparison
with an image point implies that the image point is fixed. -/
structure Mirrors (T R p h : ZFSet.{u}) : Prop where
  mem : ∀ {x}, InDom p x → apply h x ∈ T
  inj : ∀ {x y}, InDom p x → InDom p y → apply h x = apply h y → x = y
  le : ∀ {x y}, InDom p x → InDom p y → ZFSet.pair (apply h x) (apply h y) ∈ R →
    ZFSet.pair x y ∈ R
  cross : ∀ {x y}, InDom p x → InDom p y →
    (ZFSet.pair x (apply h y) ∈ R ∨ ZFSet.pair (apply h y) x ∈ R) → apply h y = y
  down : ∀ {x y}, InDom p x → y ∈ T → ZFSet.pair y (apply h x) ∈ R →
    ∃ z, InDom p z ∧ apply h z = y

end TopologyByExample.Forcing.CompactLSpaces

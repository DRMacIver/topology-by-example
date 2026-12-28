/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.TwoOpenPoints
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.ClosureIntersections
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Separation and size after adjoining two isolated points

Every old point belongs to the closure of every nonempty open set,
while the closed singletons on the original space are exactly those
that remain closed on the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.TwoOpenPoints

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Every old point lies in all nonempty open closures. -/
theorem superconnected [Nonempty X] : SuperconnectedSpace (TwoOpenPoints X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  refine ⟨fun _ _ _ h ↦ ⟨old x, fun U hu ↦ mem_closure_iff.mpr fun V hv hx ↦ ?_⟩⟩
  obtain ⟨_, hy, b, rfl⟩ := (dense_tips (X := X)).inter_open_nonempty _ (h U hu).1 (h U hu).2
  exact ⟨tip b, hv.2 x hx b, hy⟩

/-- The old points cannot be isolated, and the new ones are isolated. -/
theorem half_iff : THalfSpace (TwoOpenPoints X) ↔ T1Space X := by
  constructor
  · intro h
    constructor
    intro x
    have hc : IsClosed ({old x} : Set (TwoOpenPoints X)) := by
      refine (h (old x)).resolve_left fun ho ↦ ?_
      exact nomatch (show tip false = old x from ho.2 x rfl false)
    convert hc.preimage isClosedEmbedding_old.continuous using 1
    ext y
    simp
  intro _
  rintro (x | b)
  · have hc := isClosedEmbedding_old.isClosedMap {x} isClosed_singleton
    exact .inr (by simpa using hc)
  exact .inl (isOpen_tip _)

/-- Adjoining the two points preserves each infinite cardinality. -/
theorem cardinality {X : Type u} {κ : Cardinal.{u}} (h : ℵ₀ ≤ κ) (he : #X = κ) :
    #(TwoOpenPoints X) = κ := by
  let e : TwoOpenPoints X ≃ X ⊕ Bool :=
    { toFun := fun z ↦ match z with
        | old x => .inl x
        | tip b => .inr b
      invFun := Sum.elim old tip
      left_inv := fun z ↦ by cases z <;> rfl
      right_inv := fun z ↦ by cases z <;> rfl }
  rw [mk_congr e, mk_sum, lift_uzero, he]
  exact add_eq_left h ((lift_le_aleph0.mpr mk_le_aleph0).trans h)

/-- The cardinal $2^𝔠$ is unchanged by adjoining the two points. -/
theorem two_continuum {X : Type u} (h : #X = 2 ^ 𝔠) :
    #(TwoOpenPoints X) = 2 ^ 𝔠 :=
  cardinality (aleph0_le_continuum.trans (cantor _).le) h

end TopologyByExample.TwoOpenPoints

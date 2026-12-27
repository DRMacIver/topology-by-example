/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.CosetRing
import Mathlib.FieldTheory.Finiteness
import Mathlib.Algebra.Field.ZMod

/-!
# Counting on finite subspaces

A finite linear subspace with its zero removed has one less than a
power of two points. Intersecting a finite sample with a generator of
the coset ring gives another sample of the same kind.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

/-- A finite subspace on which to test indicators. -/
def Window := {L : Flat // (L : Set V).Finite}

namespace Window

/-- The nonzero vectors belonging to the sample. -/
def points (W : Window) : Finset Coordinate :=
  (W.property.preimage (f := (Subtype.val : Coordinate → V)) Subtype.val_injective.injOn).toFinset

theorem mem_points {W : Window} {x : Coordinate} : x ∈ W.points ↔ x.val ∈ W.val :=
  Set.Finite.mem_toFinset _

open Classical in
theorem points_image (W : Window) :
    W.points.image Subtype.val = W.property.toFinset.erase 0 := by
  ext x
  rw [Finset.mem_image, Finset.mem_erase, W.property.mem_toFinset]
  constructor
  · rintro ⟨v, hv, rfl⟩
    exact ⟨v.property, mem_points.mp hv⟩
  · rintro ⟨hx, hm⟩
    exact ⟨⟨x, hx⟩, mem_points.mpr hm, rfl⟩

theorem card_points (W : Window) : ∃ d : ℕ, (W.points.card : ℤ) = 2 ^ d - 1 := by
  classical
  let : Fintype (W.val : Set V) := W.property.fintype
  have he : W.points.card + 1 = W.property.toFinset.card := by
    rw [← Finset.card_image_of_injective W.points Subtype.val_injective, W.points_image]
    exact Finset.card_erase_add_one (W.property.mem_toFinset.mpr W.val.zero_mem)
  rw [W.property.card_toFinset, Module.card_eq_pow_finrank (K := Scalar), ZMod.card] at he
  exact ⟨Module.finrank Scalar (W.val : Set V), eq_sub_of_add_eq (by exact_mod_cast he)⟩

/-- Intersect the sample with one of the subspaces defining the indicator. -/
def cut (W : Window) (L : Flat) : Window :=
  ⟨W.val ⊓ L, W.property.subset (fun _ h ↦ h.1)⟩

open Classical in
theorem cut_points (W : Window) (L : Flat) :
    (W.cut L).points = W.points.filter (fun v ↦ v.val ∈ L) := by
  ext v
  rw [Finset.mem_filter, mem_points, mem_points]
  rfl

end Window

end TopologyByExample.ConnectedCuts.Boolean

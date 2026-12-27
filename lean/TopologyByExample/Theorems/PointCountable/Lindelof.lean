/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointCountable.Stars
public import TopologyByExample.Spaces.PengWuPowers.PointFinite
public import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace

/-!
# Stars in hereditarily Lindelöf spaces

Puncturing the members of a star leaves a point-finite open family. In a
hereditarily Lindelöf space this counts the original star, even at an
isolated point, without a set-theoretic assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PointCountable

open Set
open TopologicalSpace

variable {X : Type} {B : Set (Set X)}

theorem pairs_iff : WeaklyUniform B ↔
    ∀ x y : X, x ≠ y → {U ∈ B | x ∈ U ∧ y ∈ U}.Finite := by
  rw [weaklyUniform_iff]
  constructor
  · intro h x y hn
    refine ((h hn).image Subtype.val).subset ?_
    rintro U ⟨hu, hx, hy⟩
    exact ⟨⟨U, hu⟩, ⟨hx, hy⟩, rfl⟩
  intro h x y hn
  refine ((h x y hn).preimage
    (show Function.Injective (Subtype.val : B → Set X) from Subtype.val_injective).injOn).subset ?_
  exact fun U hU ↦ ⟨U.property, hU⟩

variable [TopologicalSpace X] [T1Space X] [HereditarilyLindelofSpace X]

theorem lindelof_stars (hb : IsTopologicalBasis B) (hw : WeaklyUniform B) (x : X) :
    {U ∈ B | x ∈ U}.Countable := by
  let S := {U ∈ B | x ∈ U}
  let V (U : S) := U.val \ {x}
  have ho (U) : IsOpen (V U) := (hb.isOpen U.property.1).sdiff isClosed_singleton
  have hf (y : X) : {U : S | y ∈ V U}.Finite := by
    by_cases he : x = y
    · simp [V, he]
    refine (((pairs_iff.mp hw) x y he).preimage
      (show Function.Injective (Subtype.val : S → Set X) from
        Subtype.val_injective).injOn).subset ?_
    exact fun U hy ↦ ⟨U.property.1, U.property.2, hy.1⟩
  have hc := PengWuPowers.countable_pointFinite V ho hf
  refine ((hc.image Subtype.val).union (countable_singleton ({x} : Set X))).mono ?_
  intro U hu
  by_cases he : (U \ {x}).Nonempty
  · exact .inl ⟨⟨U, hu⟩, he, rfl⟩
  right
  exact Subset.antisymm (fun y hy ↦ Classical.byContradiction fun hn ↦ he ⟨y, hy, hn⟩)
    (singleton_subset_iff.mpr hu.2)

theorem lindelof_firstCountable (hb : IsTopologicalBasis B) (hw : WeaklyUniform B) :
    FirstCountableTopology X :=
  Szentmiklossy.firstCountableTopology_of_pointCountable_base hb (lindelof_stars hb hw)

theorem separable_of_ma [RegularSpace X]
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1))
    (hb : IsTopologicalBasis B) (hw : WeaklyUniform B) : SeparableSpace X :=
  Szentmiklossy.separableSpace_of_pointCountable_base hMA hb (lindelof_stars hb hw)

end TopologyByExample.PointCountable

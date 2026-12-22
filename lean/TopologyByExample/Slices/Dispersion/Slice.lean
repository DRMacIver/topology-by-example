/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Indices
public import TopologyByExample.Slices.Basic
public import Mathlib.Data.Set.Card

/-!
# The dispersion pilot in the slice framework

The finite index of coordinates runs from the least to the most significant bit.
Reading a row into the structure of named signs is inverse to listing its fields.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Pilot

open Slices LocalHomotopy

/-- The sixteen properties in pilot order, for spaces with small carriers. -/
def prop : Fin 16 → SpaceProperty.{0} :=
  ![⟨fun X _ ↦ Alpha.Space .one X⟩, ⟨fun X _ ↦ BaireSpace X⟩,
    ⟨fun X _ ↦ CountableDimensionalSpace X⟩, ⟨fun X _ ↦ CountablePiWeight X⟩,
    ⟨fun X _ ↦ FinitelyGeneratedHomologySpace X⟩, ⟨fun X _ ↦ HasCountableDispersionSet X⟩,
    ⟨fun X _ ↦ LocallyArcConnectedSpace X⟩, ⟨fun X _ ↦ SemiContractible X⟩,
    ⟨fun X _ ↦ StronglyParacompactSpace X⟩, ⟨fun X _ ↦ SubparacompactSpace X⟩,
    ⟨fun X _ ↦ TorsionFreeFundamentalGroupSpace X⟩, ⟨fun X _ ↦ TrivialFirstHomologySpace X⟩,
    ⟨fun X _ ↦ WeightAtMostContinuum X⟩, ⟨fun X _ ↦ ArcConnectedSpace X⟩,
    ⟨fun X _ ↦ FixedPointProperty X⟩, ⟨fun X _ ↦ HasCutPoint X⟩]

/-- List the signs in order. -/
def Signs.toRow (r : Signs) : Slices.Row 16 :=
  ![r.a, r.b, r.z, r.p, r.g, r.D, r.l, r.m, r.s, r.c, r.t, r.h, r.w, r.A, r.F, r.C]

/-- Give each coordinate its name. -/
def fromRow (r : Slices.Row 16) : Signs :=
  ⟨r 0, r 1, r 2, r 3, r 4, r 5, r 6, r 7, r 8, r 9, r 10, r 11, r 12, r 13, r 14, r 15⟩

/-- Each pilot row is exactly one assignment in the slice framework. -/
def rowEquiv : Signs ≃ Slices.Row 16 where
  toFun := Signs.toRow
  invFun := fromRow
  left_inv _ := rfl
  right_inv r := by funext i; fin_cases i <;> rfl

/-- Matching all sixteen fields is equivalent to realizing the slice row. -/
theorem matches_iff {r : Signs} {X : Type} [TopologicalSpace X] :
    r.Matches X ↔ Slices.Realises prop X r.toRow := by
  constructor
  · rintro ⟨ha, hb, hz, hp, hg, hD, hl, hm, hs, hc, ht, hh, hw, hA, hF, hC⟩ i
    fin_cases i
    exacts [ha, hb, hz, hp, hg, hD, hl, hm, hs, hc, ht, hh, hw, hA, hF, hC]
  · intro h
    exact ⟨h 0, h 1, h 2, h 3, h 4, h 5, h 6, h 7, h 8, h 9, h 10, h 11, h 12, h 13,
      h 14, h 15⟩

/-- Any finite collection of witnessed assignments bounds the slice cardinality. -/
theorem le_slice_card {n : ℕ} (hc : ∃ S : Finset Signs, S.card = n ∧
    ∀ r ∈ S, ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X) :
    n ≤ {r : Slices.Row 16 | ∃ X : TopCat.{0}, Slices.Realises prop X r}.ncard := by
  obtain ⟨S, rfl, hs⟩ := hc
  have he : S.card = (↑(S.map rowEquiv.toEmbedding) : Set (Slices.Row 16)).ncard := by
    rw [Set.ncard_coe_finset, Finset.card_map]
  rw [he]
  apply Set.ncard_le_ncard _ (Set.toFinite _)
  intro r hr
  obtain ⟨s, h, rfl⟩ := Finset.mem_map.mp hr
  obtain ⟨X, t, hx⟩ := hs s h
  exact ⟨TopCat.of X, matches_iff.mp hx⟩

end TopologyByExample.Pilot

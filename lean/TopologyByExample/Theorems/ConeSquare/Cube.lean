/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Logic.Equiv.Nat

/-!
# Products with the Hilbert cube

The cube splits off any finite prefix and is homeomorphic to its square.
We use these identifications to combine Hilbert cube factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

/-- The Hilbert cube. -/
abbrev Q := ℕ → I

/-- Split a finite prefix from the cube. -/
def split (n : ℕ) : Q ≃ₜ (Fin n → I) × Q :=
  (Homeomorph.piCongrLeft (Y := fun _ ↦ I) (finSumNatEquiv n)).symm.trans
    Homeomorph.sumArrowHomeomorphProdArrow

/-- The first component records the original coordinates in order. -/
theorem split_prefix (n : ℕ) (x : Q) (i : Fin n) : (split n x).1 i = x i := by
  change x (finSumNatEquiv n (.inl i)) = _
  rw [finSumNatEquiv_apply_left]

/-- Separate the initial coordinate. -/
def head : Q ≃ₜ I × Q :=
  (split 1).trans ((Homeomorph.piUnique _).prodCongr (Homeomorph.refl _))

/-- Split into even and odd coordinates. -/
def halves : Q ≃ₜ Q × Q :=
  (Homeomorph.piCongrLeft (Y := fun _ ↦ I) Equiv.natSumNatEquivNat).symm.trans
    Homeomorph.sumArrowHomeomorphProdArrow

/-- A copy of the Hilbert cube. -/
def IsCube (X : Type*) [TopologicalSpace X] : Prop := Nonempty (X ≃ₜ Q)

/-- A space absorbed by the Hilbert cube under product. -/
def IsFactor (X : Type*) [TopologicalSpace X] : Prop := IsCube (X × Q)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The cube property is invariant under homeomorphism. -/
theorem IsCube.of_homeomorph (h : IsCube X) (e : Y ≃ₜ X) : IsCube Y := by
  obtain ⟨f⟩ := h
  exact ⟨e.trans f⟩

/-- A product of two copies of the Hilbert cube is another copy. -/
theorem IsCube.prod (h : IsCube X) (g : IsCube Y) : IsCube (X × Y) := by
  obtain ⟨f⟩ := h
  obtain ⟨k⟩ := g
  exact ⟨(f.prodCongr k).trans halves.symm⟩

/-- A cube absorbs an interval on the left. -/
theorem IsCube.interval (h : IsCube X) : IsCube (I × X) := by
  obtain ⟨f⟩ := h
  exact ⟨((Homeomorph.refl I).prodCongr f).trans head.symm⟩

/-- Replacing the cube factor by any homeomorphic space does not affect
absorption. -/
theorem IsFactor.absorb (h : IsFactor X) (g : IsCube Y) : IsCube (X × Y) := by
  obtain ⟨f⟩ := g
  exact IsCube.of_homeomorph h ((Homeomorph.refl X).prodCongr f)

/-- The factor property is invariant under homeomorphism. -/
theorem IsFactor.of_homeomorph (h : IsFactor X) (e : Y ≃ₜ X) : IsFactor Y :=
  IsCube.of_homeomorph h (e.prodCongr (Homeomorph.refl Q))

/-- The factor property is closed under binary products. -/
theorem IsFactor.prod (h : IsFactor X) (g : IsFactor Y) : IsFactor (X × Y) :=
  (h.absorb g).of_homeomorph (Homeomorph.prodAssoc X Y Q)

/-- A point is a Hilbert cube factor. -/
theorem isFactor_point (X : Type*) [TopologicalSpace X] [Unique X] : IsFactor X :=
  ⟨Homeomorph.uniqueProd X Q⟩

end TopologyByExample.ConeSquare

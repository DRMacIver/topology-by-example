/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PeanoHulls
public import TopologyByExample.Theorems.ComponentHomology

/-!
# Homotopy and homology when Jordan curves are filled

When a plane set fills Jordan curves, every positive homotopy group
and all positive singular homology vanish, regardless of the number,
size or local behaviour of its path components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set
open scoped unitInterval

namespace TopologyByExample

variable {S : Set ℂ}

namespace FillsJordanCurves

variable (h : FillsJordanCurves S)

include h

/-- Each based cubical sphere contracts while fixing its boundary. -/
theorem homotopic_const {x : S} {n : ℕ} (hn : 0 < n) (p : GenLoop (Fin n) S x) :
    GenLoop.Homotopic p GenLoop.const := by
  have : NeZero n := ⟨hn.ne'⟩
  have : LocallyPathConnectedSpace (Fin n → I) :=
    Pi.locallyPathConnectedSpace_iff.mpr (.inr
      ⟨fun _ ↦ (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace, Set.toFinite _⟩)
  exact h.homotopicRel_const p.val x p.property ⟨0, p.property _ ⟨0, Or.inl rfl⟩⟩

/-- All positive homotopy groups vanish at every base point. -/
theorem subsingleton_homotopyGroup (x : S) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n S x) :=
  ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦
    Quotient.sound ((h.homotopic_const hn p).trans (h.homotopic_const hn q).symm)⟩

/-- In particular loops at each point form a single homotopy class. -/
theorem subsingleton_fundamentalGroup (x : S) : Subsingleton (FundamentalGroup S x) := by
  have := h.subsingleton_homotopyGroup x 1 one_pos
  exact (HomotopyGroup.pi1EquivFundamentalGroup (x := x)).symm.injective.subsingleton

/-- All fundamental groups are finite. -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace S :=
  ⟨fun x ↦ by have := h.subsingleton_fundamentalGroup x; infer_instance⟩

/-- The fundamental groups have no torsion. -/
theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace S :=
  ⟨fun x _ _ _ _ ↦ (h.subsingleton_fundamentalGroup x).elim _ _⟩

/-- All higher homotopy groups vanish. -/
theorem aspherical : AsphericalSpace S :=
  ⟨fun x n hn ↦ h.subsingleton_homotopyGroup x n (by omega)⟩

/-- Positive singular homology vanishes over every commutative ring. -/
theorem subsingleton_singularHomology (R : Type) [CommRing R] (n : ℕ) :
    Subsingleton (SingularHomology R S (n + 1)) :=
  ComponentHomology.vanishing h.subsingleton_homotopyGroup R n

/-- In particular first integral homology vanishes. -/
theorem trivialFirstHomology : TrivialFirstHomologySpace S :=
  ⟨h.subsingleton_singularHomology ℤ 0⟩

/-- Integral homology is torsion-free in all degrees. -/
theorem torsionFreeHomology : TorsionFreeHomologySpace S := by
  have := h.aspherical
  have := h.finiteFundamentalGroup
  have := h.torsionFreeFundamentalGroup
  exact ComponentHomology.torsionFree

/-- The remaining condition for acyclicity is path connectedness. -/
theorem acyclic_iff : AcyclicSpace S ↔ PathConnectedSpace S := by
  refine ⟨fun h ↦ h.pathConnected, fun hp ↦ ⟨hp, ?_⟩⟩
  rintro (_ | n) hn
  · omega
  exact h.subsingleton_singularHomology ℤ n

/-- Finite generation is determined by the number of path components. -/
theorem fg_iff : FinitelyGeneratedHomologySpace S ↔ Finite (ZerothHomotopy S) := by
  have := h.aspherical
  have := h.finiteFundamentalGroup
  have := h.torsionFreeFundamentalGroup
  exact ComponentHomology.fg_iff

/-- A nonempty set filling Jordan curves cannot have Euler characteristic zero. -/
theorem not_euler [Nonempty S] : ¬EulerCharacteristicZeroSpace S := by
  have := h.aspherical
  have := h.finiteFundamentalGroup
  have := h.torsionFreeFundamentalGroup
  exact ComponentHomology.not_euler

end FillsJordanCurves

end TopologyByExample

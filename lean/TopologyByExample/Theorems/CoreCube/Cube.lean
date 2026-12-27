/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Realization
public import TopologyByExample.Theorems.CoreHomotopy.Signs
import TopologyByExample.Theorems.CoreHomotopy.Glue
import TopologyByExample.Theorems.CoreHomotopy.Cube

/-!
# Twenty-one independent properties in ZFC

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

open SelectionPrinciples CoverGames IndependentProjection

/-- Twenty independent choices with finite total rational homology and any
prescribed integer Euler characteristic. -/
theorem prescribe (u fg tf hg ht t₁ : Bool) (m : ℤ)
    (P C Q N p d k g l a c t o s : Bool) :
    ∃ (X : Type) (_ : TopologicalSpace X), T0Space X ∧ PathConnectedSpace X ∧
      (AsphericalSpace X ↔ u = true) ∧
      (FinitelyGeneratedFundamentalGroupSpace X ↔ fg = true) ∧
      (TorsionFreeFundamentalGroupSpace X ↔ tf = true) ∧
      (FinitelyGeneratedHomologySpace X ↔ hg = true) ∧
      (TorsionFreeHomologySpace X ↔ ht = true) ∧
      (TrivialFirstHomologySpace X ↔ t₁ = true) ∧
      FiniteRationalHomology X ∧ HasEuler X m ∧
      (PseudocompactSpace X ↔ P = true) ∧ (CozeroComplementedSpace X ↔ C = true) ∧
      (HasCutPoint X ↔ Q = true) ∧ (NowhereLocallyCompactSpace X ↔ N = true) ∧
      (CountablePiCharacter X ↔ p = true) ∧
      (CountableDimensionalSpace X ↔ d = true) ∧ (CompactlyCoherentSpace X ↔ k = true) ∧
      (OmegaChooseGroupable X ↔ g = true) ∧ (CountableSubcover .compact X ↔ l = true) ∧
      (AbelianHomeomorphismGroup X ↔ a = true) ∧
      (CountableHomeomorphismGroup X ↔ c = true) ∧
      (TorsionHomeomorphismGroup X ↔ t = true) ∧ (CompactOpenHomeoGroup X ↔ o = true) ∧
      ((∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) ↔ s = true) := by
  obtain ⟨F, τ, _, hF, hT, hA, hP, hu, hfg, htf, hhg, hht, h₁, _, hm⟩ :=
    CoreHomotopy.realize u fg tf hg ht t₁ m
  have h : CoreHomotopy.Signs F u fg tf hg ht t₁ m := ⟨hu, hfg, htf, hhg, hht, h₁, hm⟩
  obtain ⟨X, top, tX, pX, ⟨e⟩, rest⟩ := within_type F P C Q N p d k g l a c t o s
  have hX := h.of_equiv e
  exact ⟨X, top, tX, pX, hX.aspherical, hX.group_fg, hX.group_tf, hX.homology_fg,
    hX.homology_tf, hX.first, hX.finiteRational, hX.euler, rest⟩

/-- Every one of the 2²¹ joint assignments on these coordinates occurs on a
path-connected T₀ space. -/
theorem full (u fg tf hg ht t₁ z P C Q N p d k g l a c t o s : Bool) :
    ∃ (X : Type) (_ : TopologicalSpace X), T0Space X ∧ PathConnectedSpace X ∧
      (AsphericalSpace X ↔ u = true) ∧
      (FinitelyGeneratedFundamentalGroupSpace X ↔ fg = true) ∧
      (TorsionFreeFundamentalGroupSpace X ↔ tf = true) ∧
      (FinitelyGeneratedHomologySpace X ↔ hg = true) ∧
      (TorsionFreeHomologySpace X ↔ ht = true) ∧
      (TrivialFirstHomologySpace X ↔ t₁ = true) ∧
      (EulerCharacteristicZeroSpace X ↔ z = true) ∧
      (PseudocompactSpace X ↔ P = true) ∧ (CozeroComplementedSpace X ↔ C = true) ∧
      (HasCutPoint X ↔ Q = true) ∧ (NowhereLocallyCompactSpace X ↔ N = true) ∧
      (CountablePiCharacter X ↔ p = true) ∧
      (CountableDimensionalSpace X ↔ d = true) ∧ (CompactlyCoherentSpace X ↔ k = true) ∧
      (OmegaChooseGroupable X ↔ g = true) ∧ (CountableSubcover .compact X ↔ l = true) ∧
      (AbelianHomeomorphismGroup X ↔ a = true) ∧
      (CountableHomeomorphismGroup X ↔ c = true) ∧
      (TorsionHomeomorphismGroup X ↔ t = true) ∧ (CompactOpenHomeoGroup X ↔ o = true) ∧
      ((∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) ↔ s = true) := by
  obtain ⟨X, top, tX, pX, hu, hfg, htf, hhg, hht, h₁, _, hm, rest⟩ :=
    prescribe u fg tf hg ht t₁ (if z then 0 else 1) P C Q N p d k g l a c t o s
  refine ⟨X, top, tX, pX, hu, hfg, htf, hhg, hht, h₁, ?_, rest⟩
  cases z
  · exact iff_of_false (fun h ↦ one_ne_zero (hm.unique (hasEuler_zero_iff.mpr h)))
      Bool.false_ne_true
  · exact iff_of_true (hasEuler_zero_iff.mp hm) rfl

end TopologyByExample.CoreCube

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import TauCetiPlane.Analysis.Complex.Conformal.RiemannMapping.Existence
import TauCetiPlane.Analysis.Complex.Conformal.Biholomorph

/-!
# Open plane regions with simply connected components

An open simply connected region is homeomorphic to the plane. Passing
to a component as a subtype or as a set in the ambient plane gives the
same answer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TauCeti

namespace TopologyByExample

variable {U : Set ℂ}

/-- Every simply connected plane domain is homeomorphic to the plane. -/
theorem homeomorph_complex_of_isSimplyConnected (ho : IsOpen U) (hs : IsSimplyConnected U) :
    Nonempty (U ≃ₜ ℂ) := by
  by_cases hu : U = univ
  · subst U
    exact ⟨Homeomorph.Set.univ ℂ⟩
  obtain ⟨f, hb, hd, _⟩ := riemannMapping ho hs hu
  exact ⟨(hd.toHomeomorphOfBijOn ho hb).trans Homeomorph.unitBall.symm⟩

/-- Passing from components of a subtype to components in the ambient
space is a homeomorphism onto the corresponding component. -/
noncomputable def componentHomeomorph {X : Type*} [TopologicalSpace X] {S : Set X} (x : S) :
    connectedComponent x ≃ₜ connectedComponentIn S x :=
  (IsEmbedding.subtypeVal.homeomorphImage (connectedComponent x)).trans
    (Homeomorph.setCongr (connectedComponentIn_eq_image x.property).symm)

/-- A simply connected component of an open plane set is a copy of the plane. -/
theorem component_homeomorph_complex_of_isSimplyConnected (ho : IsOpen U) (x : U)
    (hs : IsSimplyConnected (connectedComponentIn U x)) :
    Nonempty (connectedComponent x ≃ₜ ℂ) := by
  obtain ⟨e⟩ := homeomorph_complex_of_isSimplyConnected ho.connectedComponentIn hs
  exact ⟨(componentHomeomorph x).trans e⟩

end TopologyByExample

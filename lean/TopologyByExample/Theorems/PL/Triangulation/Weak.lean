/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Triangulation.Basic
public import TopologyByExample.Theorems.PL.Weak.Finite

/-!
# Triangulations with the weak topology

Every compact subset of a weak simplicial realization lies in a finite
subcomplex. Consequently on a compact space a triangulation with an
arbitrary set of labels yields a finite triangulation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample.PL

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {V : Type*}

/-- A triangulation with an arbitrary vertex type and the weak topology. -/
structure Triangulation (X : Type*) [TopologicalSpace X] (V : Type*) where
  /-- The abstract simplicial complex. -/
  complex : PreAbstractSimplicialComplex V
  /-- A homeomorphism from its weak realization. -/
  homeomorph : WeakRealization complex ≃ₜ X

/-- Give a weak realization its tautological triangulation. -/
def Triangulation.self (K : PreAbstractSimplicialComplex V) :
    Triangulation (WeakRealization K) V := ⟨K, Homeomorph.refl _⟩

/-- Transport a triangulation by a homeomorphism. -/
def Triangulation.map (T : Triangulation X V) (e : X ≃ₜ Y) : Triangulation Y V :=
  ⟨T.complex, T.homeomorph.trans e⟩

/-- The weak and coordinate models agree on a finite complex. -/
def FiniteTriangulation.toTriangulation [Fintype V] (T : FiniteTriangulation X V) :
    Triangulation X V :=
  ⟨T.complex, (WeakRealization.finiteHomeomorph T.complex).trans T.homeomorph⟩

/-- A compact triangulated space admits a finite triangulation. -/
theorem Triangulation.finitelyTriangulable [CompactSpace X] (T : Triangulation X V) :
    FinitelyTriangulable X := by
  have := T.homeomorph.symm.compactSpace
  obtain ⟨n, L, ⟨e⟩⟩ := WeakRealization.exists_fin_realization T.complex
  exact ⟨n, ⟨⟨L, e.trans T.homeomorph⟩⟩⟩

/-- Any finite type of labels suffices to witness finite triangulability. -/
theorem FiniteTriangulation.finitelyTriangulable [Fintype V] (T : FiniteTriangulation X V) :
    FinitelyTriangulable X := by
  have := T.compactSpace
  exact T.toTriangulation.finitelyTriangulable

/-- The finite-coordinate realization is finitely triangulable. -/
theorem Realization.finitelyTriangulable [Fintype V] (K : PreAbstractSimplicialComplex V) :
    FinitelyTriangulable (Realization K) :=
  (FiniteTriangulation.self K).finitelyTriangulable

end TopologyByExample.PL

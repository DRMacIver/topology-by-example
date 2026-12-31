/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.Subdivision
public import TopologyByExample.Theorems.OrderRealizationCW

/-!
# Finite triangulations

A triangulation records an abstract simplicial complex and a
homeomorphism onto the prescribed space. A finite vertex type may
contain unused vertices. The resulting space is compact and has a
CW structure from the order complex of its faces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.PL

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {V : Type*} [Fintype V]

/-- A triangulation of `X` on a finite vertex type `V`. -/
structure FiniteTriangulation (X : Type*) [TopologicalSpace X] (V : Type*) [Fintype V] where
  /-- The abstract simplicial complex. -/
  complex : PreAbstractSimplicialComplex V
  /-- The chosen identification with its underlying space. -/
  homeomorph : Realization complex ≃ₜ X

/-- A space admitting a triangulation with finitely many vertices. -/
def FinitelyTriangulable (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ n : ℕ, Nonempty (FiniteTriangulation X (Fin n))

namespace FiniteTriangulation

/-- The tautological triangulation. -/
def self (K : PreAbstractSimplicialComplex V) : FiniteTriangulation (Realization K) V :=
  ⟨K, Homeomorph.refl _⟩

variable (T : FiniteTriangulation X V)

/-- Transport the triangulation along a homeomorphism. -/
def map (e : X ≃ₜ Y) : FiniteTriangulation Y V :=
  ⟨T.complex, T.homeomorph.trans e⟩

include T in
/-- A finite triangulation is a compact model. -/
theorem compactSpace : CompactSpace X := T.homeomorph.compactSpace

/-- The barycentric subdivision presents `X` as the order complex of its faces. -/
def subdivision [Fintype T.complex.faces] : McCord.Realization T.complex.faces ≃ₜ X :=
  (subdivisionHomeomorph T.complex).trans T.homeomorph

include T in
/-- The order cells of the barycentric subdivision give a CW structure. -/
theorem cwComplexSpace : CWComplexSpace X := by
  let := Fintype.ofFinite T.complex.faces
  exact (Homeomorph.cwComplexSpace_iff T.subdivision).mp inferInstance

end FiniteTriangulation

/-- The existence of a finite triangulation is a topological invariant. -/
theorem finitelyTriangulable_iff (e : X ≃ₜ Y) : FinitelyTriangulable X ↔ FinitelyTriangulable Y :=
  ⟨fun ⟨n, ⟨T⟩⟩ ↦ ⟨n, ⟨T.map e⟩⟩, fun ⟨n, ⟨T⟩⟩ ↦ ⟨n, ⟨T.map e.symm⟩⟩⟩

/-- A finitely triangulable space is compact. -/
theorem FinitelyTriangulable.compactSpace (h : FinitelyTriangulable X) : CompactSpace X :=
  let ⟨_, ⟨T⟩⟩ := h
  T.compactSpace

/-- A finitely triangulable space is a CW complex. -/
theorem FinitelyTriangulable.cwComplexSpace (h : FinitelyTriangulable X) : CWComplexSpace X :=
  let ⟨_, ⟨T⟩⟩ := h
  T.cwComplexSpace

end TopologyByExample.PL

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PuncturedDoubleProjection
public import TopologyByExample.Theorems.SimplexMaps

/-!
# Split injection on homology of a punctured double

Postcomposition with the coordinate projection gives a simplicial retraction
of the inclusion of the first copy. Consequently the original singular
homology is a summand in every degree and over any commutative ring.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open CategoryTheory Function Convexity Topology

namespace TopologyByExample.PuncturedDouble

open SimplexMaps

variable {X : Type*} [TopologicalSpace X] [T2Space X] [FirstCountableTopology X]
  [CompactSpace X] (p : X)

/-- The coordinate projection takes singular simplices to singular simplices. -/
theorem simplex_coord : ContinuousGeneratedBy Simplex (coord : PuncturedDouble p → X) := by
  intro n f
  have := locallyPathConnected n
  have : FirstCountableTopology (Simplex n) :=
    (StdSimplex.isEmbedding_toFun_comp_weights ℝ _).firstCountableTopology
  exact continuous_coord_comp f.continuous

/-- A left inverse to the map on singular homology induced by the first copy. -/
theorem homology_leftInverse (R : Type) [CommRing R] (n : ℕ) :
    LeftInverse (homologyMap R (simplex_coord p) n).hom
      (singularHomologyMap R ⟨core, continuous_core⟩ n).hom := by
  have h := homologyMap_comp R (simplex_coord p) continuous_core.continuousGeneratedBy n
  have e : homologyMap R ((simplex_coord p).comp continuous_core.continuousGeneratedBy) n =
      𝟙 (SingularHomology R X n) :=
    homologyMap_id R n
  exact fun x ↦ congrArg (fun k ↦ k.hom x) (h.symm.trans e)

/-- The first copy induces split injections over every coefficient ring. -/
theorem injective_homology (R : Type) [CommRing R] (n : ℕ) :
    Injective (singularHomologyMap R (⟨core, continuous_core⟩ : C(X, PuncturedDouble p)) n).hom :=
  (homology_leftInverse p R n).injective

/-- Vanishing of the first integral homology is reflected by the punctured double. -/
theorem reflects_trivialFirstHomology (h : TrivialFirstHomologySpace (PuncturedDouble p)) :
    TrivialFirstHomologySpace X := by
  have := h.out
  exact ⟨(injective_homology p ℤ 1).subsingleton⟩

end TopologyByExample.PuncturedDouble

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubePiPivot

/-!
# Fundamental groups of the order of disjoint faces

With at least four ghosts, the first projection and the section determined
by a ghost give inverse equivalences of fundamental groupoids. In particular,
the order complex of disjoint pairs has the same fundamental groups as the
finite space of nonempty faces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWTube

open Topology CategoryTheory Pivot

attribute [local instance] Pivot.upperPartial

variable {V : Type} (K : Complex V) (hg : Ghosts K 4)

/-- The projection on fundamental groupoids, with quasi-inverse given by the section. -/
def groupoidEquiv :
    FundamentalGroupoid (WithUpperSet (Pairs K)) ≌
      FundamentalGroupoid (WithUpperSet (Faces K)) := by
  apply CategoryTheory.Equivalence.mk (FundamentalGroupoid.map (projection K))
    (FundamentalGroupoid.map (sectionMap K hg))
  · rw [← FundamentalGroupoid.map_comp]
    exact Arrows.comparison (replace K hg) (replace_mono K hg) (move hg) (move_natural hg)
  · have h : (projection K).comp (sectionMap K hg) = ContinuousMap.id _ := rfl
    rw [← FundamentalGroupoid.map_comp, h, FundamentalGroupoid.map_id]

include hg in
/-- At every basepoint the projection induces an isomorphism of fundamental groups. -/
theorem projection_bijective (x : WithUpperSet (Pairs K)) :
    Function.Bijective (FundamentalGroup.map (projection K) x) :=
  ((groupoidEquiv K hg).fullyFaithfulFunctor.mulEquivEnd (FundamentalGroupoid.mk x)).bijective

include hg in
/-- The section and its comparison paths give path connectedness of the pair order. -/
theorem pair_pathConnected [PathConnectedSpace (WithUpperSet (Faces K))] :
    PathConnectedSpace (WithUpperSet (Pairs K)) := by
  refine ⟨Nonempty.map (sectionMap K hg) PathConnectedSpace.nonempty, fun x y ↦ ?_⟩
  let p := PathConnectedSpace.somePath (projection K x) (projection K y)
  have h := (groupoidEquiv K hg).fullyFaithfulFunctor.map_surjective
    (X := FundamentalGroupoid.mk x) (Y := FundamentalGroupoid.mk y)
  obtain ⟨q, -⟩ := h (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk p))
  exact ⟨Quotient.out q⟩

variable [Fintype V]

include hg in
/-- Path connectedness of the faces suffices for that of the realisation. -/
theorem pathConnected [PathConnectedSpace (WithUpperSet (Faces K))] :
    PathConnectedSpace (Space K) :=
  McCord.Realization.pathConnectedSpace_iff.mpr (pair_pathConnected K hg)

/-- McCord's comparison followed by the first projection on fundamental groups. -/
def piEquiv (x : Space K) :
    FundamentalGroup (Space K) x ≃*
      FundamentalGroup (WithUpperSet (Faces K)) (projection K (McCord.Realization.comparison x)) :=
  (McCord.Realization.fundamentalGroupMulEquiv x).trans
    (MulEquiv.ofBijective _ (projection_bijective K hg _))

end TopologyByExample.CWTube

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0SmallJoined
public import TopologyByExample.Wip.FiniteT0SeamEmbedding
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The circle at the top of a joined order is injective on fundamental groups

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.SmallOrders

open Function Pi1Cert.Examples DoubleCylinder PerfectWedge

/-- Projection from a joined order through the bundle retraction. -/
noncomputable def joinedProjection : C(HomologyCert.Joined154.code.Space, sphere.Space) :=
  (continuousMap (retractLeft sphereCircle bundleCircle projectCircle split)).comp
    (homeomorphOfOrderIso joinedIso).symm.toContinuousMap

theorem joinedProjection_seam (x : circle4Code.Space) :
    joinedProjection (label (mid x)) = sphereCircle x := by
  let e := homeomorphOfOrderIso joinedIso
  change retractLeft sphereCircle bundleCircle projectCircle split (e.symm (e (mid x))) = _
  rw [e.symm_apply_apply]
  rfl

theorem seam_injection {B D : Type} [TopologicalSpace B] [TopologicalSpace D]
    (i : C(B, D)) (e : circle4Code.Space ≃ₜ B) (p : D ≃ₜ HomologyCert.Joined154.code.Space)
    (coh : ∀ x, p (i (e x)) = label (mid x)) (y : B) :
    Injective (FundamentalGroup.map i y) := by
  have := circle4_pathConnectedSpace
  have := e.surjective.pathConnectedSpace e.continuous
  have := Seifert.sphere_aspherical
  obtain ⟨x,u,hu⟩ := Sheets.detected
  let f := joinedProjection.comp p.toContinuousMap
  have eq : f.comp (i.comp e.toContinuousMap) = continuousMap sphereCircle := by
    apply ContinuousMap.ext
    intro z
    change joinedProjection (p (i (e z))) = sphereCircle z
    rw [coh, joinedProjection_seam]
  have inj := circle_injective _ x u hu
  rw [← eq] at inj
  apply move_injection i (e x) y
  have sur := (AsphericalUnion.bijective_map_homeomorph e x).2
  intro a b he
  obtain ⟨v,rfl⟩ := sur a
  obtain ⟨w,rfl⟩ := sur b
  apply congrArg (FundamentalGroup.map e.toContinuousMap x)
  apply inj
  have comp (q : FundamentalGroup circle4Code.Space x) :
      FundamentalGroup.map (f.comp (i.comp e.toContinuousMap)) x q =
        FundamentalGroup.map f _ (FundamentalGroup.map i _
          (FundamentalGroup.map e.toContinuousMap x q)) := by
    obtain ⟨q⟩ := q
    refine Quotient.inductionOn q fun γ ↦ ?_
    rfl
  rw [comp, comp]
  exact congrArg (FundamentalGroup.map f _) he

assert_standard_axioms seam_injection

end TopologyByExample.FinitePoset.SmallOrders

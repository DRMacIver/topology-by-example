/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Diagram
public import TopologyByExample.Spaces.MarkedTriangle.Restricted

/-!
# The marked triangle cover and its product cover

Both groups act by restriction of the action on the pair of
hyperbolic planes. Their quotients have finite CW structures
and the same contractible universal covering space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Marked

open PairedPlanes

instance action : MulAction Gamma Cover := MulAction.compHom Cover into

instance productAction : MulAction (K × J) Cover := MulAction.compHom Cover product

instance continuous_action : ContinuousConstSMul Gamma Cover :=
  ⟨fun g ↦ continuous_const_smul (into g)⟩

instance continuous_product : ContinuousConstSMul (K × J) Cover :=
  ⟨fun g ↦ continuous_const_smul (product g)⟩

/-- The four-manifold of the marked fibre product. -/
abbrev Space := Restricted Gamma

/-- Its finite cover corresponding to the product of the kernels. -/
abbrev SurfacePair := Restricted (K × J)

/-- The universal covering map of the marked space. -/
def project : Cover → Space := Quotient.mk _

/-- The universal covering map of the product cover. -/
def projectPair : Cover → SurfacePair := Quotient.mk _

theorem covering : IsQuotientCoveringMap project Gamma :=
  (restricted into into_injective fun _ _ ↦ rfl).1

theorem t2 : T2Space Space := (restricted into into_injective fun _ _ ↦ rfl).2

theorem finite : CompactSpace Space ∧ CWComplexSpace Space :=
  restricted_cw into into_injective (fun _ _ ↦ rfl) cocompact

theorem coveringPair : IsQuotientCoveringMap projectPair (K × J) :=
  (restricted (into.comp product) (into_injective.comp product_injective)
    fun _ _ ↦ rfl).1

theorem finitePair : CompactSpace SurfacePair ∧ CWComplexSpace SurfacePair :=
  restricted_cw (into.comp product) (into_injective.comp product_injective)
    (fun _ _ ↦ rfl) product_cocompact

theorem pathConnected : PathConnectedSpace Space := by
  have := contractible
  exact covering.surjective.pathConnectedSpace covering.continuous

theorem connected : ConnectedSpace Space := by
  have := pathConnected
  infer_instance

theorem aspherical : AsphericalSpace Space :=
  LabelCover.aspherical_of_cover covering contractible

/-- Identify the fundamental group at any base point with the marked fibre product. -/
def fundamentalGroup (x : Space) : Gamma ≃* FundamentalGroup Space x :=
  (LabelCover.group_of_cover covering contractible x).some

end TopologyByExample.TriangleGroups.Marked

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart02
public import TopologyByExample.Wip.FiniteT0FullHigmanAsphericalTop
public import TopologyByExample.Wip.FiniteT0ReductionAsphericalHomology

/-!
# The Euler number obstruction for Higman's group

The finite Higman model is aspherical and has Euler number one. A path-connected
finite T₀ space with the same fundamental group and a different Euler number
therefore fails asphericity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FinitePoset.HigmanAspherical

open Pi1Cert GroupCert GroupCert.Examples

/-- An aspherical finite T₀ space with Higman's fundamental group has Euler number one. -/
theorem eulerNumber_eq_one_of_aspherical_of_higmanPres
    {X : Type} [TopologicalSpace X] [Finite X] [T0Space X] [PathConnectedSpace X]
    [AsphericalSpace X] (x : X) (e : FundamentalGroup X x ≃* higmanPres.Group) :
    FiniteT0.eulerNumber X = 1 := by
  let y := wedgeHopEmb (TreeData.rootPoint wedgeTree_check)
  let eY := (hopPi1 y).trans higmanPresEquiv.symm
  have he := eulerNumber_eq_of_aspherical_of_fundamentalGroupMulEquiv
    (regularUniversalCoverOfFiniteT0 x) (regularUniversalCoverOfFiniteT0 y) (e.trans eY.symm)
  rw [Code.eulerNumber_space] at he
  exact he.trans (by decide +kernel)

/-- An Euler number other than one rules out asphericity for this fundamental group. -/
theorem not_aspherical_of_higmanPres_of_eulerNumber_ne_one
    {X : Type} [TopologicalSpace X] [Finite X] [T0Space X] [PathConnectedSpace X]
    (x : X) (e : FundamentalGroup X x ≃* higmanPres.Group)
    (hχ : FiniteT0.eulerNumber X ≠ 1) : ¬ AsphericalSpace X := by
  intro h
  let _ := h
  exact hχ (eulerNumber_eq_one_of_aspherical_of_higmanPres x e)

assert_standard_axioms not_aspherical_of_higmanPres_of_eulerNumber_ne_one

end TopologyByExample.FinitePoset.HigmanAspherical

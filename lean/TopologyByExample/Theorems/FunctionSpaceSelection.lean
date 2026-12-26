/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpDevelopable
public import TopologyByExample.Theorems.CpBoolCover
public import TopologyByExample.Theorems.PSpaceGroupable

/-!
# Cover properties and pointwise function spaces

The γ-property on zero-dimensional domains is detected by convergence into any
nontrivial metrizable target. A nonconstant path gives the reverse
direction on completely regular domains.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample

open SelectionPrinciples Develop

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- For developable targets the γ property of the domain suffices. -/
theorem PointwiseFunctionSpace.frechet_of_omegaGamma (h : OmegaGamma X) (hy : Developable Y) :
    FrechetUrysohnSpace (PointwiseFunctionSpace X Y) :=
  PointwiseFunctionSpace.frechet_of_gerlitsNagy_developable (selectionS1_of_omegaGamma h)

/-- If the target admits a nonconstant path, pointwise Fréchet convergence
on a completely regular domain forces the γ property. -/
theorem PointwiseFunctionSpace.gamma_or_totallyPathDisconnected
    (hx : CompletelyRegularSpace X)
    (hy : T1Space Y) (h : FrechetUrysohnSpace (PointwiseFunctionSpace X Y)) :
    OmegaGamma X ∨ TotallyPathDisconnectedSpace Y :=
  or_iff_not_imp_right.mpr fun hp ↦ PointwiseFunctionSpace.omegaGamma_of_frechet hp h

/-- A nontrivial metrizable target detects the γ property of a zero-dimensional domain. -/
theorem PointwiseFunctionSpace.gamma_or_subsingleton (hx : ZeroDimensionalSpace X)
    (hy : MetrizableSpace Y) (h : FrechetUrysohnSpace (PointwiseFunctionSpace X Y)) :
    OmegaGamma X ∨ Subsingleton Y := by
  rcases subsingleton_or_nontrivial Y with hs | hn
  · exact Or.inr hs
  exact Or.inl (omegaGamma_of_selectionS1
    (PointwiseFunctionSpace.frechet_iff_gerlitsNagy_of_zeroDimensional.mp h))

end TopologyByExample

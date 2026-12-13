/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Aspherical.TorusCover

/-!
# The finite aspherical abelian comparison

Apply the connected torus comparison to the clopen path components and
sum their rational Betti numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.FiniteT0

variable {X : Type*} [TopologicalSpace X]

private theorem abelianFundamentalGroup_pathComponent [LocallyPathConnectedSpace X]
    [h : AbelianFundamentalGroupSpace X] (x : X) :
    AbelianFundamentalGroupSpace (pathComponent x) := by
  let : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  refine ⟨fun y a b ↦ ?_⟩
  let z : pathComponent x := ⟨x, mem_pathComponent_self x⟩
  let e := (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected y z).trans
    (pathComponentFundamentalGroupEquiv x)
  apply e.injective
  simpa only [map_mul] using h.out x (e a) (e b)

/-- The rational homology of each component of a finite aspherical T₀ space
with abelian fundamental groups is the rational homology of a torus. -/
theorem rationalTorusBettiProfiles_of_aspherical_abelian [Finite X] [T0Space X]
    [hA : AsphericalSpace X] [AbelianFundamentalGroupSpace X] :
    RationalTorusBettiProfiles X := by
  classical
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := isUpperSet_specializationOrder X
  have comparison (c : ZerothHomotopy X) : ∃ r : ℕ,
      ∀ n, Nonempty (SingularHomology ℚ (pathComponentFiber c) n ≃ₗ[ℚ]
        SingularHomology ℚ (ProductOfCircles r) n) := by
    obtain ⟨x, rfl⟩ := ZerothHomotopy.mk_surjective c
    rw [pathComponentFiber_mk]
    let : PathConnectedSpace (pathComponent x) :=
      isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
    let : AsphericalSpace (pathComponent x) := asphericalSpace_of_isClopen
      (IsClopen.pathComponent x) hA
    let : AbelianFundamentalGroupSpace (pathComponent x) := abelianFundamentalGroup_pathComponent x
    obtain ⟨r, _, hr⟩ := exists_rationalHomologyEquiv_productOfCircles
      (⟨x, mem_pathComponent_self x⟩ : pathComponent x)
    exact ⟨r, hr⟩
  choose r hr using comparison
  refine ⟨r, fun c n ↦ ?_⟩
  obtain ⟨e⟩ := hr c n
  let : Module.Finite ℚ (SingularHomology ℚ (ProductOfCircles (r c)) n) :=
    productOfCircles_finiteHomology _ _
  exact ⟨Module.Finite.equiv e.symm, e.finrank_eq.trans (rationalBetti_productOfCircles _ _)⟩

end TopologyByExample.FiniteT0

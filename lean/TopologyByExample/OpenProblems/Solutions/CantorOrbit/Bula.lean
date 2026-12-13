/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.CantorOrbit.Fine
public import TopologyByExample.OpenProblems.Solutions.CantorOrbit.Fourier
public import TopologyByExample.OpenProblems.Solutions.CantorOrbit.Zero
public import TopologyByExample.OpenProblems.Solutions.CantorOrbit.Quotient

/-!
# An open map with Cantor fibers and no two disjoint closed sections

Take the product of the antipodal projections on spheres of dimensions
`1, 2, 4, 8, …`. For each real function on the domain, some fiber is a set
of constancy. Thus a single function cannot map every fiber onto the interval.
Also two disjoint closed sets meeting every fiber would admit a continuous
function with values zero and one on the two sets.

On a finite block the nonconstant Walsh coefficients of a function on a sign
orbit transform by the corresponding characters. At some point these
coefficients all vanish simultaneously. Compactness then gives constancy
on an infinite orbit from the closed conditions for the finite blocks.

This is Dranishnikov's example from *A fibration that does not accept two disjoint
many-valued sections* (1990), Theorem 1, as described by Gutev in *Selections and
Higher Separation Axioms* (2020), §6.5. The argument here uses ordered simplices
and a count of sign changes modulo two.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

open Set

/-- Each continuous real function on the finite product is constant on a sign orbit. -/
theorem finite_orbit : FiniteOrbitProperty :=
  finite_of_zero (commonZero_of_fine fine_chains)

/-- Every continuous real function on the countable product is constant on
one entire fiber of the same open map. -/
theorem constant_fiber {u : SphereProduct → ℝ} (hu : Continuous u) :
    ∃ y : OrbitSpace, ∀ a b : SphereProduct, orbitProjection a = y →
      orbitProjection b = y → u a = u b := by
  obtain ⟨x, hx⟩ := exists_constant_sign_orbit finite_orbit hu
  refine ⟨orbitProjection x, ?_⟩
  intro a b ha hb
  obtain ⟨e, rfl⟩ := orbitProjection_eq_iff.mp ha.symm
  obtain ⟨e', rfl⟩ := orbitProjection_eq_iff.mp hb.symm
  exact (hx e).trans (hx e').symm

/-- Buła's interval question has a negative answer, even for a product of double covers. -/
theorem not_1605 : ¬ Opit1GeneralContinuaAlgCp.BulaOpenCantorFiberMapSurjectiveIntervalFunction :=
  not_bula finite_orbit

/-- There need not exist two disjoint closed sets mapping onto the target, even when
every fiber is a Cantor space. -/
theorem not_2239 :
    ¬ PearlTopologyProceedings2.Lewis166BulaOpenMapInfiniteFibersDisjointClosedOntoSubsets := by
  intro h
  have hinf (y : OrbitSpace) : (orbitProjection ⁻¹' {y}).Infinite := by
    obtain ⟨e⟩ := orbitProjection_fiber_cantor y
    exact infinite_coe_iff.mp (Infinite.of_injective e.symm e.symm.injective)
  obtain ⟨F, H, hF, hH, hd, hf, hh⟩ := h SphereProduct OrbitSpace orbitProjection
    inferInstance inferInstance inferInstance inferInstance continuous_orbitProjection
    isOpenMap_orbitProjection orbitProjection_surjective hinf
  obtain ⟨u, h₀, h₁, _⟩ := exists_continuous_zero_one_of_isClosed hF hH hd
  obtain ⟨y, hy⟩ := constant_fiber u.continuous
  obtain ⟨a, ha, ea⟩ := show y ∈ orbitProjection '' F from hf.symm ▸ mem_univ _
  obtain ⟨b, hb, eb⟩ := show y ∈ orbitProjection '' H from hh.symm ▸ mem_univ _
  exact zero_ne_one ((h₀ ha).symm.trans ((hy a b ea eb).trans (h₁ hb)))

end TopologyByExample.OpenProblems.Solutions.CantorOrbit

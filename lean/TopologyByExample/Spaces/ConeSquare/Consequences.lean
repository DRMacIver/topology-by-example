/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ConeSquare.Higman
public import TopologyByExample.Theorems.ConeSquare.Powers
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Further properties of the nonhomogeneous cone

The square homeomorphism supplies a retraction of the Hilbert cube onto
a copy of the cone. This gives fixed points and pointed contractions.
In the other direction the base contains a closed Hilbert cube, so
the cone is strongly infinite dimensional.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

open ContinuousMap

namespace Higman

/-- Every finite power from the square on is a Hilbert cube. -/
theorem higher_powers (n : ℕ) : Nonempty ((Fin (n + 2) → Space) ≃ₜ Q) :=
  finite_power square n

/-- The countable power is also a Hilbert cube. -/
theorem countable_power_cube : Nonempty ((ℕ → Space) ≃ₜ Q) := countable_power square

/-- The product with the Hilbert cube is a Hilbert cube. -/
theorem factor : Nonempty (Space × Q ≃ₜ Q) := factor_of_square square

/-- Each continuous self-map has a fixed point. -/
theorem fixed_point : FixedPointProperty Space := by
  obtain ⟨e⟩ := square
  have hp : FixedPointProperty (Space × Space) :=
    (Homeomorph.fixedPointProperty_iff e).mpr PolishSpaces.fixedPointProperty_hilbertCube
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨p, he⟩ := hp.out (fun x ↦ (f x.1, vertex))
    ((hf.comp continuous_fst).prodMk continuous_const)
  exact ⟨p.1, congrArg Prod.fst he⟩

/-- Interpolating in the square and projecting back gives a contraction
relative to each chosen point. -/
theorem pointed (x : Space) :
    (ContinuousMap.id Space).HomotopicRel (ContinuousMap.const Space x) {x} := by
  obtain ⟨e⟩ := square
  let i := fun y ↦ e (y, vertex)
  let r := fun z ↦ (e.symm z).1
  have hi : Continuous i := e.continuous.comp (continuous_id.prodMk continuous_const)
  have hr : Continuous r := e.symm.continuous.fst
  have he (y : Space) : r (i y) = y := congrArg Prod.fst (e.symm_apply_apply _)
  let H := fun z : I × Space ↦ fun n ↦ Icc.convexComb (i z.2 n) (i x n) z.1
  have hH : Continuous H := continuous_pi fun n ↦ Icc.continuous_convexComb_prod.comp
    (((continuous_apply n).comp (hi.comp continuous_snd)).prodMk
      (continuous_const.prodMk continuous_fst))
  refine ⟨{ toFun := r ∘ H
            continuous_toFun := hr.comp hH
            map_zero_left := fun y ↦ ?_
            map_one_left := fun y ↦ ?_
            prop' := ?_ }⟩
  · exact (congrArg r (funext fun n ↦ Icc.convexComb_zero (i y n) (i x n))).trans (he y)
  · exact (congrArg r (funext fun n ↦ Icc.convexComb_one (i y n) (i x n))).trans (he x)
  · rintro t y (rfl : y = x)
    exact (congrArg r (funext fun n ↦ Icc.convexComb_eq (i y n) t)).trans (he y)

/-- A fixed direction at height one embeds the Hilbert cube as a closed
subset of the cone. -/
theorem contains_cube : ∃ f : Q → Space, IsClosedEmbedding f := by
  have := FinitePoset.Pi1Cert.Examples.acyclic84_pathConnectedSpace.nonempty
  let c := FiniteModel.presentation FinitePoset.Pi1Cert.Examples.acyclic84Code.Space
  obtain ⟨⟨k, _⟩⟩ := c.nonempty
  let f := fun q : Q ↦ c.point (1, k, q)
  have hf : Continuous f := c.continuous.comp
    (continuous_const.prodMk (continuous_const.prodMk continuous_id))
  refine ⟨f, hf.isClosedEmbedding fun q r h ↦ ?_⟩
  exact congrArg (fun z ↦ z.2.2) (c.unique _ _ h one_ne_zero)

/-- The embedded cube gives distinct points. -/
theorem nontrivial : Nontrivial Space := by
  obtain ⟨_, hf⟩ := contains_cube
  exact hf.injective.nontrivial

/-- The cone is strongly infinite dimensional. -/
theorem strong_dimension : ¬WeaklyInfiniteDimensionalSpace Space := by
  obtain ⟨_, hf⟩ := contains_cube
  intro h
  exact PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
    (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding hf)

end Higman

end TopologyByExample.ConeSquare

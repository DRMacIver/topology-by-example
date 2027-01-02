/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Size
public import TopologyByExample.Forcing.Mathias.Model
import TopologyByExample.Forcing.Iteration.PowerBounds

/-!
# A Mathias extension with a counterexample to V

Start from CH with more than `ℵ₂` subsets of `ω₁`. The countable support iteration
of Mathias forcing makes the first uncountable cube sequentially compact and leaves
it larger than the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

open ProperIteration ProperPreservation

/-- Every generic extension by the iteration has the cube obstruction to V. -/
theorem mathias_not_V (M : CTM.{u}) (hCH : CHIn M.carrier)
    (hp : ¬ HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier)) {G : Set ZFSet.{u}} (hG : IsGeneric (mathiasIterPoset M) G) :
    let N := (M.extend _ hG).carrier
    ¬ PowerAleph1EqContinuumIn N ∧ ¬ SplittingNumberEqAleph1In N ∧ ¬ Internal.V N := by
  have hc := Mathias.continuumEqAleph2In M hG hCH
  have hs := Mathias.not_splittingNumberEqAleph1In M hG hCH
  have hl := not_powerAleph1EqContinuumIn_of_extension M _ hG (csIter_alephNatIn_eq _ hCH
    (mathiasIterSpec_allProper M) (mathiasIterSpec_isoFixed M) hG) hc.2 hp
  exact ⟨hl, hs, not_V_of_large_sequential_cube hl hs⟩

/-- A transitive model in which V fails, witnessed by the cube. -/
theorem exists_ctm_not_V :
    ∃ N : CTM.{u}, ¬ PowerAleph1EqContinuumIn N.carrier ∧ ¬ SplittingNumberEqAleph1In N.carrier ∧
      ¬ Internal.V N.carrier := by
  obtain ⟨M, hCH, -, hp⟩ := exists_ctm_ch_large_power.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (mathiasIterPoset M) (mathiasIterPoset M).one_mem_P
  exact ⟨M.extend _ hG, mathias_not_V M hCH hp hG⟩

end TopologyByExample.Forcing.InternalCube

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.HSpaceHopfFinite
public import TopologyByExample.Theorems.HSpaceEulerCharacteristic

/-!
# Vanishing Euler characteristic for semilocally contractible H-spaces

A uniform bound on the multiplicity of neighbourhood refinements over
finite unions of simplex images gives finite total homology over each
field. The graded trace argument then applies over the rationals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter

namespace TopologyByExample.CWComplexes

open Hopf Hopf.Split

variable {X : Type*} [TopologicalSpace X] [PathPreconnectedSpace X]
  [h : AdmitsHSpaceStructure X] {b : ℕ}

/-- The Euler characteristic over an arbitrary field is defined under
a uniform multiplicity bound over finite families of simplices. -/
theorem hSpace_hasEuler_of_supports (K : Type) [Field K]
    (hs : LocalHomotopy.SemiContractible X) (hb : BoundedSupports X b) :
    ∃ z, HasEulerOver K X z := by
  let : Coefficients := ⟨K, inferInstance⟩
  obtain ⟨hX⟩ := h.out
  let : HSpace X := hX
  have : Nonempty X := ⟨HSpace.e⟩
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  obtain ⟨s⟩ := exists_split X
  have := s.finite_of_refinements hs hb
  exact s.hasEuler_of_range

/-- Positive rational homology forces the Euler characteristic to vanish. -/
theorem hSpace_euler_of_supports (hs : LocalHomotopy.SemiContractible X)
    (hn : ¬ RationallyAcyclicSpace X) (hb : BoundedSupports X b) :
    EulerCharacteristicZeroSpace X := by
  have : Nonempty X := admitsHSpaceStructure_nonempty
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  obtain ⟨z, hz⟩ := hSpace_hasEuler_of_supports ℚ hs hb
  have hzero : (z : ℚ) = 0 := by
    apply euler_in_field ℚ hz
    by_contra! hzero
    exact hn ⟨inferInstance, hzero⟩
  have h0 : z = 0 := by exact_mod_cast hzero
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hz.value.and hz.bounded)
  exact ⟨N + 1, fun n hn ↦ (hN n (by omega)).2, hz.finite, (hN N le_rfl).1.trans h0⟩

end TopologyByExample.CWComplexes

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfCap
public import TopologyByExample.Theorems.CWHopfDetect
public import TopologyByExample.Theorems.CWHopfEuler
import Mathlib.Algebra.Field.ZMod
public import TopologyByExample.Theorems.CWCoverEulerMod
public import TopologyByExample.Theorems.CWCoverEulerHSpace
public import TopologyByExample.Theorems.AlgebraicTopology.Hurewicz
public import TopologyByExample.Theorems.CWAspherical


/-!
# The Euler characteristic of a compact connected H-space

In the first nonzero positive degree, multiplication by a class and cap product
by a dual class have graded commutator equal to the identity. The alternating
trace of a graded commutator vanishes. This argument needs no associativity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- **Acyclic simply connected spaces are aspherical**, a consequence of the Hurewicz theorem
(`TopologyByExample.hurewiczAcyclic`), stated with instance hypotheses. -/
theorem asphericalSpace_of_acyclic_simplyConnected {X : Type*} [TopologicalSpace X]
    [AcyclicSpace X] [SimplyConnectedSpace X] : AsphericalSpace X :=
  hurewiczAcyclic X ‹_› ‹_›

end TopologyByExample

namespace TopologyByExample.CWComplexes

open Hopf

variable {X : Type*} [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X]
    [PreconnectedSpace X] [AdmitsHSpaceStructure X]

omit [CompactSpace X] in
private theorem euler_cast (K : Type) [Field K] {z : ℤ} (hz : HasEulerOver K X z)
    (h : ∃ n, 0 < n ∧ ¬Subsingleton (SingularHomology K X n)) : (z : K) = 0 := by
  let : Coefficients := ⟨K, inferInstance⟩
  obtain ⟨hX⟩ := AdmitsHSpaceStructure.out (X := X)
  let : HSpace X := hX
  have : Nonempty X := ⟨HSpace.e⟩
  have : PathConnectedSpace X := cw_connected_nonempty_pathConnected
  obtain ⟨s⟩ := exists_split X
  have heuler := hz
  obtain ⟨m, hm, hl, z, hz, hp, u, huz, hu⟩ := s.detect h
  refine s.euler ⟨m, hm, s.raise z, s.lower u, fun _ x hx _ ↦ ?_, fun _ x hx _ ↦ ?_,
    s.commutator hm hl hz hp huz hu⟩ heuler
  · exact ⟨s.raise_mem hz hx, s.raise_fixed _ _⟩
  · obtain ⟨hd, hv⟩ := s.lower_mem hu hx
    exact ⟨hd, s.lower_fixed _ _, hv⟩

/-- The rational Euler characteristic vanishes in the presence of positive
rational homology. -/
theorem cw_compact_connected_hSpace_not_rationallyAcyclic_eulerZero
    (h : ¬RationallyAcyclicSpace X) : EulerCharacteristicZeroSpace X := by
  obtain ⟨hX⟩ := AdmitsHSpaceStructure.out (X := X)
  let : HSpace X := hX
  have : Nonempty X := ⟨HSpace.e⟩
  have : PathConnectedSpace X := cw_connected_nonempty_pathConnected
  obtain ⟨z, he⟩ := cw_compact_hasEuler_all X
  have hz := he ℚ
  have hzero : (z : ℚ) = 0 := by
    apply euler_cast ℚ hz
    by_contra! hn
    exact h ⟨inferInstance, hn⟩
  have h0 : z = 0 := by exact_mod_cast hzero
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (hz.value.and hz.bounded)
  exact ⟨N + 1, fun n hn ↦ (hN n (by omega)).2, hz.finite, (hN N le_rfl).1.trans h0⟩

/-- If rational homology is trivial in positive degrees, then so is homology
over every prime field. This rules out torsion in integral homology. -/
theorem cw_compact_hSpace_rationallyAcyclic_contractible [h : RationallyAcyclicSpace X] :
    ContractibleSpace X := by
  have := cw_compact_finitelyGeneratedHomology (X := X)
  have := cw_rationallyAcyclic_hSpace_simplyConnected (X := X)
  have ha : AcyclicSpace X := by
    apply rationallyAcyclic_acyclic_of_mod_primes
    intro p hp m
    by_contra hn
    obtain ⟨z, he⟩ := cw_compact_hasEuler_all X
    have h1 := (he ℚ).unique HasEulerOver.of_acyclic
    have h0 := euler_cast (ZMod p) (he (ZMod p)) ⟨m + 1, Nat.succ_pos m, hn⟩
    simp [h1] at h0
  have : AsphericalSpace X := asphericalSpace_of_acyclic_simplyConnected
  exact cw_simplyConnected_aspherical_contractible

/-- A noncontractible compact connected CW H-space has Euler characteristic zero. -/
theorem cw_compact_connected_hSpace_not_contractible_eulerZero
    (h : ¬ContractibleSpace X) : EulerCharacteristicZeroSpace X :=
  cw_compact_connected_hSpace_not_rationallyAcyclic_eulerZero
    fun _ ↦ h cw_compact_hSpace_rationallyAcyclic_contractible

end TopologyByExample.CWComplexes

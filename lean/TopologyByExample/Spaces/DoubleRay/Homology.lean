/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay.Bands
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.ContractibleAttachmentHomology

/-!
# Homology of the closed base with contractible wings

The pole-free part retracts to the base. The addition of each cap preserves
homology, since the cap and its intersection with the previous open set
are contractible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.DoubleRay

variable {X W : Type} [TopologicalSpace X] [TopologicalSpace W]
  (q : Link W X) [ContractibleSpace W]

/-- Attaching the two caps preserves homology in every degree. -/
def homology (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R X n ≃ₗ[R] SingularHomology R (Space q) n := by
  have := cap_contractible q false
  have := cap_contractible q true
  have := overlap_contractible q false
  have := overlap_contractible q true
  exact (homotopyEquivSingularHomologyEquiv R (coreEquiv q).symm n).trans
    (homologyEquivOfTwoContractibleAttachments R (band_open isOpen_univ)
      (cap_open false) (cap_open true) (cap_disjoint q) (cover q) n)

/-- The Euler sum and its finiteness hypotheses pass to the larger space. -/
theorem euler (h : EulerCharacteristicZeroSpace X) :
    EulerCharacteristicZeroSpace (Space q) := by
  obtain ⟨N, hv, hf, hs⟩ := h
  refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
  · have := hv n hn
    exact (homology q ℚ n).symm.toEquiv.subsingleton
  · have := hf n
    exact Module.Finite.equiv (homology q ℚ n)
  · convert hs using 2 with n _
    rw [(homology q ℚ n).finrank_eq]

/-- A path connected extension of an acyclic base is acyclic. -/
theorem acyclic (h : AcyclicSpace X) [PathConnectedSpace (Space q)] :
    AcyclicSpace (Space q) := by
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  have := h.vanish n hn
  exact (homology q ℤ n).symm.toEquiv.subsingleton

/-- Torsion freeness passes to the integral homology of the new space. -/
theorem torsionFree (h : TorsionFreeHomologySpace X) :
    TorsionFreeHomologySpace (Space q) := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  apply (homology q ℤ n).symm.injective
  rw [map_zero]
  exact h.out n _ k hk (by rw [← map_nsmul, hx, map_zero])

/-- Failure of finite generation passes from the closed base. -/
theorem not_fg_homology (h : ¬FinitelyGeneratedHomologySpace X) :
    ¬FinitelyGeneratedHomologySpace (Space q) := by
  intro hg
  apply h
  obtain ⟨N, hv⟩ := hg.bounded
  refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hv n hn
    exact (homology q ℤ n).toEquiv.subsingleton
  · have := hg.fg n
    exact Module.Finite.equiv (homology q ℤ n).symm

end TopologyByExample.DoubleRay

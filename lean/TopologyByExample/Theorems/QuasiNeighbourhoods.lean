/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiLocal
public import TopologyByExample.Theorems.QuasiQuotients
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.QuotientSobriety

/-!
# Local versions of the game criterion

Pass to the Kolmogorov quotient on second countable open patches, then
use locality of quasi-sobriety and of convergent play.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample

namespace ConvergentlyStronglyChoquetSpace

variable {X : Type*} [TopologicalSpace X]

private theorem patch [h : LocallySecondCountableSpace X] (x : X) :
    ∃ U : Set X, x ∈ U ∧ IsOpen U ∧ SecondCountableTopology U := by
  obtain ⟨S, hs, hS⟩ := h.out x
  exact ⟨interior S, mem_interior_iff_mem_nhds.mpr hs, isOpen_interior,
    (IsEmbedding.inclusion interior_subset).secondCountableTopology⟩

/-- A convergent strategy gives generic points under local second countability. -/
theorem quasiSober [LocallySecondCountableSpace X] (h : ConvergentlyStronglyChoquetSpace X) :
    QuasiSober X := by
  let S := {U : Set X | IsOpen U ∧ SecondCountableTopology U}
  have inst (U : S) : QuasiSober (U.val) := by
    have hq := QuasiPolishSpace.quotient_iff.mpr
      ⟨U.property.2, h.of_openEmbedding U.property.1.isOpenEmbedding_subtypeVal⟩
    exact KolmogorovQuotient.quasiSober_iff.mp hq.complete.sober.toQuasiSober
  refine quasiSober_of_open_cover S (fun U ↦ U.property.1) (sUnion_eq_univ_iff.mpr fun x ↦ ?_)
  obtain ⟨U, hx, ho, hc⟩ := patch x
  exact ⟨U, ⟨ho, hc⟩, hx⟩

/-- On locally compact locally second countable spaces quasi-sobriety suffices. -/
theorem of_locallyCompact [LocallySecondCountableSpace X] [LocallyCompactSpace X]
    [QuasiSober X] : ConvergentlyStronglyChoquetSpace X := by
  apply of_openCover
  intro x
  obtain ⟨U, hx, ho, hc⟩ := patch x
  have := ho.locallyCompactSpace
  have := ho.isOpenEmbedding_subtypeVal.quasiSober
  have : QuasiSober (SeparationQuotient U) := KolmogorovQuotient.quasiSober_iff.mpr ‹_›
  have : SoberSpace (SeparationQuotient U) := ⟨⟩
  have : SecondCountableTopology (SeparationQuotient U) :=
    SeparationQuotient.isOpenQuotientMap_mk.secondCountableTopology
  have : LocallyCompactSpace (SeparationQuotient U) :=
    SeparationQuotient.isOpenQuotientMap_mk.locallyCompactSpace
  exact ⟨U, hx, ho, (QuasiPolishSpace.quotient_iff.mp QuasiPolishSpace.of_locallyCompact).2⟩

/-- Doubling all points leaves convergent play unchanged. -/
theorem indiscreteDouble_iff :
    ConvergentlyStronglyChoquetSpace (IndiscreteDouble X) ↔ ConvergentlyStronglyChoquetSpace X :=
  quotient_iff.symm.trans ((invariant (IndiscreteDouble.separationQuotientEquiv X)).trans
    quotient_iff)

/-- Duplicating a single point also leaves convergent play unchanged. -/
theorem singlePointBlowUp_iff :
    ConvergentlyStronglyChoquetSpace (SinglePointBlowUp X) ↔ ConvergentlyStronglyChoquetSpace X :=
  quotient_iff.symm.trans ((invariant (SinglePointBlowUp.separationQuotientEquiv X)).trans
    quotient_iff)

end ConvergentlyStronglyChoquetSpace
end TopologyByExample

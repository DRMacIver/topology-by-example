/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Connected
public import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Sums
import TopologyByExample.Operators.WedgeBlowUpCovering
import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems

/-!
# Connected non-ccc profiles of completely normal Corson compacta

Take a wedge with the connected Eberlein comb or the large compact star.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CorsonAnswers

open CompactHausdorff CompactProfiles

local notation "E" => ConnectedEberleinComb.Space
local notation "S" => CompactSupercontinuumStar.Space

private theorem wedge_comb (h : Model) (b : Bool) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ #X ≤ 𝔠 ∧
      (¬ ∀ U : Set (Set X), (∀ s ∈ U, IsOpen s ∧ s.Nonempty) → U.PairwiseDisjoint id →
        U.Countable) ∧ (FirstCountableTopology X ↔ b = true) ∧
      ¬ HereditarilyParacompactSpace X ∧ CompletelyNormalSpace X ∧
      ¬ EberleinCompactSpace X ∧ CorsonCompactSpace X ∧ PreconnectedSpace X := by
  obtain ⟨X, t, hc, ht, hccc, hf, hb, hn, hcor, hp⟩ := connected h b
  have := nonempty_of_bad_subspace hb
  have := ConnectedEberleinComb.nonempty
  have := ConnectedEberleinComb.t2Space
  have := ConnectedEberleinComb.compactSpace
  have := ConnectedEberleinComb.hereditarilyParacompactSpace
  have := ConnectedEberleinComb.eberleinCompactSpace
  have := hasClosedPoint_of_t1Space (X := X)
  have := hasClosedPoint_of_t1Space (X := E)
  have : FrechetUrysohnSpace X := corsonCompact_frechetUrysohn
  exact ⟨ClosedPointWedge X E, inferInstance,
    ClosedPointWedge.compactSpace_iff.mpr ⟨hc, inferInstance⟩,
    ClosedPointWedge.t2Space_iff.mpr ⟨ht, inferInstance⟩,
    wedge_cardinalityAtMostContinuum_iff.mpr ⟨compact_t2_frechetUrysohn_ccc_cardAtMostContinuum
      hccc, ConnectedEberleinComb.cardinalityAtMostContinuum⟩,
    fun hh ↦ ConnectedEberleinComb.not_countableChainCondition (wedge_ccc_iff.mp hh).2,
    ⟨fun hh ↦ hf.mp (ClosedPointWedge.firstCountableTopology_iff.mp hh).1,
      fun he ↦ ClosedPointWedge.firstCountableTopology_iff.mpr
        ⟨hf.mpr he, ConnectedEberleinComb.firstCountableTopology⟩⟩,
    fun hh ↦ hb (wedge_hereditarilyParacompact_iff.mp hh).1,
    ClosedPointWedge.completelyNormalSpace_iff.mpr
      ⟨hn, hereditarilyParacompact_t2_completelyNormal⟩,
    fun hh ↦ not_eberlein hccc hb (wedge_eberleinCompact_iff.mp hh).1,
    wedge_corsonCompact_iff.mpr ⟨hcor, eberleinCompact_corsonCompact⟩,
    ClosedPointWedge.preconnectedSpace_iff.mpr ⟨hp, ConnectedEberleinComb.preconnectedSpace⟩⟩

/-- TBE-OP-5872. A connected non-ccc example of size at most continuum which is
not first countable. -/
theorem op5872 (h : Model) : CompactProfile0011000011111100010000000011 := by
  obtain ⟨X, t, hc, ht, hs, hccc, hf, hb, hn, he, hcor, hp⟩ := wedge_comb h false
  exact ⟨X, t, hc, ht, hs, hccc, fun h ↦ Bool.false_ne_true (hf.mp h), hb, hn, he, hcor, hp⟩

/-- TBE-OP-5879. A first-countable connected non-ccc example. -/
theorem op5879 (h : Model) : CompactProfile0011000111111100010000000011 := by
  obtain ⟨X, t, hc, ht, -, hccc, hf, hb, hn, he, hcor, hp⟩ := wedge_comb h true
  exact ⟨X, t, hc, ht, hccc, hf.mpr rfl, hb, hn, he, hcor, hp⟩

/-- TBE-OP-5799. A connected example of weight greater than continuum. -/
theorem op5799 (h : Model) : CompactProfile0000000011111100010000000011 := by
  obtain ⟨X, t, hc, ht, hccc, -, hb, hn, hcor, hp⟩ := connected h false
  have := nonempty_of_bad_subspace hb
  have := CompactSupercontinuumStar.nonempty
  have := CompactSupercontinuumStar.t2Space
  have := CompactSupercontinuumStar.compactSpace
  have := CompactSupercontinuumStar.hereditarilyParacompactSpace
  have := CompactSupercontinuumStar.eberleinCompactSpace
  have := hasClosedPoint_of_t1Space (X := X)
  have := hasClosedPoint_of_t1Space (X := S)
  exact ⟨ClosedPointWedge X S, inferInstance,
    ClosedPointWedge.compactSpace_iff.mpr ⟨hc, inferInstance⟩,
    ClosedPointWedge.t2Space_iff.mpr ⟨ht, inferInstance⟩,
    fun hh ↦ CompactSupercontinuumStar.not_weightAtMostContinuum
      (wedge_weightAtMostContinuum_iff.mp hh).2,
    fun hh ↦ hb (wedge_hereditarilyParacompact_iff.mp hh).1,
    ClosedPointWedge.completelyNormalSpace_iff.mpr
      ⟨hn, hereditarilyParacompact_t2_completelyNormal⟩,
    fun hh ↦ not_eberlein hccc hb (wedge_eberleinCompact_iff.mp hh).1,
    wedge_corsonCompact_iff.mpr ⟨hcor, eberleinCompact_corsonCompact⟩,
    ClosedPointWedge.preconnectedSpace_iff.mpr ⟨hp, CompactSupercontinuumStar.preconnectedSpace⟩⟩

end TopologyByExample.OpenProblems.Resolved.CorsonAnswers

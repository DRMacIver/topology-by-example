/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Spaces.TelophaseCone
import TopologyByExample.Theorems.LeafBundle009
import TopologyByExample.Theorems.SparseTwin047
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Operators.SmythPowerdomain.Basic

/-!
# Two witnesses from the modified telophase space

The uniform cone is contractible and arc connected. Its base embeds at height one,
obstructing both coherence and uniqueness of sequential limits.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Topology TopologicalSpace Set
namespace TopologyByExample.OpenProblems.TelophaseQuestions
open ModifiedTelophase

private abbrev C := UniformCone ModifiedTelophase

private theorem notHausdorff : ¬T2Space ModifiedTelophase := by
  intro h
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation (top_injective.ne Bool.false_ne_true)
  have hm := mem_of_mem_nhds (closure_mem_nhds_top U (hu.mem_nhds hx))
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hm V hv hy
  exact disjoint_left.mp hd hz' hz

/-- TBE-OP-11422. Contractibility gives rational acyclicity. -/
public theorem op11422 : FrontierMined.RankedTriple0681 := by
  have : ContractibleSpace C := PolishSpaces.uniformCone_contractible
  refine ⟨C, inferInstance, closedRetracts_cone, CWComplexes.contractible_rationallyAcyclic, ?_⟩
  intro h
  have := secondCountableTopology
  have : UniqueSequentialLimitsSpace ModifiedTelophase := by
    refine ⟨fun {u a b} ha hb ↦ UniformCone.isEmbedding_base.injective ?_⟩
    exact h.eq_of_tendsto ((UniformCone.continuous_base.tendsto a).comp ha)
      ((UniformCone.continuous_base.tendsto b).comp hb)
  exact notHausdorff t2Space_of_firstCountableTopology_of_uniqueSequentialLimitsSpace

/-- TBE-OP-11485. Coherence would make the first-countable Baire base Hausdorff. -/
public theorem op11485 : FrontierMined.RankedTriple0936 := by
  have ht := ModifiedTelophase.t1Space
  have harc : ArcConnectedSpace C := SatW1.uniformCone_embeddedArcs_connected_iff.mpr ht
  refine ⟨C, inferInstance, harc, closedRetracts_cone, ?_⟩
  intro h
  have : T1Space C := EmbeddedArcs.t1
  have := secondCountableTopology
  have := ModifiedTelophase.baireSpace
  have : CoherentSpace ModifiedTelophase := by
    have e := UniformCone.isEmbedding_base (X := ModifiedTelophase)
    refine ⟨fun K L hk _ hl _ ↦ e.isInducing.isCompact_iff.mpr ?_⟩
    rw [image_inter e.injective]
    exact h.isCompact_inter _ _ (hk.image e.continuous) (SmythPowerdomain.isSaturated_of_t1Space _)
      (hl.image e.continuous) (SmythPowerdomain.isSaturated_of_t1Space _)
  exact notHausdorff t2Space_of_t1_firstCountable_coherent_baire

end TopologyByExample.OpenProblems.TelophaseQuestions

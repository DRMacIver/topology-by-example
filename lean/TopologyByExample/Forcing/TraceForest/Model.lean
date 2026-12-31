/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilteredReals.MildIterations
public import TopologyByExample.Forcing.TraceForest.NoTree
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.HechlerSouslin.Catch
import TopologyByExample.Forcing.JointProfiles.Category
import TopologyByExample.Forcing.LargePower.Ground
import TopologyByExample.Forcing.Preservation.Continuum

/-!
# A traced filtration with large power at ω₁ and no Souslin tree

The preparation retains CH and the power gap. In the finite support
iteration the Cohen stages make the covering number large and the
specialisation stages eliminate all Souslin trees. Countable traces at
both kinds of stages give small uniformity and the filtration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

open UniverseProfile

/-- All the factors of this finite support iteration have countable traces. -/
theorem exists_iteration :
    ∃ M : CTM.{u}, CHIn M.carrier ∧ ∃ B : Book M,
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
        IsGeneric (B.poset (B.index_lt hβ)) K →
          CountableTraces (aleph1In M.carrier) (B.rel hβ K)) ∧
      ∃ G, ∃ hg : IsGeneric (B.poset B.index_top) G,
        let N := M.extend _ hg
        (withoutTree true true false true true false false false).Holds N.carrier ∧
          ContinuumEqAleph2In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier := by
  obtain ⟨M, A, h⟩ := exists_ground.{u}
  obtain ⟨B, hb⟩ := h.exists_schedule
  obtain ⟨G, hg, -⟩ := exists_generic M _ (B.poset B.index_top).one_mem_P
  have hc := hb.not_covering hg
  have hn := Book.meagreUniformity_of_traces h.ch (B := B) hb.traces hg
  have h0 := mt chIn_implies_meagreCoveringEqAleph1In hc
  have hccc := fsIter_hasCCC M B.mem B.func _ B.index_top
  have h2 := continuumEqAleph2In_of_ccc h.ch hccc hasInjectionIn_fsDomain_aleph2 hg h0
  have hp := not_powerAleph1EqContinuumIn_of_extension M _ hg
    (ccc_alephNatIn_eq M _ hccc hg) h2.2 h.large
  refine ⟨M, h.ch, B, hb.traces, G, hg, ?_, h2, hc⟩
  exact (InvariantValues.of_small_uniformity hn hc).holds_withoutTree h0 (iff_of_true rfl hp)
    (hb.noTree h.lists hg) fun hQ ↦ hp hQ.powerAleph1EqContinuumIn

/-- A model with small uniformity, large covering, no Souslin trees, and
a traced filtration, in which the power of ω₁ exceeds the continuum. -/
theorem exists_noTree : ∃ N : CTM.{u},
    (withoutTree true true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ TracedFiltrationIn N.carrier := by
  obtain ⟨M, hCH, B, ht, G, hg, hp, h2, -⟩ := exists_iteration.{u}
  exact ⟨_, hp, h2, Book.TraceSteps.tracedFiltrationIn hCH (B := B)
    (fun β hβ h K hk ↦ Or.inl (ht β hβ h K hk)) hg⟩

assert_standard_axioms exists_noTree

end TopologyByExample.Forcing.TraceForest

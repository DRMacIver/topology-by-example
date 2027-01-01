/-
Copyright (c) 2026 David R. MacIver, 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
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
The extension was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

open UniverseProfile

/-- Add the power gap, the continuum and the absence of Souslin trees to the
values of the cardinal invariants supplied by the other stages. -/
theorem Ground.profile {M : CTM.{u}} {A : ZFSet.{u}} {B : Book M} {G : Set ZFSet.{u}}
    (h : Ground M A) (hs : CofinalSpecial B A)
    (hg : IsGeneric (B.poset B.index_top) G) {s b n : Bool}
    (hv : InvariantValues (M.extend _ hg).carrier s b true true n false false) :
    (withoutTree true s b true true n false false).Holds (M.extend _ hg).carrier ∧
      ContinuumEqAleph2In (M.extend _ hg).carrier := by
  have hn := mt chIn_implies_meagreCoveringEqAleph1In (hv.covering.mp rfl)
  have hc := fsIter_hasCCC M B.mem B.func _ B.index_top
  have h2 := continuumEqAleph2In_of_ccc h.ch hc hasInjectionIn_fsDomain_aleph2 hg hn
  have hp := not_powerAleph1EqContinuumIn_of_extension M _ hg
    (ccc_alephNatIn_eq M _ hc hg) h2.2 h.large
  exact ⟨hv.holds_withoutTree hn (iff_of_true rfl hp) (hs.noTree h.lists hg)
    (fun hQ ↦ hp hQ.powerAleph1EqContinuumIn), h2⟩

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
  obtain ⟨hp, h2⟩ := h.profile hb.cofinalSpecial hg (.of_small_uniformity hn hc)
  exact ⟨M, h.ch, B, hb.traces, G, hg, hp, h2, hc⟩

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

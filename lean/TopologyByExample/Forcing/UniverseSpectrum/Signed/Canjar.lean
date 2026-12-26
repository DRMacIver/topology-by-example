/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.Trees
public import TopologyByExample.Forcing.UniverseSpectrum.Signed.Prepared
public import TopologyByExample.Forcing.CoveredNodes.Internal
public import TopologyByExample.Forcing.CanjarNodes.Values
public import TopologyByExample.Forcing.CanjarNodes.Tree
public import TopologyByExample.Forcing.CanjarQSet.Ground
public import TopologyByExample.Forcing.CoveredNodes.CentredBook
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import all TopologyByExample.Forcing.CanjarIteration.Cardinals
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.QSetIteration.Model
import all TopologyByExample.Forcing.Universe.Realised

/-!
# Reusing the Cohen preparation before adding nodes

The two later generics depend on the original ground, the Cohen family
and its labels. Use the same preparation as the older Q-set rows, then
insert the tree step before the Canjar iteration.

The endpoint proof adapts CanjarNodes.Model by Codex (OpenAI's AI model)
and Claude (Anthropic's AI model).

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace Signed

open TransitiveModel CanjarIteration PnRows Runs UniverseProfile GenericLSpace CanjarQSet
open TopologyByExample.Forcing.CompactLSpaces

private theorem holds {N : Set ZFSet.{u}} [TransitiveModel N]
    (hc : ContinuumEqAleph2In N) (hp : PowerAleph1EqContinuumIn N)
    (hQ : ExistsQSetIn N) (hcov : ¬ MeagreCoveringEqAleph1In N)
    (hb : BoundingNumberEqAleph1In N) (hs : ¬ SplittingNumberEqAleph1In N)
    (hT : ¬ ExistsBinarySouslinTreeIn N) :
    (withQSet false false true true true false false true).Holds N := by
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine holds_of_cell ?_ (by simp [withQSet, hT]) (by simp [withQSet, hQ])
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb) rfl rfl
  constructor <;> simp [withQSet, withTree, *]

/-- All three stages are strict. Both the unbounded family and the nodes
survive into the model where the Q-set is verified. -/
theorem nodes_canjar : CTM.Builds Ground fun N : CTM.{u} =>
    (withQSet false false true true true false false true).Holds N.carrier ∧
      CoveredNodesIn N.carrier ∧ ContinuumEqAleph2In N.carrier := by
  refine prepare_cohen.trans ⟨1, ?_⟩
  rintro M₁ ⟨M₀, d, h⟩
  obtain ⟨j, hj, hJ⟩ := h.join
  have hd := h.data
  have hω := omega_mem (M := M₀.carrier)
  have hFc : IsCountableIn M₁.carrier d.F := by
    rw [h.finite]
    exact (b3_hasInjectionIn_finSubsetsIn hω hω (isCardinalIn_alephNatIn 0)
      (fun _ h => h) isCountableIn_omega).in_larger_model h.sub
  obtain ⟨A, hA, hAu, hinc, hdown, hmono, T, hT, hTf, hAT⟩ :=
    exists_labelled_family (gchIn_implies_chIn h.gch) hd h.index (fun x hx => by
      rw [h.points] at hx
      exact isFunction_of_isFunc (mem_cantorRealsIn.mp hx).2) h.escapes hFc
  let P := treePoset M₁.carrier
  refine CTM.Recipe.split P treePoset_splits ?_
  intro H hH
  let M := M₁.extend P hH
  have hsub : M₁.carrier ⊆ M.carrier := subset_genericExtension _ hH.one_mem
  have h1 : aleph1In M.carrier = aleph1In M₁.carrier := aleph1In_eq hH
  have hg : GCHIn M.carrier :=
    ccc_small_preserves_gchIn M₁ P treePoset_hasCCC treePoset_small h.gch hH
  have hu := hAu.extend_traces treePoset_hasCCC treePoset_hasCountableTraces
    hd.F hFc hd.Z hA hinc hH
  rw [← h1] at hu hinc
  have t : Input M₀ M d A := ⟨h.sub.trans hsub, hd.mono hsub, h.index.trans h1.symm,
    h.labels, h.finite, hsub hA, hinc, hdown, hmono⟩
  have hS := isGroundNodes hH
  obtain ⟨B, hB, hP⟩ := t.exists_book hS hg
    (isThinning_nodeClass hS (isSplittingNodes hH) (catchesTasks hH))
  have h10 := h1.trans h.one
  have hr := hB.ready t h10 h.ch
  have hunb := hB.unbounded t (hsub hj) hJ hr.zero_finite (hFc.in_larger_model hsub) hu
  refine CTM.Next.recipe (CTM.Next.of_change M (B.poset B.index_top)
    (fun h => continuumEqAleph2In_implies_not_chIn h.2.2 (gchIn_implies_chIn hg)) ?_)
  intro G hG
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  obtain ⟨hc, hp⟩ := hr.cardinals hg hG
  have hX₀ := cantorRealsIn_mem (M := M₀.carrier)
  have hb := boundingNumberEqAleph1In (hsub.trans hMN) (h1N.trans h1)
    (h1 ▸ (hunb _ B.index_top G hG).unbounded hr.zero_label hr.zero_finite) hT hTf hAT
  refine ⟨holds hc hp ⟨cantorRealsIn M₀.carrier, hMN (t.sub hX₀),
    fun hh => ?_, ?_⟩ (hr.not_meagreCoveringEqAleph1In hG) hb (hB.largeSplitting t hunb hG)
      (hB.noTree hG), B.coveredNodesIn B.index_top (hP _ B.index_top) hS hG, hc⟩
  · have hinj := (hasInjectionIn_aleph1_of_not_isCountableIn hX₀
      not_isCountableIn_cantorRealsIn).in_larger_model (t.sub.trans hMN)
    rw [← h10, ← h1N] at hinj
    exact not_isCountableIn_aleph1In
      (hasInjectionIn_trans aleph1In_mem (hMN (t.sub hX₀)) omega_mem hinj hh)
  · refine hr.isQSetIn hG t.sub h.labels h.finite hX₀ (fun _ h => h) ?_
    rw [h10]
    exact (hasInjectionIn_trans hX₀ (powersetIn_mem hω) aleph1In_mem
      hasInjectionIn_cantorRealsIn_powerset_omega h.ch).in_larger_model t.sub

/-- There is a model of covered nodes with no Souslin trees, an uncountable `Q`-set,
`𝔟 = ℵ₁`, `𝔰, cov(ℳ) > ℵ₁` and `2^ℵ₀ = 2^ℵ₁ = ℵ₂`. -/
theorem _root_.TopologyByExample.Forcing.CanjarQSet.exists_ctm_coveredNodes_qset_largeSplitting :
    ∃ N : CTM.{u}, (withQSet false false true true true false false true).Holds N.carrier ∧
      CoveredNodesIn N.carrier ∧ ContinuumEqAleph2In N.carrier :=
  (byRecipe nodes_canjar).exists_model

end Signed

end TopologyByExample.Forcing

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarNodes.Tree
public import TopologyByExample.Forcing.CanjarNodes.Narrow
public import TopologyByExample.Forcing.CanjarQSet.Ground
public import TopologyByExample.Forcing.CoveredNodes.Internal
public import TopologyByExample.Forcing.PnRows.Thin
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.Prepared
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.Trees
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.CanjarIteration.Cardinals
import TopologyByExample.Forcing.CompactnessFails.WideRuns
import TopologyByExample.Forcing.Combinatorics.TowerOfCH
import TopologyByExample.Forcing.QSetIteration.TraceEscape
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Reusing the Cohen preparation before adding nodes

The two later generics depend on the original ground, the Cohen family
and its labels. The tree step comes between the Cohen preparation and the
iteration with Canjar or narrow-set stages, according to the desired splitting number.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace Signed

open TransitiveModel CanjarIteration PnRows Runs UniverseProfile GenericLSpace CanjarQSet
open TopologyByExample.Forcing.CompactLSpaces

private theorem holds {N : Set ZFSet.{u}} [TransitiveModel N] {s : Bool}
    (hc : ContinuumEqAleph2In N) (hp : PowerAleph1EqContinuumIn N)
    (hQ : ExistsQSetIn N) (hcov : ¬ MeagreCoveringEqAleph1In N)
    (hb : BoundingNumberEqAleph1In N) (hs : s = true ↔ SplittingNumberEqAleph1In N)
    (hn : ¬ MeagreUniformityEqAleph1In N)
    (hT : ¬ ExistsBinarySouslinTreeIn N) :
    (withQSet s false true true true false false true).Holds N := by
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine holds_of_cell ?_ (by simp [withQSet, hT]) (by simp [withQSet, hQ])
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb) rfl rfl
  constructor <;> simp [withQSet, withTree, *]

/-- The forcing at free stages determines the splitting number. In both cases
the nodes survive into the model where the Q-set is verified. -/
theorem nodes_qset (s : Bool) : CTM.Builds Ground fun N : CTM.{u} =>
    (withQSet s false true true true false false true).Holds N.carrier ∧
      CoveredNodesIn N.carrier ∧ ContinuumEqAleph2In N.carrier := by
  refine prepare_cohen.trans ⟨1, ?_⟩
  rintro M₁ ⟨M₀, d, h⟩
  obtain ⟨j, hj, hJ⟩ := h.join
  have hd := h.data
  have hFc := h.isCountableIn_finite
  let P := treePoset M₁.carrier
  refine CTM.Recipe.split P treePoset_splits ?_
  intro H hH
  let M := M₁.extend P hH
  have hsub : M₁.carrier ⊆ M.carrier := subset_genericExtension _ hH.one_mem
  have h1 : aleph1In M.carrier = aleph1In M₁.carrier := aleph1In_eq hH
  have hg : GCHIn M.carrier :=
    ccc_small_preserves_gchIn M₁ P treePoset_hasCCC treePoset_small h.gch hH
  have hS := isGroundNodes hH
  have hN := isThinning_nodeClass hS (isSplittingNodes hH) (catchesTasks hH)
  have h10 := h1.trans h.aleph1
  have hw := h.index.trans h1.symm
  have hdata := hd.mono hsub
  have hfc := hFc.in_larger_model hsub
  cases s
  case true =>
    have hesc := h.escapes.extend_traces hd h.index hFc treePoset_hasCCC
      treePoset_hasCountableTraces hH
    obtain ⟨J, hJm, hJi⟩ := isCountableIn_rndBinSeqs (M := M.carrier)
    have hL := Narrow.levels_mem hJm
    obtain ⟨B, hB, hP⟩ := (centredChoice_narrow hL).exists_book hdata hw hS hg hN
    have hr := hB.ready_of_data hdata hw (h.sub.trans hsub) h.labels h.finite h10 h.ch
    refine CTM.Next.recipe (CTM.Next.of_change M (B.poset B.index_top)
      (fun h => continuumEqAleph2In_implies_not_chIn h.2.2 (gchIn_implies_chIn hg)) ?_)
    intro G hG
    have hpoints : d.L ⊆ cantorRealsIn M.carrier := by
      rw [h.points]
      intro x hx
      obtain ⟨hx, hxf⟩ := mem_cantorRealsIn.mp hx
      exact mem_cantorRealsIn.mpr ⟨hsub hx, hxf⟩
    obtain ⟨hb, hs⟩ := FSFrame.bounding_and_splitting_of_escapes hdata hw hpoints h.zero_label
      (fun O => by rw [h.finite, mem_finSubsetsIn_iff omega_mem]) hfc (hsub hj) hJ hesc
      (fun _ h => h) (hB.narrow_tempered hL) (fsIter_hasCCC M B.mem B.func) B.index_top hG
    obtain ⟨hn, hcov⟩ := hB.largeCategory hw hJm hJi hG
    obtain ⟨hc, hp⟩ := hr.cardinals hg hG
    exact ⟨holds hc hp (hr.existsQSetIn (h.sub.trans hsub) h10 h.ch h.labels h.finite hG)
      hcov hb (iff_of_true rfl hs) hn (hB.noTree hG),
      B.coveredNodesIn B.index_top (hP _ B.index_top) hS hG, hc⟩
  obtain ⟨A, hA, hAu, hinc, hdown, hmono, T, hT, hTf, hAT⟩ :=
    exists_labelled_family (gchIn_implies_chIn h.gch) hd h.index (fun x hx => by
      rw [h.points] at hx
      exact isFunction_of_isFunc (mem_cantorRealsIn.mp hx).2) h.escapes hFc
  have hu := hAu.extend_traces treePoset_hasCCC treePoset_hasCountableTraces
    hd.F hFc hd.Z hA hinc hH
  rw [← h1] at hu hinc
  have t : Input M₀ M d A := ⟨h.sub.trans hsub, hdata, hw,
    h.labels, h.finite, hsub hA, hinc, hdown, hmono⟩
  obtain ⟨B, hB, hP⟩ := t.exists_book hS hg hN
  have hr := hB.ready t h10 h.ch
  have hunb := hB.unbounded t (hsub hj) hJ hr.zero_finite hfc hu
  refine CTM.Next.recipe (CTM.Next.of_change M (B.poset B.index_top)
    (fun h => continuumEqAleph2In_implies_not_chIn h.2.2 (gchIn_implies_chIn hg)) ?_)
  intro G hG
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  obtain ⟨hc, hp⟩ := hr.cardinals hg hG
  have hb := boundingNumberEqAleph1In (hsub.trans hMN) (h1N.trans h1)
    (h1 ▸ (hunb _ B.index_top G hG).unbounded hr.zero_label hr.zero_finite) hT hTf hAT
  have hs := hB.largeSplitting t hunb hG
  exact ⟨holds hc hp (hr.existsQSetIn t.sub h10 h.ch h.labels h.finite hG)
    (hr.not_meagreCoveringEqAleph1In hG) hb (iff_of_false Bool.false_ne_true hs)
    (mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs) (hB.noTree hG),
    B.coveredNodesIn B.index_top (hP _ B.index_top) hS hG, hc⟩

/-- Using Canjar stages makes the splitting number large. -/
theorem nodes_canjar : CTM.Builds Ground fun N : CTM.{u} =>
    (withQSet false false true true true false false true).Holds N.carrier ∧
      CoveredNodesIn N.carrier ∧ ContinuumEqAleph2In N.carrier :=
  nodes_qset false

/-- An uncountable Q-set and covered nodes with `𝔟 = 𝔰 = ℵ₁` and
`cov(ℳ) = non(ℳ) = 𝔠 = 2^ℵ₁ = ℵ₂`, without Souslin trees. -/
theorem _root_.TopologyByExample.Forcing.CanjarQSet.exists_ctm_coveredNodes_qset_narrow :
    ∃ N : CTM.{u}, (withQSet true false true true true false false true).Holds N.carrier ∧
      CoveredNodesIn N.carrier ∧ ContinuumEqAleph2In N.carrier :=
  (byRecipe (nodes_qset true)).exists_model

/-- There is a model of covered nodes with no Souslin trees, an uncountable `Q`-set,
`𝔟 = ℵ₁`, `𝔰, cov(ℳ) > ℵ₁` and `2^ℵ₀ = 2^ℵ₁ = ℵ₂`. -/
theorem _root_.TopologyByExample.Forcing.CanjarQSet.exists_ctm_coveredNodes_qset_largeSplitting :
    ∃ N : CTM.{u}, (withQSet false false true true true false false true).Holds N.carrier ∧
      CoveredNodesIn N.carrier ∧ ContinuumEqAleph2In N.carrier :=
  (byRecipe nodes_canjar).exists_model

end Signed

assert_standard_axioms TopologyByExample.Forcing.CanjarQSet.exists_ctm_coveredNodes_qset_narrow

end TopologyByExample.Forcing

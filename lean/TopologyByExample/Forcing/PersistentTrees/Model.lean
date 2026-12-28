/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PersistentTrees.Ground
public import TopologyByExample.Forcing.PersistentTrees.Values
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Boolean.Steps
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.Preservation.SouslinProduct
import TopologyByExample.Forcing.RandomTreeIteration.SmallNumbers
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.UniverseSpectrum.Joint.MathiasPair

/-!
# Covered nodes with large splitting and no Souslin tree

Prepare the node system and a coherent Souslin tree. Add a branch and
perform the lifted iteration. This order of the forcings preserves the
node system. The other order, with the branch last, gives the cardinal
characteristics and removes all Souslin trees and uncountable Q-sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PersistentTrees

open TransitiveModel UniverseProfile PnRows
open TopologyByExample.Forcing.CompactLSpaces

/-- Both possible values of the bounding number with the remaining data fixed. -/
@[expose] def Profile (large : Bool) (M : CTM.{u}) : Prop :=
  (withoutTree false false large true true true false false).Holds M.carrier ∧
    ContinuumEqAleph2In M.carrier ∧ CoveredNodesIn M.carrier

private theorem profile {M : CTM.{u}} {S b} (hS : S ∈ M.carrier)
    (ht : IsBinarySouslinTreeIn M.carrier S) (hb : IsGeneric (souslinTreePoset S hS ht) b)
    {large} (h : Values large M.carrier) (hc : ContinuumEqAleph2In M.carrier)
    (hp : PowerAleph1EqContinuumIn M.carrier)
    (hn : ¬ ExistsBinarySouslinTreeIn (M.extend _ hb).carrier)
    (hU : CoveredNodesIn (M.extend _ hb).carrier) : Profile large (M.extend _ hb) := by
  have hN := BranchProperties.of_generic M hS ht hb
  have h0 := mt hN.ch.mp (continuumEqAleph2In_implies_not_chIn hc)
  have h1 := hN.power.mpr hp
  have h2 := mt hN.splitting.mp h.1
  have h3 := h.2.2.trans (not_congr hN.bounding.symm)
  have h4 := mt hN.covering.mp h.2.1
  have h5 := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In h4
  have h6 := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In h2
  have h7 := not_borelIn_of_not_meagreCoveringEqAleph1In h4
  have h8 := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In h5
  refine ⟨holds_of_cell ?_ (iff_of_true rfl hn) (iff_of_true rfl hN.noQSet)
    (UniverseProfile.tower hN.noQSet) rfl rfl,
    (LastStep.souslinTree hS ht hb).continuumEqAleph2In hc, hU⟩
  constructor <;> simp [withoutTree, withTree, *]

/-- The construction is uniform over grounds with GCH and diamond. -/
theorem builds (large : Bool) : CTM.Builds.{u} Signed.Ground (Profile large) := by
  refine prepare.trans ⟨1, ?_⟩
  rintro M ⟨hg, S, hS, ht, hc, hnodes⟩
  let T := souslinTreePoset S hS ht
  obtain ⟨B, P, Q, h, hvalues⟩ := exists_iteration T hg large
  obtain ⟨hp, hl⟩ := h.lift
  refine CTM.Recipe.prepend T (fun _ hb ↦ Signed.strict_souslin hS ht hb) ?_
  intro b hb
  obtain ⟨U, hU, hN⟩ := hnodes b hb
  obtain ⟨C, hC, hc'⟩ := hl b hb
  have hCH := (souslinTree_chIn_iff M hS ht hb).mpr (gchIn_implies_chIn hg)
  refine CTM.Next.recipe (CTM.Next.of_change (M.extend _ hb) (C.poset C.index_top)
    (fun h ↦ continuumEqAleph2In_implies_not_chIn h.2.1 hCH) ?_)
  intro G hG
  have hcov := hc'.covered hU hN hG
  obtain ⟨hG₀, hb', he⟩ := hC.top hG
  rw [he] at hcov ⊢
  have ht' := prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hS ht hp hG₀
  have hno := h.noTree hc hG₀ ht' hb'
  have hv := hvalues G hG₀
  obtain ⟨hcont, hpow⟩ := Book.cardinals_of_not_meagreCovering hg hG₀ hv.2.1
  exact profile (M := M.extend _ hG₀) (subset_genericExtension _ hG₀.one_mem hS)
    ht' hb' hv hcont hpow hno hcov

/-- Covered nodes, Souslin's hypothesis, no uncountable Q-set, and
`𝔰 = cov(ℳ) = 𝔠 = 2^ℵ₁ = ℵ₂` with either value of `𝔟`. -/
theorem exists_model (large : Bool) :
    ∃ N : CTM.{u}, (withoutTree false false large true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ CoveredNodesIn N.carrier :=
  (Signed.byRecipe (builds large)).exists_model

assert_standard_axioms exists_model

end TopologyByExample.Forcing.PersistentTrees

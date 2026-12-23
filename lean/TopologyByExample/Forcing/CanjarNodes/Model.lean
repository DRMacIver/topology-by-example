/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoveredNodes.Internal
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CanjarNodes.Values
import TopologyByExample.Forcing.CanjarNodes.Tree
import TopologyByExample.Forcing.CanjarQSet.Ground
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.CoveredNodes.CentredBook
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.PnRows.Thin
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import all TopologyByExample.Forcing.CanjarIteration.Cardinals
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.QSetIteration.Model
import all TopologyByExample.Forcing.Universe.Realised

/-!
# Covered nodes with an uncountable `Q`-set and `𝔟 < 𝔰`

Add Cohen reals to a model of GCH and form a labelled unbounded family. Add
the nodes for the finite cover principle. Countable traces preserve the
labelled family in this second extension. Now run the mixed Canjar iteration
for `ω₂` steps.

This file was written by Codex (OpenAI's AI model), adapting work by Claude (Anthropic's AI model),
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarQSet

open TransitiveModel CanjarIteration PnRows Runs UniverseProfile GenericLSpace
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

/-- There is a model of covered nodes with no Souslin trees, an uncountable `Q`-set,
`𝔟 = ℵ₁`, `𝔰, cov(ℳ) > ℵ₁` and `2^ℵ₀ = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_coveredNodes_qset_largeSplitting :
    ∃ N : CTM.{u}, (withQSet false false true true true false false true).Holds N.carrier ∧
      CoveredNodesIn N.carrier ∧ ContinuumEqAleph2In N.carrier := by
  obtain ⟨M₀, -, hGCH₀, -⟩ := exists_ctm_constructible.{u}
  -- Add ℵ₁ Cohen reals and choose the labelled family.
  obtain ⟨G₀, hG₀, -⟩ := exists_generic M₀ (addOne M₀) (addOne M₀).one_mem_P
  have hsub₀ : M₀.carrier ⊆ (M₀.extend _ hG₀).carrier := subset_genericExtension _ hG₀.one_mem
  have hccc₀ : HasCCC M₀.carrier (addOne M₀) := cohenPoset_hasCCC aleph1In_mem
  have h1₀ : aleph1In (M₀.extend _ hG₀).carrier = aleph1In M₀.carrier :=
    ccc_aleph1In_eq M₀ _ hccc₀ hG₀
  have hGCH₁ := ccc_small_preserves_gchIn M₀ (addOne M₀) hccc₀
    (hasInjectionIn_cohenPoset_card aleph1In_mem isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)) hGCH₀ hG₀
  have hd := cohenData_in hG₀
  have hesc := cohenData_escapes hG₀
  obtain ⟨j, hj, hJ⟩ := cohenData_exists_join hG₀
  have hdW := cohenData_W hG₀
  have hdL := cohenData_L hG₀
  have hdZ := cohenData_Z hG₀
  have hdF := cohenData_F hG₀
  generalize cohenData hG₀ = d at *
  generalize M₀.extend _ hG₀ = M₁ at *
  have hω₀ : ZFSet.omega.{u} ∈ M₀.carrier := omega_mem
  have hCH₀ := gchIn_implies_chIn hGCH₀
  have hCH₁ := gchIn_implies_chIn hGCH₁
  have hFc₀ : IsCountableIn M₀.carrier (b3FinSubsetsIn M₀.carrier ZFSet.omega.{u}) :=
    b3_hasInjectionIn_finSubsetsIn hω₀ hω₀ (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      isCountableIn_omega
  have hFc₁ : IsCountableIn M₁.carrier d.F := by
    rw [hdF]
    exact hFc₀.in_larger_model hsub₀
  have hW : d.W = aleph1In M₁.carrier := hdW.trans h1₀.symm
  obtain ⟨A, hA, hAu, hinc, hdown, hmono, T, hT, hTf, hAT⟩ :=
    exists_labelled_family hCH₁ hd hW (fun x hx ↦ by
      rw [hdL] at hx
      exact isFunction_of_isFunc (mem_cantorRealsIn.mp hx).2) hesc hFc₁
  -- Add the nodes, preserving the labelled family.
  let P := treePoset M₁.carrier
  obtain ⟨H, hH, -⟩ := exists_generic M₁ P P.one_mem_P
  let M := M₁.extend P hH
  have hsub : M₁.carrier ⊆ M.carrier := subset_genericExtension _ hH.one_mem
  have h1 : aleph1In M.carrier = aleph1In M₁.carrier := aleph1In_eq hH
  have hGCH : GCHIn M.carrier :=
    ccc_small_preserves_gchIn M₁ P treePoset_hasCCC treePoset_small hGCH₁ hH
  have hu := hAu.extend_traces treePoset_hasCCC treePoset_hasCountableTraces
    hd.F hFc₁ hd.Z hA hinc hH
  rw [← h1] at hu hinc
  have t : Input M₀ M d A := ⟨hsub₀.trans hsub, hd.mono hsub, hW.trans h1.symm,
    hdZ, hdF, hsub hA, hinc, hdown, hmono⟩
  have hS := isGroundNodes hH
  obtain ⟨B, hB, hP⟩ := t.exists_book hS hGCH
    (isThinning_nodeClass hS (isSplittingNodes hH) (catchesTasks hH))
  -- Iterate, keeping the nodes and the labelled family.
  have h10 := h1.trans h1₀
  have hr := hB.ready t h10 hCH₀
  have hunb := hB.unbounded t (t.sub hj) hJ hr.zero_finite (hFc₁.in_larger_model hsub) hu
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  obtain ⟨hc, hp⟩ := hr.cardinals hGCH hG
  have hX₀ := cantorRealsIn_mem (M := M₀.carrier)
  have hb := boundingNumberEqAleph1In (hsub.trans hMN) (h1N.trans h1)
    (h1 ▸ (hunb _ B.index_top G hG).unbounded hr.zero_label hr.zero_finite) hT hTf hAT
  refine ⟨M.extend _ hG, holds hc hp ⟨cantorRealsIn M₀.carrier, hMN (t.sub hX₀),
    fun h ↦ ?_, ?_⟩ (hr.not_meagreCoveringEqAleph1In hG) hb (hB.largeSplitting t hunb hG)
      (hB.noTree hG), B.coveredNodesIn B.index_top (hP _ B.index_top) hS hG, hc⟩
  · have hinj := (hasInjectionIn_aleph1_of_not_isCountableIn hX₀
      not_isCountableIn_cantorRealsIn).in_larger_model (t.sub.trans hMN)
    rw [← h10, ← h1N] at hinj
    exact not_isCountableIn_aleph1In
      (hasInjectionIn_trans aleph1In_mem (hMN (t.sub hX₀)) omega_mem hinj h)
  · refine hr.isQSetIn hG t.sub hdZ hdF hX₀ (fun _ h ↦ h) ?_
    rw [h10]
    exact (hasInjectionIn_trans hX₀ (powersetIn_mem hω₀) aleph1In_mem
      hasInjectionIn_cantorRealsIn_powerset_omega hCH₀).in_larger_model t.sub

assert_standard_axioms exists_ctm_coveredNodes_qset_largeSplitting

end TopologyByExample.Forcing.CanjarQSet

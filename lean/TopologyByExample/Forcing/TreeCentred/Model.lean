/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Endpoint
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.Nodes
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.TreeCentred.Iteration

/-!
# A compact L-space without Souslin trees or uncountable Q-sets

After preparing a node system, iterate Hechler forcing, interspersed with
free set forcings on tails of Souslin orders. The node system supplies the
compact L-space, and the presentations rule out uncountable Q-sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PnRows TreePoset CoherentNormality

namespace UniverseProfile

/-- The iteration works over any ground with the node preparation. -/
theorem builds_hechler_noTree_coveredNodes :
    CTM.Builds Signed.Ground fun N : CTM.{u} ↦
      (withoutTree false true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ CoveredNodesIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  apply Signed.prepare_nodes.step
  rintro M ⟨hGCH, U, hU, hN⟩
  let D (V : Set ZFSet.{u}) [TransitiveModel V] (R _ : ZFSet.{u}) :=
    ∃ e ∈ V, Hechler.IsCopy V R (aleph1In V) e
  have hu : Uniform.{u} fun V _ ρ ↦ D V (ρ 0) (ρ 1) := by
    unfold D
    uform_auto [Hechler.uniform_isCopy]
  obtain ⟨B, hg, hB, late, each⟩ := exists_tree_iteration (D := D) hU hGCH hN hu
    (fun _ hCH _ _ _ ↦ Hechler.exists_isCopy hCH) fun hR hs h ↦ by
      obtain ⟨_, he, hc⟩ := h
      exact hc.isCentredOrder he hR hs
  obtain ⟨A, ha⟩ := B.exists_readings Book.freeHechler fun α hα G hG ↦ by
    let V := (M.extend _ hG).carrier
    obtain ⟨S, -, h⟩ := each α hα G hG
    by_cases ht : IsSouslinOrder V (aleph1In V) S
    · obtain ⟨z, hz, hc, -⟩ := (h.1 ht).presentation
      exact ⟨z, hz, hc⟩
    obtain ⟨e, he, hc⟩ := h.2 ht
    have hF := Hechler.FS_mem (N := V)
    have hp := funsIn_mem hF omega_mem
    exact ⟨_, pair_mem (pair_mem (empty_mem V) he) (pair_mem hF hp), _,
      empty_mem _, _, he, _, hF, _, hp, rfl, .inl ⟨rfl, rfl, rfl, hc⟩⟩
  refine CTM.Next.of_change M (B.poset B.index_top)
    (fun h ↦ continuumEqAleph2In_implies_not_chIn h.2.1 (gchIn_implies_chIn hGCH)) ?_
  intro G hG
  obtain ⟨hC, hT⟩ := hB G hG
  have hcof (γ) (hγ : γ ∈ aleph2In M.carrier) :
      ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧
        Hechler.AlwaysCopy M B.mem B.func (apply B.f α) hα := by
    obtain ⟨F, hF, hf⟩ := Book.exists_listed_empty M
    obtain ⟨α, hα, hγα, h⟩ := late F hF γ hγ
    refine ⟨α, hα, hγα, fun K hK ↦ ?_⟩
    have h := h K hK
    rw [hf B _ _ K] at h
    have h := h.2 (not_isSouslinOrder_of_one (M := M.extend _ hK) fun _ ↦ ZFSet.notMem_empty _)
    unfold D at h
    rw [B.aleph1_stage (B.index_lt hα) hK] at h
    exact h
  obtain ⟨hp, hc, h⟩ := hechler_profile_of_noTree ha hg hGCH hG hcof hT
  exact ⟨hp, hc, hC, h⟩

/-- The finite cover and separation principles with unpredictability,
Souslin's hypothesis, no uncountable Q-sets and `𝔰 = ℵ₁ < 𝔟, cov(ℳ)`. -/
theorem exists_hechler_noTree_coveredNodes :
    ∃ N : CTM.{u}, (withoutTree false true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ CoveredNodesIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier :=
  (Signed.byRecipe builds_hechler_noTree_coveredNodes).exists_model

assert_standard_axioms exists_hechler_noTree_coveredNodes

end UniverseProfile

end TopologyByExample.Forcing

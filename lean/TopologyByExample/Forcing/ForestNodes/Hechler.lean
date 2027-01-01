/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestNodes.Profile
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FilledTowers.LargeRows
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.HechlerSouslin.Model
import TopologyByExample.Forcing.HechlerSouslin.Preserve
import TopologyByExample.Forcing.PnRows.Kinds
import TopologyByExample.Forcing.TraceForest.Nodes

/-!
# Covered nodes with a large bounding number

Hechler stages make the bounding and covering numbers large. Alone with the forest
specialisations, they preserve an eventually splitting sequence. Interleaving Laver–Prikry
stages instead raises the splitting number.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel FreeTower MixedTower UniverseProfile

variable {M : CTM.{u}} {B : Book M} {α : ZFSet.{u}}

private abbrev hechler (M : CTM.{u}) : Book.Rule M :=
  fun B _ F _ hα ↦ Hechler.AlwaysCopy M B.mem B.func F hα

private abbrev prikry (M : CTM.{u}) : Book.Rule M :=
  fun B _ F _ hα ↦ Tower.AlwaysPrikry M B.mem B.func (fullSections M) F hα

private theorem cofinal_hechler (h : Late B (hechler M)) :
    ∀ γ ∈ aleph2In M.carrier, ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, γ ∈ β ∧
      Hechler.AlwaysCopy M B.mem B.func (apply B.f β) hβ := by
  intro γ hγ
  obtain ⟨β, hβ, hγβ, _, -, hc⟩ := h γ hγ
  exact ⟨β, hβ, hγβ, hc⟩

private theorem centred_hechler {hα : α ∈ aleph2In M.carrier}
    (h : Uses B (hechler M) hα) : CentredAt B hα := by
  intro K hK
  obtain ⟨e, he, hc⟩ := h.choose_spec.2 K hK
  have hs := B.listed_subset (B.index_lt hα) (apply B.f α) K
  rw [← B.aleph1_stage _ hK] at hc hs ⊢
  exact hc.isCentredOrder he (B.listed_mem _ (B.name_mem hα) hK) hs

private theorem centred_prikry {hα : α ∈ aleph2In M.carrier}
    (h : Uses B (prikry M) hα) : CentredAt B hα := by
  intro K hK
  have hc := h.choose_spec.2 K hK
  have hs := B.listed_subset (B.index_lt hα) (apply B.f α) K
  rw [← B.aleph1_stage _ hK] at hc hs ⊢
  obtain ⟨h₁, h₂, h₃⟩ := hc.preorder hs
  exact isCentredOrder_of_isSigmaCentred (B.listed_mem _ (B.name_mem hα) hK) hs h₁ h₂ h₃
    fun _ hp hl ↦ hc.isSigmaCentredIn hp hl

/-- Cell 1 with a strict power gap, no Souslin trees and covered nodes. -/
theorem exists_coveredNodes_large_power : ∃ N : CTM.{u},
    (withoutTree true false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ CoveredNodesIn N.carrier := by
  obtain ⟨M, A, S, h, hS, hs, hc⟩ := TraceForest.exists_ground_nodes.{u}
  obtain ⟨B, ρ, hB⟩ := exists_forestSchedule h (Hechler.followable_alwaysCopy M h.ch)
    (Tower.followable_alwaysPrikry M h.ch fullSections_mem)
  refine hB.profile h hS hs hc (fun _ _ ↦ Or.rec centred_hechler centred_prikry) fun G hG ↦ ?_
  have hH := cofinal_hechler hB.left
  have hsplit := (large_of_cofinal h.ch hH (by
    intro γ hγ
    obtain ⟨β, hβ, hγβ, _, -, hp⟩ := hB.right γ hγ
    exact ⟨β, hβ, hγβ, hp⟩) G hG).1
  obtain ⟨X, hX, hx⟩ := Hechler.exists_eventuallySplits h.ch
  obtain ⟨hb, hcov⟩ := HechlerSouslin.not_bounding_and_not_meagreCovering M B.mem B.func
    hX hx hH hG
  exact .of_allLarge (fun hs ↦ Bool.false_ne_true (hsplit.mpr hs)) hb hcov

/-- Cell 5 with a strict power gap, no Souslin trees and covered nodes. -/
theorem exists_coveredNodes_hechler_power : ∃ N : CTM.{u},
    (withoutTree true true true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ CoveredNodesIn N.carrier := by
  obtain ⟨M, A, S, h, hS, hs, hc⟩ := TraceForest.exists_ground_nodes.{u}
  have hh := Hechler.followable_alwaysCopy M h.ch
  obtain ⟨B, ρ, hB⟩ := exists_forestSchedule h hh hh
  refine hB.profile h hS hs hc (fun _ _ h' ↦ centred_hechler (or_self_iff.mp h')) fun G hG ↦ ?_
  obtain ⟨X, hX, hx⟩ := Hechler.exists_eventuallySplits h.ch
  obtain ⟨hb, hcov⟩ := HechlerSouslin.not_bounding_and_not_meagreCovering M B.mem B.func
    hX hx (cofinal_hechler hB.left) hG
  have hsplit := Hechler.eventuallySplits_mixed M B.mem B.func hX hx (fun β hβ ↦ by
    rcases hB.step β hβ with h' | h'
    · exact ⟨forest_good h', fun _ hK ↦ .inr (forest_traces h' hK)⟩
    have ha := or_self_iff.mp h'
    exact ⟨(centred_hechler ha).good, fun K hK ↦ .inl (ha.choose_spec.2 K hK)⟩)
    _ B.index_top G hG
  rw [← B.aleph1_stage B.index_top hG] at hsplit
  exact .of_hechler (hsplit.splittingNumberEqAleph1In (B.subset_ext _ hG hX)) hb hcov

assert_standard_axioms exists_coveredNodes_large_power
assert_standard_axioms exists_coveredNodes_hechler_power

end TopologyByExample.Forcing.PnRows

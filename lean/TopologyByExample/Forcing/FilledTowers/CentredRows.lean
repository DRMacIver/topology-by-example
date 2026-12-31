/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.FilledTowers.Automorphism
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.FilledTowers.Good
import TopologyByExample.Forcing.FilledTowers.Keep
import TopologyByExample.Forcing.FilledTowers.Schedule
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
import TopologyByExample.Forcing.PnRows.CentredSchedule
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.SouslinExtension.Models

/-!
# A nontrivial automorphism with a large tower number and a Souslin tree

A tower of partial permutations is built at the non-successor stages.
On the remaining stages schedule the σ-centred orders. This preserves
every ground-model Souslin tree and forces Martin's axiom for σ-centred
orders, hence the tower number is large while full Martin's axiom fails.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile PnRows

/-- The mixed iteration for the σ-centred fragment of Martin's axiom. -/
theorem MixedTower.exists_centred_book (M : CTM.{u}) (hGCH : GCHIn M.carrier) :
    ∃ B : Book M, ∀ G, ∀ hg : IsGeneric (B.poset B.index_top) G,
      MartinAxiomSigmaCentredIn (M.extend _ hg).carrier ∧
      ContinuumEqAleph2In (M.extend _ hg).carrier ∧
      NontrivialAutomorphismIn (M.extend _ hg).carrier ∧
      ∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
        IsBinarySouslinTreeIn (M.extend _ hg).carrier T := by
  obtain ⟨D, hT, ok, hd⟩ := exists_code (gchIn_implies_chIn hGCH) limitStages_mem
    limitStages_subset (fun _ ↦ exists_limitStage_above) fun _ ↦ exists_prev
  obtain ⟨B, ht, hv, hB⟩ := exists_visiting hGCH ok hT followable_centred
  have hc (β) (hβ : β ∈ aleph2In M.carrier) (hn : β ∉ D.T)
      (K) (hK : IsGeneric (B.poset (B.index_lt hβ)) K) :
      IsCentredOrder (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) :=
    ((hB β hβ hn).choose_spec.2 K hK).1
  have hg (β) (hβ : β ∈ aleph2In M.carrier) : B.Good β := by
    by_cases h : β ∈ D.T
    · exact good ok ht h
    exact (B.good_iff hβ).mpr fun K hK ↦ (hc β hβ h K hK).isCccOrder
  refine ⟨B, fun G hG ↦ ?_⟩
  obtain ⟨hma, h2, -⟩ := martinAxiom_of_visits hGCH hg hv hG
  exact ⟨hma, h2, nontrivialAutomorphismIn hG hT ok hd ht, fun T hT hs ↦
    keeps_souslin ok ht (fun β hβ hn _ K hK ↦
      (hc β hβ hn K hK).isSigmaCentredIn rfl rfl) B.index_top hT hs hG⟩

/-- An automorphism not induced by any self-map of the integers in the
large tower number profile with a Souslin tree. -/
theorem exists_largeTowerNumber_tree_nontrivialAutomorphism :
    ∃ N : CTM.{u}, (largeTowerNumber false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier := by
  obtain ⟨M, hgch, T, hT, hs, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨B, h⟩ := MixedTower.exists_centred_book M hgch
  obtain ⟨G, hg, -⟩ := exists_generic M _ (B.poset B.index_top).one_mem_P
  let N := M.extend _ hg
  obtain ⟨hma, hc, ha, ht⟩ := h G hg
  have hst : ExistsBinarySouslinTreeIn N.carrier :=
    ⟨T, subset_genericExtension _ hg.one_mem hT, ht T hT hs⟩
  have hch := continuumEqAleph2In_implies_not_chIn hc
  have hsc : MartinAxiomAleph1SigmaCentredIn N.carrier :=
    fun Q hQ _ ↦ hma.hasFiltersFor hQ aleph1In_mem hch
  have hma' : ¬ MartinAxiomAleph1In N.carrier :=
    fun h ↦ martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn h hst
  exact ⟨N, holds_largeTowerNumber hsc.not_towerNumberEqAleph1In
    (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hma hch)
    hma' false (by simp [hst]), hc, ha⟩

assert_standard_axioms exists_largeTowerNumber_tree_nontrivialAutomorphism

end TopologyByExample.Forcing

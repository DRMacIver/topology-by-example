/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Last.Compact
public import TopologyByExample.Forcing.CompactChains.Last.Splitting
public import TopologyByExample.Forcing.LadderChains.Iteration
public import TopologyByExample.Forcing.PointChains.Last
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.LadderRows.Ground
import TopologyByExample.Forcing.NoNewReals.GCH

/-!
# Three point principles with ladder uniformisation under GCH

Use the two lists of names in the same generic extension. The
single-family stages give free sets, the pairs of stages give the
compact point principles and the ladder stages solve every colouring
that appears. The size and chain condition of the iteration, together
with preservation of countable sets, suffice for GCH.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel ProperIteration NoNewReals LadderPoset LadderChains
open CompactPoints.Cells (Paired succ_not_mem_limits)
open PointProduct.Single (free_of_sites)

/-- A single model of GCH, ladder uniformisation, free sets for point families
and both compact point principles. -/
theorem exists_gch_ladder_points :
    ∃ N : CTM.{u}, GCHIn N.carrier ∧ LadderUniformisationIn N.carrier ∧
      PointFamiliesFreeIn N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
        SeqCompactPointsFullIn N.carrier := by
  obtain ⟨M, -, hg, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨E, L, l, T, S, hc, hl, he, ht, hs, hd⟩ := LadderPoset.exists_ground hD
  obtain ⟨b, hb, I, hI, hlim, hb₁, hb₂⟩ := LadderChains.exists_book hg
  let A := iteration S hb hI
  have hCH := gchIn_implies_chIn hg
  have ha : CHStages A := stages S hb hI hCH ht hs hd
  have hsm := small S hb hI ha
  have hn {α} (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :=
    noNew S hb hI hlim ha hg hs hd hα
  let P : Paired hb A := .of_orders hb (fun i ↦ IsLimitOrdinal i ∧ i ∉ I)
    (fun _ ↦ ha) (fun _ ↦ hsm) hn
    (fun hβ h ↦ .trans (.mix_left _ (ZFSet.mem_sep.mpr ⟨hβ, pairStage_limit h.1⟩))
      (.trans (.mix_right _ h.2) (.mix_left _ (ZFSet.mem_sep.mpr ⟨hβ, h.1⟩))))
    (fun {β} hβ h ↦ by
      have hβ' := (isLimitOrdinal_aleph2In (M := M.carrier)).2.2 β hβ
      have hnot : insert β β ∉ I := fun hi ↦
        succ_not_mem_limits (ZFSet.mem_sep.mpr ⟨hβ', hlim _ hi⟩)
      exact .trans (.mix_left _ (ZFSet.mem_sep.mpr ⟨hβ', pairStage_succ h.1⟩))
        (.trans (.mix_right _ hnot) (.mix_right _ succ_not_mem_limits)))
  obtain ⟨G, hG, -⟩ := exists_generic M (full A) (full A).one_mem_P
  refine ⟨M.extend _ hG, (hn _).gchIn_of_small hG hg ha.aleph2CC (hsm _ _),
    ladderUniformisationIn_last ha (cofinally_uniformises S hb hI ha hg) S.index_mem hl he hc hG,
    free_of_sites hCH hb₁ ha (hn _) hsm hG hb ?_,
    P.splitting hCH hb₂ hG, P.compact hCH hb₂ hG⟩
  exact fun i hi h ↦ .trans (.mix_left _ (ZFSet.mem_sep.mpr ⟨hi, pairStage_limit (hlim i h)⟩))
    (.mix_left _ h)

assert_standard_axioms exists_gch_ladder_points

end TopologyByExample.Forcing.UniverseProfile

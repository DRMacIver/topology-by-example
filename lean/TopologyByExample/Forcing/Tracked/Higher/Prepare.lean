/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Higher.Point
public import TopologyByExample.Forcing.CompactChains.Initial
import TopologyByExample.Forcing.CompactPoints.Preserve
import TopologyByExample.Forcing.PartitionForcing.SmallSets
import TopologyByExample.Forcing.Tracked.Closed
import TopologyByExample.Forcing.Tracked.Descend.Result
import TopologyByExample.Forcing.Tracked.TrackFree

/-!
# A preparatory order for the guarded free sequence request

In a model of CH choose a completion of the clopen algebra. The
countably closed preparation preserves it and provides levels with
joint closure. This makes a second good order available in every
extension by the first.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel TreePoset FarRelationRows CompactPoints CompactPoints.Cells
open PartitionForcing (small_trans small_countable)

variable {N : CTM.{u}} {A : Boundary.{u}} {R k z C : ZFSet.{u}}

/-- The request for a free sequence over the stage where the guess is decoded. -/
def free : Request.{u} := Request.ordinary pure_codedFreeF

private theorem two_orders (hr : A.Ready N.carrier) (h : A.Holds N.carrier)
    (hc : CHIn N.carrier) (E : Initial N.carrier R k z)
    (hR : R ⊆ ZFSet.prod (realsIn N.carrier) (realsIn N.carrier)) :
    ∃ Q, GoodPoset N Q ∧ HasInjectionIn N.carrier Q.P (aleph1In N.carrier) ∧
      ∀ H (hH : IsGeneric Q H), A.Holds (N.extend Q hH).carrier ∧
        ∃ P, GoodPoset (N.extend Q hH) P ∧ ∀ G (hG : IsGeneric P G),
          A.Holds ((N.extend Q hH).extend P hG).carrier ∧
            HasFreeSequenceOver N.carrier ((N.extend Q hH).extend P hG).carrier R := by
  obtain ⟨T, hT, hC, hl, hk⟩ := hr.exists_space h
  have ht := descend_totallyProper E.points E.mem E.ultra E.noFree
  have hP := descend_isCountablyClosed E.points E.mem E.ultra E.noFree
  refine ⟨E.poset, ⟨fun s hs ↦ ?_, descend_isPicIn E.points E.mem E.ultra E.noFree, ht⟩,
    closers_small hc E.mem E.points, fun H hH ↦ ?_⟩
  · obtain ⟨hm, hs, hcnt, -⟩ := (mem_closers aleph1In_mem).mp hs
    exact small_countable hm hcnt fun _ hx ↦ small_trans
      (ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In aleph1In_mem_aleph2In)
      (hs hx)
  have hT' := hl.of_closed hP hH
  have hC' := close_of_closed hT hC hP hH
  have h' := hk.holds ht hH hC'
  have ho := countablyClosed_aleph1In_eq N _ hP hH
  have he : realsIn (N.extend _ hH).carrier = realsIn N.carrier :=
    countablyClosed_powersetIn_omega_eq N _ hP hH
  have hh (hn : NoFree (N.extend _ hH).carrier R) :
      ∃ I, Prepared (N.extend _ hH).carrier R k I ∧ Joint (N.extend _ hH).carrier T R k I := by
    have hu := reachesUltra hT' hC' (PointList.extend E.points hP hH) hn
      (subset_genericExtension _ hH.one_mem E.mem) (isUltra_iff he E.ultra)
    exact exists_joint hc E.points E.mem E.ultra E.away E.noFree hH hT hT'.toGood hC' hn hu
  obtain ⟨P, hp, hh⟩ := exists_point h' (R := R) (he.symm ▸ hR) hT'.toGood hC' (hk.extend ht hH)
    fun hn ↦ ⟨k, hh hn⟩
  refine ⟨h', P, hp, fun G hG ↦ ?_⟩
  obtain ⟨h, hf⟩ := hh G hG
  refine ⟨h, ?_⟩
  unfold HasFreeSequenceOver at hf ⊢
  rwa [ho, show powersetIn (N.extend _ hH).carrier ZFSet.omega = _ from he] at hf

theorem exists_prepare (hr : A.Ready N.carrier) (h : A.Holds N.carrier)
    (hc : CHIn N.carrier) (hw : PowerOneLeTwoIn N.carrier) (hC : C ∈ N.carrier)
    (E : Initial N.carrier (relOf (realsIn N.carrier) C) k z) :
    ∃ Q, GoodPoset N Q ∧ ∀ H (hH : IsGeneric Q H), A.Holds (N.extend Q hH).carrier ∧
      free.prepare.test (N.extend Q hH).carrier (aleph1In N.carrier)
        A.key (realsIn N.carrier) C := by
  obtain ⟨Q, hQ, hsmall, hh⟩ := two_orders hr h hc E fun _ hx ↦ by
    obtain ⟨_, ha, _, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  refine ⟨Q, hQ, fun H hH ↦ ?_⟩
  have hs : N.carrier ⊆ (N.extend Q hH).carrier := subset_genericExtension _ hH.one_mem
  have ho := proper_preserves_aleph1 _ _ hQ.totallyProper.isProperIn hH
  have hw' := powerLe_extend hw hQ.totallyProper.isProperIn hsmall hH
  obtain ⟨h', P, hp, hh⟩ := hh H hH
  refine ⟨h', ?_⟩
  rw [← ho, free.prepare_iff hw' (hs hr.key_mem) (hs realsIn_mem) (hs hC)]
  refine ⟨P, hp, fun G hG ↦ ?_⟩
  obtain ⟨h'', hf⟩ := hh G hG
  have hs' : N.carrier ⊆ ((N.extend Q hH).extend P hG).carrier :=
    hs.trans (subset_genericExtension _ hG.one_mem)
  rw [ho]
  exact ⟨h'', (codedFreeF_iff hs' hC).mpr hf⟩

end TopologyByExample.Forcing.Tracked.Boundary

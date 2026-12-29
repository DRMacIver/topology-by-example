/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Descent.Presentation
public import TopologyByExample.Forcing.CompactChains.Initial
public import TopologyByExample.Forcing.PointChains.Formula.Coded
public import TopologyByExample.Forcing.SequentialModels.FreeTransfer
import TopologyByExample.Forcing.CompactPoints.FreeSequence
import TopologyByExample.Forcing.CompactPoints.Small
import TopologyByExample.Forcing.PartitionForcing.SmallSets

/-!
# Availability and effect of the two orders

Both forcings have hereditary size at most the size of the power set
of the first uncountable cardinal. The first forcing prepares levels
for the second whenever the relation still has no free sequence. The
second adds a free sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open TransitiveModel TreePoset FarRelationRows NamedOrder NoNewReals PointProduct.FreeCopy
open PartitionForcing (small_countable small_trans)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ R k z I : ZFSet.{u}}

section Coding

variable (hκ : κ ∈ V) (hpair : ∀ a ∈ κ, ∀ b ∈ κ, ZFSet.pair a b ∈ κ)
  (hpw : HasInjectionIn V (powersetIn V (aleph1In V)) κ)

include hpair hpw

theorem exists_coding (Q : ForcingPoset V) (hQ : Q.P ⊆ PartitionForcing.Small V) :
    ∃ r, ∃ (hr : r ∈ V) (ho : IsOrderOn (pairs κ) r),
      Nonempty (Coding (orderPoset (pairs_mem hκ) hr ho) Q) := by
  obtain ⟨l, hl, hr, hω, hSm, hlt⟩ := exists_large hκ hpair hpw
  have h := tc_injection hl hr hω hlt (Q := Q)
    (subset_mem_heredCardLtIn_of_mem hl hr.1 Q.P_mem hSm hQ)
  obtain ⟨s, hs, L⟩ := exists_lists_of_size hκ (code_mem Q) h
  have hm := codedOrder_mem (Q := Q) hκ hs
  exact ⟨_, hm, L.isOrderOn, ⟨Coding.ofLists (pairs_mem hκ) hm L.isOrderOn hκ hs L rfl⟩⟩

theorem Initial.exists_order_for (E : Initial V R k z) :
    ∃ r, ∃ (hr : r ∈ V) (ho : IsOrderOn (pairs κ) r),
      ∃ A : Preparation (orderPoset (pairs_mem hκ) hr ho), A.R = R ∧ A.k = k ∧ A.z = z := by
  have hs : E.poset.P ⊆ PartitionForcing.Small V := by
    intro c hc
    obtain ⟨hc, hs, hcc, -⟩ := (mem_closers aleph1In_mem).mp hc
    exact small_countable hc hcc fun ξ hξ ↦ small_trans
      (ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In aleph1In_mem_aleph2In)
      (hs hξ)
  obtain ⟨r, hr, ho, ⟨C⟩⟩ := exists_coding hκ hpair hpw E.poset hs
  exact ⟨r, hr, ho, ⟨R, k, z, E.poset.one, E, E.poset.one_mem_P, E.poset.le_one, C⟩, rfl,
    rfl, rfl⟩

theorem Initial.exists_order (E : Initial V R k z) :
    ∃ r, ∃ (hr : r ∈ V) (ho : IsOrderOn (pairs κ) r),
      ∃ A : Preparation (orderPoset (pairs_mem hκ) hr ho), A.R = R := by
  obtain ⟨r, hr, ho, A, hA, -⟩ := E.exists_order_for hκ hpair hpw
  exact ⟨r, hr, ho, A, hA⟩

theorem Prepared.exists_order (E : Prepared V R k I) (hs : R ⊆ ZFSet.prod (realsIn V) (realsIn V)) :
    ∃ r, ∃ (hr : r ∈ V) (ho : IsOrderOn (pairs κ) r),
      ∃ A : Presentation (orderPoset (pairs_mem hκ) hr ho), A.R = R := by
  obtain ⟨r, hr, ho, ⟨C⟩⟩ := exists_coding hκ hpair hpw E.setting.poset
    (E.setting.conds_subset_small E.ch hs)
  exact ⟨r, hr, ho, ⟨R, k, I, E, C⟩, rfl⟩

end Coding

variable {N : CTM.{u}} {Q : ForcingPoset N.carrier} {H : Set ZFSet.{u}}

theorem Preparation.prepared (A : Preparation Q) (hCH : CHIn N.carrier) (hH : IsGeneric Q H)
    (hn : NoFree (N.extend Q hH).carrier A.R) :
    ∃ k I, Prepared (N.extend Q hH).carrier A.R k I := by
  obtain ⟨H', hH', he⟩ := A.copy.exists_extend hH
  have key {U U' : Set ZFSet.{u}} [TransitiveModel U] [TransitiveModel U'] (e : U = U')
      (h : NoFree U A.R → ∃ k I, Prepared U A.R k I) :
      NoFree U' A.R → ∃ k I, Prepared U' A.R k I := e ▸ h
  refine key he ?_ hn
  obtain ⟨I, L, hL, S, hc, hC, hp, hs⟩ := exists_closed_pointSetting hCH A.start.points
    A.start.mem A.start.ultra A.start.away A.start.noFree hH'
  exact fun h ↦ ⟨A.k, I, S, L, hL, hc, h, hC, hp, hs⟩

theorem Presentation.free (A : Presentation Q) (hH : IsGeneric Q H) :
    HasFreeSequenceOver N.carrier (N.extend Q hH).carrier A.R := by
  obtain ⟨H', hH', he⟩ := A.coding.copy.exists_extend hH
  have ht := A.S.totallyProper A.ready.ch A.ready.close A.ready.noFree A.ready.supplied
  rw [← he]
  exact A.S.hasFreeSequenceOver A.ready.close A.ready.pointed hH'
    (proper_preserves_aleph1 _ _ ht.isProperIn hH')

end TopologyByExample.Forcing.CompactPoints.Cells

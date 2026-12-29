/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Last.Stages
public import TopologyByExample.Forcing.CompactChains.Splitting.Outside
import TopologyByExample.Forcing.FarRelationRows.Ultra
import TopologyByExample.Forcing.FarRelationRows.Reflect

/-!
# Splitting far relations in the final model

An ordinary cluster point of ultrafilters is also a cluster point for
any far relation, since far sets are disjoint. A list closed under such
cluster points, together with an ultrafilter outside it, therefore
supplies all the hypotheses for the first order of the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open TransitiveModel ProperIteration StageReflect FarRelationRows

namespace Splitting

/-- Every splitting relation with no free sequence gives an initial list under CH. -/
theorem exists_initial {V : Set ZFSet.{u}} [TransitiveModel V] {R : ZFSet.{u}}
    (hCH : CHIn V) (S : FarRel V R) (hs : IsSplittingFarOn ZFSet.omega (realsIn V) R)
    (hn : NoFree V R) : ∃ k z, Initial V R k z := by
  obtain ⟨r, L⟩ := exists_list hCH
  obtain ⟨z, hz, hu, ha⟩ := L.outside hCH S hs
  let k := ZFSet.pairSep (fun ξ A ↦ A ∈ apply r ξ) (aleph1In V) (realsIn V)
  have hk : k ∈ V := by
    refine pairSep_mem ?_ aleph1In_mem realsIn_mem
    exact .mem' (.var 1) (.apply (.const L.mem) (.var 0))
  have hm {ξ A} (hξ : ξ ∈ aleph1In V) : In k ξ A ↔ A ∈ apply r ξ :=
    pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hξ, (L.ultra ξ hξ).sub h, h⟩⟩
  refine ⟨k, z, ⟨S, S.far_empty hs, aleph1In_mem, hk, ?_, ?_, ?_, ?_⟩, hz, isUltra hu, ?_, hn⟩
  · intro p hp
    obtain ⟨ξ, hξ, A, hA, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hA⟩
  · intro ξ hξ
    have he : In k ξ = (· ∈ apply r ξ) := funext fun _ ↦ propext (hm hξ)
    rw [he]
    exact isUltra (L.ultra ξ hξ)
  · intro f hf hff
    obtain ⟨ξ, hξ, hc⟩ := L.cluster f hf hff
    refine ⟨ξ, hξ, fun A hA a ha hFar hx m hm' ↦ ?_⟩
    obtain ⟨n, hn, hmn, h⟩ := hc a ((hm hξ).mp hx) m hm'
    refine ⟨n, hn, hmn, fun h' ↦ ?_⟩
    have hi := apply_mem_codomain hff hn
    have ht := isUltra (L.ultra _ hi)
    obtain ⟨i, hi⟩ := ht.nonempty (ht.inter ((hm hi).mp h') h)
    exact S.far.2.1 _ hA _ ha hFar i (ZFSet.mem_inter.mp hi).1 (ZFSet.mem_inter.mp hi).2
  · refine ⟨_, omega_mem, omega_subset_aleph1In, isCountableIn_omega,
      fun A hA h a ha hFar ↦ ?_⟩
    rw [ZFSet.eq_empty]
    intro n hn
    have hw := sub_omega ha hn
    exact S.far.2.1 _ hA _ ha hFar n (L.principal n hw _ ((hm (omega_subset_aleph1In hw)).mp
      (h n hw))) hn
  · intro ξ hξ
    obtain ⟨A, hA, a, ha, hf⟩ := ha ξ hξ
    exact ⟨A, (L.ultra ξ hξ).sub hA, (hm hξ).mpr hA, a, hu.sub ha, ha, hf⟩

end Splitting

/-- In the last model, every splitting far relation has a free sequence. -/
theorem Paired.splitting {M : CTM.{u}} {b : ZFSet.{u}} {hb : b ∈ M.carrier}
    {S : CSIterSpec M (aleph2In M.carrier)} (P : Paired hb S)
    (hCH : CHIn M.carrier) (hbook : PairBookOn M.carrier b P.site) {G : Set ZFSet.{u}}
    (hG : IsGeneric (full S) G) :
    SplittingFarHasFreeSequenceIn (finalModel hG).carrier := by
  refine splittingFarHasFreeSequenceIn_of_chStages hG (P.stages hCH)
    fun α hα _ R hR hsub hF hs ↦ ?_
  refine P.free_of_initial hCH hbook hG hα hR hsub fun N hN hr hc hn ↦ ?_
  exact Splitting.exists_initial hc ⟨hN hR, hr ▸ hF⟩ (hr ▸ hs) hn

/-- The original paired iteration gives free sequences for splitting far relations. -/
theorem splitting {M : CTM.{u}} {b : ZFSet.{u}} (hb : b ∈ M.carrier)
    (hCH : CHIn M.carrier) (hbook : PairBook M.carrier b) {G : Set ZFSet.{u}}
    (hG : IsGeneric (full (iteration hb)) G) :
    SplittingFarHasFreeSequenceIn (finalModel hG).carrier :=
  (unguarded hb).splitting hCH hbook hG

end TopologyByExample.Forcing.CompactPoints.Cells

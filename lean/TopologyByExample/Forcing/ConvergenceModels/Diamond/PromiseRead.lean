/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiamondModels.SacksRead
public import TopologyByExample.Forcing.PartitionPromise.Iterand
public import TopologyByExample.Forcing.ConvergenceModels.Diamond.TraceFinal
import TopologyByExample.Forcing.ConvergenceModels.MoreIterationModels
import TopologyByExample.Forcing.PartitionPromise.Rows
import TopologyByExample.Forcing.ConvergenceModels.Diamond.TraceValues

/-!
# The splitting diamond after the iteration of the forcing with promises

The generic filters of the forcing with promises read functions on the natural numbers from the
trees of their conditions, in the same way as the generic filters of perfect set forcing. The empty
family of promises is allowed, so each perfect tree occurs in a condition, and we may choose a tree
which gives all values on the members of countably many infinite sets. The iterands meet countably
many traces, so the splitting diamond holds after the countable support iteration of length `ω₂`
over a model of CH.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceIteration

open TransitiveModel DiamondModels PartitionPromise ProperIteration Runs PPointLimit
open LaverHitting.Successor (stage)
open TreePoset (powN powN_mem mem_powN mem_pairN checkN_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Sh n π κ : ZFSet.{u}}

/-- A generic filter of the forcing with promises reads exactly one value at each number. -/
theorem shows_promise (h : IsReading Sh) (hSh : Sh ∈ V) {H : Set ZFSet.{u}}
    (hH : IsGeneric (promisePoset V) H) (hn : n ∈ ZFSet.omega) :
    ∃ l ∈ ZFSet.omega, Shows Sh H n l ∧ ∀ l' ∈ ZFSet.omega, Shows Sh H n l' → l' = l := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := (promisePoset V).P_mem
  have hU := nodeSets_mem (V := V)
  have hF := families_mem (V := V)
  have hnV : n ∈ V := trans hw hn
  obtain ⟨N, hN⟩ := h.total n hn
  have hnode {T F : ZFSet.{u}} (hT : ZFSet.pair T F ∈ (promisePoset V).P) :
      ∃ t ∈ T, t ∈ rndBinSeqs ∧ ∃ k ∈ ZFSet.omega, Tr Sh t n k := by
    have hT := (mem_iff.mp hT).2.1
    obtain ⟨t, ht, -, hnt⟩ := exists_long_sacks hT hT.2.2.1 N
    exact ⟨t, ht, hT.2.1 ht, hN t (hT.2.1 ht) hnt⟩
  let D := ZFSet.sep (fun c ↦ ∃ T ∈ nodeSets V, ∃ F ∈ families V, c = ZFSet.pair T F ∧
    ∃ l ∈ ZFSet.omega, ∀ t ∈ T, ∀ k ∈ ZFSet.omega,
      ZFSet.pair t (ZFSet.pair n k) ∈ Sh → k = l) (promisePoset V).P
  have hD : D ∈ V := sep_mem_of_definable (by zfdef) hP
  obtain ⟨c, hc, hcD⟩ := hH.meets_dense D hD fun c hc ↦ by
    obtain ⟨T, F, rfl⟩ := exists_pair hc
    obtain ⟨t, ht, htB, k, hk, hkt⟩ := hnode hc
    have hle := cone_le hc ht
    have hm := mem_iff.mp hle.mem_left
    refine ⟨_, ZFSet.mem_sep.mpr ⟨hle.mem_left, _, hm.2.mem_nodeSets, F, hm.1.mem_families, rfl,
      k, hk, fun s hs k' hk' hsk ↦ ?_⟩, hle⟩
    have hsB := hm.2.1.2.1 hs
    obtain ⟨-, hst | hts⟩ := ZFSet.mem_sep.mp hs
    · exact h.unique htB hn hk' hk (h.mono hsB htB hn hk' hst hsk) hkt
    · exact h.unique hsB hn hk' hk hsk (h.mono htB hsB hn hk hts hkt)
  obtain ⟨-, T, -, F, -, rfl, l, hl, hTl⟩ := ZFSet.mem_sep.mp hcD
  refine ⟨l, hl, ⟨T, F, hc, hTl⟩, fun l' hl' ⟨T', F', hT', h'⟩ ↦ ?_⟩
  obtain ⟨r, hr, h1, h2⟩ := hH.directed hc hT'
  obtain ⟨R, E, rfl⟩ := exists_pair (hH.subset hr)
  obtain ⟨t, ht, -, k, hk, hkt⟩ := hnode (hH.subset hr)
  exact (h' t ((le_iff.mp h2).2.2.1 ht) k hk hkt).symm.trans
    (hTl t ((le_iff.mp h1).2.2.1 ht) k hk hkt)

variable {M : CTM.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)

/-- **All coordinates of the iteration of the forcing with promises read functions.** -/
theorem reading_promise (hπ : π ∈ M.carrier)
    (hπa : ∀ a b c : ℕ, ZFSet.pair (ZFSet.pair (zfNat a) (zfNat b)) (zfNat.{u} c) ∈ π ↔
      c = Nat.pair a b) : Reading (promiseSpec M hκ ho) κ rndBinSeqs (showsBlock π) := by
  have hev := (supplies_promise M hκ ho).stage
  have hκi := ZFSet.mem_insert κ κ
  refine ⟨fun p hp γ hγ hγκ ↦ ?_, rfl, fun γ hγ _ K hK T F hTF ↦ ?_, fun γ hγ _ K hK H hH n hn ↦ ?_,
    fun γ hγ _ K hK I hI hIc Y hY hinf ↦ ?_⟩
  · have hP := (top (promiseSpec M hκ ho)).P_mem
    have hPγ := (stage (promiseSpec M hκ ho) hγκ).P_mem
    have hsub : (stage (promiseSpec M hκ ho) hγκ).P ⊆ (top (promiseSpec M hκ ho)).P :=
      fun _ h ↦ Unpredictable.mem_mono hκi (ho.isTransitive _ hγκ) h
    have hB := checkN_mem (M := M.carrier) rndBinSeqs_mem
    have h1 : treeN M.carrier (stage (promiseSpec M hκ ho) hγκ).P ⊆
        treeN M.carrier (top (promiseSpec M hκ ho)).P := fun τ hτ ↦ by
      obtain ⟨h, h'⟩ := (mem_powN hPγ hB).mp hτ
      refine (mem_powN hP hB).mpr ⟨h, fun z hz ↦ ?_⟩
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h' hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hsub hb⟩
    have h2 := (((mem_csIterP _ hκi).mp hp).2.2.2.2 γ hγκ hγ).1
    rw [csIterStageQ_B] at h2
    obtain ⟨τ, hτ, σ, hσ, he⟩ := mem_pairN.mp h2
    refine ⟨τ, h1 hτ, σ, ?_, he⟩
    obtain ⟨h, h'⟩ := (mem_powN hPγ (treeN_mem hPγ)).mp hσ
    refine (mem_powN hP (treeN_mem hP)).mpr ⟨h, fun z hz ↦ ?_⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h' hz)
    exact ZFSet.pair_mem_prod.mpr ⟨h1 ha, hsub hb⟩
  · rw [hev γ hγ K hK] at hTF
    exact (mem_iff.mp hTF).2.1.2.1
  · rw [hev γ hγ K hK] at hH
    have := transitiveModel_genericExtension hK
    exact shows_promise (isReading_showsBlock hπa)
      (subset_genericExtension _ hK.one_mem (showsBlock_mem hπ)) hH hn
  · have := transitiveModel_genericExtension hK
    rw [hev γ hγ K hK]
    obtain ⟨T, hT, h⟩ := exists_tree_values hπa
      (subset_genericExtension _ hK.one_mem hπ) hI hIc hY hinf
    exact ⟨T, ∅, mem_iff.mpr ⟨rows_empty, hT, fun a ha ↦ (ZFSet.notMem_empty a ha).elim⟩, h⟩

/-- **The splitting diamond holds after the iteration of the forcing with promises.** -/
theorem splittingDiamondIn_promise {G : Set ZFSet.{u}} (hCH : CHIn M.carrier)
    (hG : IsGeneric (csIterPoset M (promiseSpec M aleph2In_mem isOrdinal_aleph2In)
      (ZFSet.mem_insert _ _)) G) : SplittingDiamondIn (M.extend _ hG).carrier := by
  obtain ⟨π, hπ, hπa⟩ := CreatureQSet.exists_graph_of_primrec (V := M.carrier) Primrec₂.natPair
  exact splittingDiamondIn_of_meetsTraces hG (supplies_promise_isPicIn M _ _).stage hCH
    (((supplies_promise_finitelyDecisive M _ _).mono
      fun _ _ ↦ meetsTraces_of_finitelyDecisive).stage)
    (reading_promise _ _ hπ hπa) aleph2In_mem rndBinSeqs_mem (showsBlock_mem hπ) fun _ h _ ↦ h

end TopologyByExample.Forcing.TraceIteration

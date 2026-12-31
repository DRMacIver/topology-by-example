/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverMasks.Edges
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A table of limits along a Laver tree

Choose the retained successors and limit lists at every splitting
node in the model. Prune all nodes together. The resulting conditions
form a dense set below the condition giving pure decisions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing
namespace LaverMasks

open TransitiveModel

open LaverBlocks AgreementSlalom

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {T S s Z C w τ : ZFSet.{u}}

/-- A table of finite subsets of the ground-model real line, indexed by nodes. -/
def Tables (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  funsIn M (finSeqs ZFSet.omega) (finSubsetsIn M (powersetIn M ZFSet.omega))

theorem tables_mem : Tables M ∈ M :=
  funsIn_mem (finSeqs_mem_of_mem omega_mem) (finSubsetsIn_mem (powersetIn_mem omega_mem))

theorem mem_tables {A : ZFSet.{u}} : A ∈ Tables M ↔
    A ∈ M ∧ ZFSet.IsFunc (finSeqs ZFSet.omega) (finSubsetsIn M (powersetIn M ZFSet.omega)) A :=
  mem_funsIn (finSeqs_mem_of_mem omega_mem) (finSubsetsIn_mem (powersetIn_mem omega_mem))

/-- The lists decided above each node eventually approximate the corresponding
row of the table at every fixed precision. -/
def Approximates (M : Set ZFSet.{u}) [TransitiveModel M] (C Z w T : ZFSet.{u}) : Prop :=
  ∃ s ∈ T, ((laverPoset M).Le T (laverPoset M).one ∧ IsLaverStem T s) ∧
    ∃ A ∈ Tables M, ∀ t ∈ T, s ⊆ t → ∀ m ∈ ZFSet.omega, ∃ N ∈ ZFSet.omega,
      ∀ k ∈ ZFSet.omega, snoc t k ∈ T → N ⊆ k → Near M C Z w T t k (apply A t) m

private theorem def_approximates (hc : C ∈ M) (hz : Z ∈ M) (hw : w ∈ M) :
    Definable1 M (Approximates M C Z w) := by
  have ht : IsLaverTree M (laverPoset M).one := mem_laverP.mp (laverPoset M).one_mem_P
  have hp : laverP M ∈ M := laverP_mem
  have hb : powersetIn M ZFSet.omega ∈ M := powersetIn_mem omega_mem
  have ha : Tables M ∈ M := tables_mem
  unfold Approximates Near Label ListAt snoc HasInjectionIn IsInjection Close Bit
  zfdef [definable2_laver_le_stem ht]

private theorem approximate (hS : IsLaverTree M S) (hs : IsLaverStem S s) (hC : C ∈ M)
    (hw : w ∈ omegaFunsIn M) (hZ : Z ∈ M) (hr : ReadsLists M Z w S s) :
    ∃ T, (laverPoset M).Le T S ∧ Approximates M C Z w T := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hp := powersetIn_mem hω
  have hf := finSubsetsIn_mem hp
  have hsm := trans hS.1 hs.1
  have hsm' := hS.1
  have hd := def_retains hC hZ (mem_omegaFunsIn.mp hw).1 hS.1
  let P (t R : ZFSet.{u}) := s ⊆ t →
    ∃ U ∈ finSubsetsIn M (powersetIn M ZFSet.omega), Retains M C Z w S t R U
  have hdef : Definable2 M P := by unfold P; zfdef [hd]
  obtain ⟨B, hB, -, hb⟩ := exists_selector_of_definable hS.1 hp hdef fun t ht ↦ by
    by_cases h : s ⊆ t
    · obtain ⟨R, hR, hr⟩ := retain hS hs hC hw hZ hr ht h
      exact ⟨R, hR, fun _ ↦ hr⟩
    exact ⟨_, (mem_powersetIn hω).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩,
      fun h' ↦ (h h').elim⟩
  let Q (t U : ZFSet.{u}) := t ∈ S ∧ s ⊆ t → Retains M C Z w S t (apply B t) U
  have hdef' : Definable2 M Q := by unfold Q; zfdef [hd]
  obtain ⟨A, hA, hAf, ha⟩ := exists_selector_of_definable (finSeqs_mem_of_mem hω)
    hf hdef' fun t _ ↦ by
      by_cases h : t ∈ S ∧ s ⊆ t
      · obtain ⟨U, hU, he⟩ := hb t h.1 h.2
        exact ⟨U, hU, fun _ ↦ he⟩
      exact ⟨_, empty_mem_finSubsetsIn hp, fun h' ↦ (h h').elim⟩
  have hd' : Definable2 M (fun t k ↦ k ∈ apply B t) := by zfdef
  obtain ⟨T, ht, hsT, hT⟩ := prune hS hs hd' fun t ht hst n hn ↦ by
    obtain ⟨hi, he, -⟩ := ha t (hS.2.1 ht) ⟨ht, hst⟩
    obtain ⟨k, hk, hnk⟩ := hi.2 n hn
    exact ⟨k, hi.1 hk, hnk, he k hk, hk⟩
  have hsub := (laverPoset_le_iff.mp ht).2.2
  refine ⟨T, ht, s, hsT.1, ⟨ForcingPoset.le_one' ht.mem_left, hsT⟩,
    A, mem_tables.mpr ⟨hA, hAf⟩, fun t ht hst m hm ↦ ?_⟩
  obtain ⟨N, hN, he⟩ := (ha t (hS.2.1 (hsub ht)) ⟨hsub ht, hst⟩).2.2 m hm
  exact ⟨N, hN, fun k hk hkt hn ↦
    (he k (hT t ht hst k hk hkt) hn).mono hsub hkt⟩

/-- Meet the dense set of trees furnished with approximating tables. -/
theorem generic_table {G : Set ZFSet.{u}} (hG : IsGeneric (laverPoset M) G)
    (ht : T ∈ G) (hc : C ∈ M) (hτ : τ ∈ M) (hw : w ∈ omegaFunsIn M)
    (h : ∀ U, (laverPoset M).Le U T → Refinable M τ w U) :
    ∃ V ∈ G, Approximates M C (decisions M τ) w V := by
  have hz := decisions_mem hτ
  obtain ⟨V, hv, hp, -⟩ := hG.meets_definable_denseBelow ht
    (def_approximates hc hz (mem_omegaFunsIn.mp hw).1) fun U hu hut ↦ by
      have hU := mem_laverP.mp hu
      obtain ⟨s, hs⟩ := hU.2.2.2
      obtain ⟨S, hsu, hss, hl⟩ := read_lists hτ hw (fun _ hu ↦ h _ (hu.trans hut)) hU hs
      obtain ⟨V, hV, hp⟩ := approximate (laverPoset_le_iff.mp hsu).1 hss hc hw hz hl
      exact ⟨V, hV.mem_left, hV.trans hsu, hp⟩
  exact ⟨V, hv, hp⟩

end LaverMasks

end TopologyByExample.Forcing

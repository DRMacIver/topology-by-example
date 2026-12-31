/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.SortedStages
public import TopologyByExample.Forcing.GenericLSpace.Iterate
public import TopologyByExample.Forcing.RandomTreeIteration.Reals

/-!
# Interleaving sorted orders with narrow forcing

Conditions of one colour in the narrow forcing are linked, allowing these stages in
a sorted iteration. The same colouring is clustered, so such stages also preserve
spined catching. Using the narrow forcing cofinally raises the uniformity of the
meagre ideal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler Book CccPrecaliber IndependentSplitting

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {L J β : ZFSet.{u}}

namespace Narrow

/-- Choose a copy of the forcing of finite sequences avoiding narrow sets. -/
def rule (L : ZFSet.{u}) : Book.Rule M := fun B _ F _ hβ ↦
  ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K, ∃ e ∈ (M.extend _ hK).carrier,
    IsCopy (M.extend _ hK).carrier ZFSet.omega natSeqs L (B.listed (B.index_lt hβ) F K)
      (aleph1In M.carrier) e

theorem followable (hCH : CHIn M.carrier) (hL : L ∈ M.carrier) :
    (rule (M := M) L).Followable := by
  obtain ⟨Φ, hΦ, hspec⟩ := exists_property.{u}
  have hp := pair_mem omega_mem (pair_mem natSeqs_mem hL)
  refine (followable_has hΦ hp ?_).congr fun B _ _ F _ α hα ↦
    forall₂_congr fun K hK ↦ hspec _ _ _ _ (subset_genericExtension _ hK.one_mem hL)
  intro B α hα K hK
  have hL' : L ∈ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem hL
  obtain ⟨h1, hCH'⟩ := FSBook.stage_ch M B.mem B.func hCH hα hK
  obtain ⟨R, hR, hRs, h⟩ := exists_isCopy hCH' hL'
  rw [h1] at hRs h
  exact ⟨R, hR, hRs, (hspec _ _ _ _ hL').mpr h⟩

/-- A copy of the narrow forcing comes with a countable cover by linked sets. -/
theorem centredAt (hL : L ∈ M.carrier) (hG : IsGeneric (B.poset B.index_top) G)
    (hβ : β ∈ aleph2In M.carrier) {F : ZFSet.{u}}
    (h : rule L B F (apply B.f β) β hβ) : CentredAt hG hβ := by
  have hi := B.index_lt hβ
  have hN := ground_subset hG hi
  have hO := hN aleph1In_mem
  obtain ⟨e, he, h⟩ := h _ (res_gen hG hi)
  obtain ⟨c, hc, hcl, hp, -⟩ := h.exists_clustered (hN hL) hO he
  refine ⟨ZFSet.pairSep (fun n p ↦ ZFSet.pair p n ∈ c) ZFSet.omega (aleph1In M.carrier),
    pairSep_mem (by zfdef) omega_mem hO, fun p h ↦ ?_, fun n _ p h q h' hp' hq' ↦
      hp p h q h' n (pair_mem_pairSep.mp hp').2.2 (pair_mem_pairSep.mp hq').2.2⟩
  obtain ⟨n, hn, -⟩ := hcl.func.2 p h
  have hn' := (ZFSet.pair_mem_prod.mp (hcl.func.1 hn)).2
  exact ⟨n, hn', pair_mem_pairSep.mpr ⟨hn', h, hn⟩⟩

/-- Cofinal visits to the narrow rule make `non(ℳ)` large. -/
theorem largeUniformity (hJ : J ∈ M.carrier) (hi : IsInjection rndBinSeqs ZFSet.omega J)
    (hv : B.Visits (rule (levels J))) (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier :=
  (not_meagreUniformity_and_not_meagreCovering hJ hi (levels_mem hJ)
    (fun γ hγ ↦ hv _ (name_mem (B := B) hγ) γ hγ) hG).1

end Narrow

namespace EfimovSpace.SortedSteps

variable {S : Setup M} {s : Bool}
  (hB : SortedSteps S s B (Narrow.rule L) (SomeSet Sorted.WithSort) ZFSet.omega)
  (hL : L ∈ M.carrier)

include hB hL

theorem good_narrow (hβ : β ∈ aleph2In M.carrier) : B.Good β :=
  hB.good_of hβ fun _ _ h ↦ (Narrow.good_of_isCopy hL hβ h).1

theorem sortedAt_narrow (hG : IsGeneric (B.poset B.index_top) G) (hβ : β ∈ aleph2In M.carrier) :
    Sorted.SortedAt hG hβ := by
  refine sortedAt_of hG hβ (hB.good_narrow hL hβ) ?_
  by_cases hl : IsLim β
  · obtain ⟨_, _, hc⟩ := hB.cohenCentring hβ hl (res_gen hG _)
    exact .inr (hc.exists_map (ground_subset hG _ aleph1In_mem))
  rcases hB.succ β hβ hl with ⟨-, hs⟩ | ⟨_, _, h⟩
  · exact .inl hs
  exact .inr (Narrow.centredAt hL hG hβ h)

/-- All iterands have countable traces or a clustered colouring. -/
theorem traced_narrow (I : ZFSet.{u}) : B.Traced I := by
  intro β hβ hg K hK
  rcases hB.traces_or_rule hβ hK with ht | ⟨_, _, h⟩
  · exact .inr (.inl (uniformTraces_of_countable hβ hg hK ht))
  obtain ⟨c, hc, hcl, -⟩ := (Narrow.good_of_isCopy hL hβ h).2 K hK
  exact .inl ⟨c, hc, hcl⟩

end EfimovSpace.SortedSteps

end TopologyByExample.Forcing

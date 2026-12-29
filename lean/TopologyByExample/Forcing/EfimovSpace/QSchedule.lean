/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.CentredLabels
import TopologyByExample.Forcing.FilledTowers.NiceBook
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Scheduling the Q-set and the slim sorted orders

Reserve limits for the Cohen forcing and interleave the orders with linked
colourings among the slim sorted orders. A third kind of request may be made
cofinally as long as its orders are centred and preserve labelled catching.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel IndependentSplitting Sorted Book

variable {M₀ M : CTM.{u}} {S : Setup M} {B : Book M} {d : EscapeData.{u}} {n sh : Bool}
  {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Local specifications for a sorted iteration with centred companions. -/
abbrev LabelSchedule (S : Setup M) (sh : Bool) (B : Book M) (d : EscapeData.{u}) (n : Bool) :=
  SortedSchedule S sh B (fun B _ _ _ hβ ↦ B.CentredLabels d n hβ)

namespace LabelSchedule

variable (hB : LabelSchedule S sh B d n)
include hB

theorem good (hβ : β ∈ aleph2In M.carrier) : B.Good β :=
  hB.good_of hβ fun _ _ h ↦ h.good

/-- The limit stages obey the same local requirements as the centred companions. -/
theorem sort_or_centred (hβ : β ∈ aleph2In M.carrier) :
    (sh ∧ Sorts B hβ) ∨ B.CentredLabels d n hβ := by
  by_cases hl : IsLim β
  · exact .inr (.of_cohen hβ (hB.lim β hβ hl))
  exact (hB.succ β hβ hl).imp_right fun ⟨_, _, h⟩ ↦ h

theorem sortedAt (hG : IsGeneric (B.poset B.index_top) G) (hβ : β ∈ aleph2In M.carrier) :
    SortedAt hG hβ := by
  refine SortedSteps.sortedAt_of hG hβ (hB.good hβ) ?_
  rcases hB.sort_or_centred hβ with ⟨-, hs⟩ | h
  · exact .inl hs
  exact .inr (centredAt_of_sigmaCentred hG hβ h.good (h.centred _ (res_gen hG _)))

theorem labelledSteps : B.LabelledSteps d n := by
  intro β hβ _ K hK
  rcases hB.traces_or_rule hβ hK with ht | ⟨-, -, h⟩
  · exact .inl ht
  exact h.labels K hK

end LabelSchedule

/-- Add the Q-set requests to the schedule, retaining visits to an auxiliary rule. -/
theorem exists_labelSchedule (hstart : CohenStart M₀ M d) (S : Setup M) (sh : Bool)
    {R : Book.Rule M} (hR : R.Followable)
    (hc : ∀ B : Book M, ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ∀ F,
      R B F (apply B.f β) β hβ → B.CentredLabels d n hβ) :
    ∃ B : Book M, LabelSchedule S sh B d n ∧ B.Ready d ∅ False ∧ B.Visits R := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hpow := hstart.gch _ h1 isCardinalIn_aleph1In omega_subset_aleph1In
  have hd := hstart.data
  let Fn := finSubsetsIn M.carrier (aleph1In M.carrier)
  let U : Book.Rule M := fun B _ F _ hα ↦
    ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      Nice d Fn ∅ False (M.extend _ hK).carrier (B.listed (B.index_lt hα) F K)
  have hU : Book.IsRule U := MixedTower.isRule_nice False (by
    simp only [niceParams, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨hd.W, hd.Z, hd.F, finSubsetsIn_mem h1, empty_mem M.carrier, omega_mem,
      empty_mem M.carrier, prod_mem hd.W (empty_mem M.carrier)⟩)
  obtain ⟨P, hP, hPs, hp⟩ := exists_cohenOrder S.code.mem
  obtain ⟨B, hu, hr, hsort, hl, -, hs⟩ := exists_keeping_reserved_pair hpow
    (followable_constant hP hPs) S.raw_mem S.raw_func (hR.keep hU) hR
    (isRule_has (Φ := SomeSet WithSort) pureFormula_withSort.ex omega_mem) sh
  refine ⟨B, ⟨⟨fun α hα h K hK ↦ ?_, fun α hα h ↦ ?_⟩, fun he ↦ .of_keep (hsort he)⟩,
    hstart.ready (empty_mem M.carrier) hu.returns, hr⟩
  · have he : B.rel hα K = P :=
      hl α hα (fun γ _ hαγ ↦ not_isLim_succ (a := γ) (hαγ ▸ h)) K hK
    rwa [he]
  · obtain ⟨a, ha, he⟩ := (isLim_or_succ (isOrdinal_aleph2In.mem hα)).resolve_left h
    obtain ⟨F, hF, h | h⟩ := hs α hα fun hn ↦ hn a ha he
    · exact .inl h
    refine .inr ⟨F, hF, ?_⟩
    rcases h with h | h
    · exact (Rule.keep_or h).elim (CentredLabels.of_nice hstart.index hα) (hc B α hα F)
    exact hc B α hα F h

/-- The auxiliary rule can introduce the narrow forcing or simply repeat Cohen. -/
theorem exists_labelSchedule_uniformity (h : CohenStart M₀ M d) (S : Setup M) (n sh : Bool) :
    ∃ B : Book M, LabelSchedule S sh B d n ∧ B.Ready d ∅ False ∧
      ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G,
        n → ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier := by
  cases n
  · obtain ⟨P, hP, hPs, hp⟩ := exists_cohenOrder S.code.mem
    obtain ⟨B, hB, hr, -⟩ := exists_labelSchedule (n := false) h S sh
      (followable_constant hP hPs) fun B β hβ _ hc ↦ by
        refine CentredLabels.of_cohen (S := S) hβ fun K hK ↦ ?_
        have he : B.rel hβ K = P := hc K hK
        rwa [he]
    exact ⟨B, hB, hr, fun _ _ h ↦ (Bool.false_ne_true h).elim⟩
  · obtain ⟨J, hJ, hJi⟩ := isCountableIn_rndBinSeqs (M := M.carrier)
    have hL := Narrow.levels_mem hJ
    obtain ⟨B, hB, hr, hv⟩ := exists_labelSchedule h S sh
      (Narrow.followable (gchIn_implies_chIn h.gch) hL)
      fun _ _ hβ _ ↦ CentredLabels.of_narrow hL hβ
    exact ⟨B, hB, hr, fun _ hG _ ↦ Narrow.largeUniformity hJ hJi hv hG⟩

end TopologyByExample.Forcing.EfimovSpace

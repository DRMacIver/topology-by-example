/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.Limits
public import TopologyByExample.OpenProblems.Resolved.NormalRanks.Bounded
import Mathlib.Tactic

/-!
# Bounded ranks

Every single rank is a countable union of continuous images of Lindelöf spaces.
At a limit of uncountable cofinality, an open cover of the last rank already
covers all sufficiently high ranks below it. This yields the induction step
for a whole initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.NormalRanks

namespace Scale

variable (s : Scale)

theorem rank_lindelof {δ : Ordinal.{0}} (hd : δ < s.lam.ord) :
    IsLindelof {x : s.Pt | x.rank = δ} := by
  have e : {x : s.Pt | x.rank = δ} = ⋃ m, range (fun p ↦ s.join m p δ hd) := by
    ext x
    refine ⟨fun hx ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨m, hm⟩ := eventually_atTop.mp x.agrees
      refine mem_iUnion.mpr ⟨m, s.pre m x, s.inject ?_⟩
      funext n
      by_cases hn : n < m
      · simp [join, hn, pre]
      apply Step.ext
      rw [s.join_tail (not_lt.mp hn), hm n (not_lt.mp hn), show x.rank = δ from hx]
    obtain ⟨m, p, rfl⟩ := mem_iUnion.mp h
    rfl
  rw [e]
  exact isLindelof_iUnion fun m ↦ isLindelof_range (s.continuous_join m hd)

theorem initial_lindelof {δ : Ordinal.{0}} (hd : δ < s.lam.ord) :
    IsLindelof (s.initial δ) := by
  induction δ using WellFoundedLT.induction with
  | ind δ ih =>
    refine isLindelof_iff_countable_subcover.mpr ?_
    intro ι U ho hc
    obtain ⟨D, hd', ht⟩ := (s.rank_lindelof hd).elim_countable_subcover U ho
      (fun x hx ↦ hc (show x.rank ≤ δ from le_of_eq hx))
    let V := ⋃ i ∈ D, U i
    have below : ∀ x ∈ s.initial δ, x ∉ V → x.rank < δ :=
      fun x hx h ↦ lt_of_le_of_ne hx fun he ↦ h (ht he)
    suffices ∃ S : Set s.Pt, IsLindelof S ∧ S ⊆ s.initial δ ∧
        ∀ x ∈ s.initial δ, x ∉ V → x ∈ S by
      obtain ⟨S, hs, he, hv⟩ := this
      obtain ⟨E, he', hk⟩ := hs.elim_countable_subcover U ho (he.trans hc)
      refine ⟨D ∪ E, hd'.union he', fun y hy ↦ ?_⟩
      by_cases h : y ∈ V
      · obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp h
        exact mem_iUnion₂.mpr ⟨i, Or.inl hi, hi'⟩
      obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (hk (hv y hy h))
      exact mem_iUnion₂.mpr ⟨i, Or.inr hi, hi'⟩
    by_cases h : High δ
    · have hv : IsOpen V := isOpen_biUnion fun i _ ↦ ho i
      have bound : ∃ β < δ, ∀ x ∈ s.initial δ, x ∉ V → x.rank ≤ β := by
        by_contra! h'
        obtain ⟨x, hx, hδ⟩ := s.adherent hd h (A := Vᶜ) (by
          intro β hb
          obtain ⟨y, hy, hn, hβ⟩ := h' β hb
          exact ⟨y, hn, hβ, below y hy hn⟩)
        rw [hv.isClosed_compl.closure_eq] at hx
        exact hx (ht hδ)
      obtain ⟨β, hb, hk⟩ := bound
      exact ⟨_, ih _ hb (hb.trans hd), fun _ hy ↦ le_trans hy hb.le, hk⟩
    by_cases h₀ : 0 < δ
    · have h' := mt (And.intro h₀) h
      push Not at h'
      obtain ⟨f, hf, hg⟩ := h'
      refine ⟨_, isLindelof_iUnion fun i ↦ ih _ (hf i) ((hf i).trans hd),
        iUnion_subset fun i _ hy ↦ le_trans hy (hf i).le, ?_⟩
      intro y hy ht'
      obtain ⟨n, hn⟩ := hg _ (below y hy ht')
      exact mem_iUnion.mpr ⟨n, hn⟩
    exact ⟨∅, isLindelof_empty, empty_subset _, fun y hy ht' ↦
      (h₀ (bot_le.trans_lt (below y hy ht'))).elim⟩

theorem discrete_lindelof {D : Set s.Pt} (hd : IsDiscrete D) : IsLindelof (closure D) := by
  obtain ⟨β, hb, h⟩ := s.discrete_bound hd
  exact (s.initial_lindelof hb).of_isClosed_subset isClosed_closure
    (closure_minimal h (s.closed_initial hb))

end Scale

end TopologyByExample.OpenProblems.Resolved.NormalRanks

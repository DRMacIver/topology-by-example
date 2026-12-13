/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWu

/-!
# Walks with singleton successor ladders

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

theorem ladder_subset {β : Ω} (hp : ⊥ < β) : ladder β ⊆ Iio β := by
  unfold ladder
  split
  · rename_i h
    rintro _ rfl
    exact (lt_succ _).trans_eq h.choose_spec.symm
  exact cSeq_subset hp

theorem exists_ladder_ge {α β : Ω} (h : α < β) : ∃ c ∈ ladder β, α ≤ c := by
  unfold ladder
  split
  · rename_i he
    exact ⟨he.choose, rfl, lt_succ_iff.mp (he.choose_spec ▸ h)⟩
  exact exists_cSeq_ge h

theorem finite_ladder_inter {α γ : Ω} (h : γ < α) : (ladder α ∩ Iio γ).Finite := by
  unfold ladder
  split
  · exact (finite_singleton _).inter_of_left _
  exact finite_cSeq_inter h

/-- The first step from β towards α. -/
def walk (α β : Ω) := sInf {c ∈ ladder β | α ≤ c}

theorem walk_mem {α β : Ω} (h : α < β) : walk α β ∈ {c ∈ ladder β | α ≤ c} :=
  csInf_mem (exists_ladder_ge h)

theorem walk_le {α β c : Ω} (hc : c ∈ ladder β) (hac : α ≤ c) : walk α β ≤ c :=
  csInf_le (OrderBot.bddBelow _) ⟨hc, hac⟩

theorem walk_lt {α β : Ω} (h : α < β) : walk α β < β := ladder_step h

theorem le_walk {α β : Ω} (h : α < β) : α ≤ walk α β := (walk_mem h).2

/-- Greatest ladder point below α, defaulting to zero at an empty segment. -/
def foot (α β : Ω) := sSup (ladder β ∩ Iio α)

theorem foot_lt {α β : Ω} (hp : ⊥ < α) (h : α < β) : foot α β < α := by
  rcases (ladder β ∩ Iio α).eq_empty_or_nonempty with he | hn
  · simpa only [foot, he, csSup_empty] using hp
  exact (hn.csSup_mem (finite_ladder_inter h)).2

theorem le_foot {α β c : Ω} (h : α < β) (hc : c ∈ ladder β) (hca : c < α) :
    c ≤ foot α β :=
  le_csSup (finite_ladder_inter h).bddAbove ⟨hc, hca⟩

theorem trace_lt_eq {α β : Ω} (h : α < β) :
    traceBelow α β =
      insert (foot α β) ((traceBelow α (walk α β)).filter (foot α β ≤ ·)) := by
  rw [traceBelow, WellFounded.fix_eq, dite_eq_left_iff.mpr fun h' ↦ (h' h).elim]
  rfl

theorem trace_of_ge {α β : Ω} (h : ¬α < β) : traceBelow α β = ∅ := by
  rw [traceBelow, WellFounded.fix_eq, dite_eq_right_iff.mpr fun h' ↦ (h h').elim]

end TopologyByExample.PengWu

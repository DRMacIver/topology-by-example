/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.RequirementStep

/-!
# The filters and rows available before a stage

Retire finitely many rows per step. At an initial segment shorter than
the length of the programme some row remains, with no restriction on the
cofinality of the number of rows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

open Filter

namespace Construction

/-- A filter and the rows used to obtain it at one stage. -/
structure Result (I X : Type) where
  /-- The filter after this step. -/
  filter : Filter X
  /-- The finite set of rows retired in this step. -/
  spent : Finset I

variable {κ : Cardinal.{0}} {I X L C : Type}

/-- Stages indexed by the initial ordinal equinumerous with the rows. -/
abbrev Stage (I : Type) := Index #I

/-- Rows unused at all strictly earlier stages. -/
def available (f : Stage I → Result I X) (a : Stage I) :=
  {i | ∀ b < a, i ∉ (f b).spent}

theorem fresh (hi : ℵ₀ < #I) (f : Stage I → Result I X) (a : Stage I) :
    (available f a).Nonempty := by
  let D (b : Iio a) := ((f b).spent : Set I)
  have hd : #(⋃ b, D b) < #I := by
    apply (mk_iUnion_le D).trans_lt
    apply mul_lt_of_lt hi.le (mk_initial a)
    exact (ciSup_le' (fun b ↦ show #(D b) ≤ ℵ₀ from mk_le_aleph0)).trans_lt hi
  by_contra h
  apply hd.not_ge
  apply (mk_univ (α := I)).ge.trans
  apply mk_le_mk_of_subset
  intro i _
  by_contra hn
  exact h ⟨i, fun b hb h ↦ hn (mem_iUnion.mpr ⟨⟨b, hb⟩, h⟩)⟩

/-- The invariant for one successful stage. -/
structure Success (κ : Cardinal.{0}) (A : Matrix I X L C) (H : Hat L C)
    (F : Filter X) (B : Stage I → Finset C → Set X) (f : Stage I → Result I X)
    (a : Stage I) (r : Result I X) : Prop where
  /-- The filter extends the initial filter. -/
  base : r.filter ≤ F
  /-- The filter extends all preceding filters. -/
  prev : ∀ b < a, r.filter ≤ (f b).filter
  /-- Independence holds on the remaining rows. -/
  active : A.Active H r.filter (available f a \ r.spent)
  /-- This stage's requirement is permanently resolved. -/
  done : Resolved κ H r.filter (B a)

variable {A : Matrix I X L C} {H : Hat L C} {F : Filter X}
  {B : Stage I → Finset C → Set X} {f : Stage I → Result I X} {a : Stage I}

theorem past (h : A.Active H F univ)
    (hf : ∀ b < a, Success κ A H F B f b (f b)) :
    ∃ G : Filter X, G ≤ F ∧ (∀ b < a, G ≤ (f b).filter) ∧ A.Active H G (available f a) := by
  by_cases he : (Iio a).Nonempty
  · have : Nonempty (Iio a) := he.to_subtype
    let u (b : Iio a) := (f b).filter
    have hu : Antitone u := by
      intro b c hbc
      rcases hbc.lt_or_eq with hbc | rfl
      · exact (hf c c.property).prev b hbc
      · exact le_rfl
    obtain ⟨c, hc⟩ := he
    refine ⟨⨅ b, u b, (iInf_le u ⟨c, hc⟩).trans (hf c hc).base,
      fun b hb ↦ iInf_le u ⟨b, hb⟩, Matrix.Active.directed ?_ hu.directed_ge⟩
    intro b
    apply (hf b b.property).active.restrict
    exact fun i hi ↦ ⟨fun d hd ↦ hi d (lt_trans hd b.property), hi b b.property⟩
  · exact ⟨F, le_rfl, fun b hb ↦ (he ⟨b, hb⟩).elim, h.restrict (subset_univ _)⟩

theorem next_result (h : A.Active H F univ) (ha : A.Independent κ H) (hi : ℵ₀ < #I)
    (hf : ∀ b < a, Success κ A H F B f b (f b)) :
    ∃ r, Success κ A H F B f a r := by
  obtain ⟨G, hg, hp, hc⟩ := past h hf
  obtain ⟨U, D, hu, ht, hd⟩ := hc.resolve ha (fresh hi f a) (B a)
  exact ⟨⟨U, D⟩, hu.trans hg, fun b hb ↦ hu.trans (hp b hb), ht, hd⟩

end Construction

end TopologyByExample.WeakPPoints

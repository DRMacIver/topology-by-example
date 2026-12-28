/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Extension
public import Mathlib.Order.Filter.CountableInter
public import Mathlib.Data.Set.Countable

/-!
# Evaluating countably many Boolean tests at once

A point is a two-valued Boolean homomorphism. It need not preserve all joins.
We give the points a filter in which one can require any countable list of
specified joins to be preserved. The Rasiowa–Sikorski argument shows that
every nonzero value still has a point, so implications valid on a filter set
give genuine Boolean inequalities.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

open Set
open Filter hiding map_inf map_bot map_top

namespace TopologyByExample.Forcing

/-- A Boolean evaluation, preserving finite operations. -/
abbrev Point (B : Type u) [CompleteBooleanAlgebra B] := BoundedLatticeHom B Prop

namespace Point

variable {B : Type u} [CompleteBooleanAlgebra B]

/-- The point detects a member below a join whenever it detects the join. -/
def Takes (w : Point B) (s : Set B) : Prop := w (sSup s) → ∃ b ∈ s, w b

/-- Require the point to detect members below countably many specified joins. -/
def evaluations (B : Type u) [CompleteBooleanAlgebra B] : Filter (Point B) where
  sets := {U | ∃ t : Set (Set B), t.Countable ∧ ∀ w, (∀ s ∈ t, Takes w s) → w ∈ U}
  univ_sets := ⟨∅, countable_empty, fun _ _ ↦ trivial⟩
  sets_of_superset := by
    rintro U V ⟨t, ht, h⟩ hUV
    exact ⟨t, ht, fun w hw ↦ hUV (h w hw)⟩
  inter_sets := by
    rintro U V ⟨t, ht, h⟩ ⟨r, hr, h'⟩
    exact ⟨t ∪ r, ht.union hr, fun w hw ↦
      ⟨h w fun _ hs ↦ hw _ (Or.inl hs), h' w fun _ hs ↦ hw _ (Or.inr hs)⟩⟩

instance : CountableInterFilter (evaluations B) where
  countable_sInter_mem S hS h := by
    have hex (U : S) : ∃ t : Set (Set B), t.Countable ∧
        ∀ w, (∀ s ∈ t, Takes w s) → w ∈ U.val := h _ U.property
    choose t ht hmeet using hex
    let _ := hS.to_subtype
    refine ⟨⋃ i, t i, countable_iUnion ht, fun w hw ↦ mem_sInter.mpr fun U hU ↦ ?_⟩
    exact hmeet ⟨U, hU⟩ w fun s hs ↦ hw s (mem_iUnion.mpr ⟨⟨U, hU⟩, hs⟩)

theorem eventually_iSup {ι : Sort v} (f : ι → B) :
    ∀ᶠ w in evaluations B, w (⨆ i, f i) ↔ ∃ i, w (f i) := by
  refine ⟨{range f}, countable_singleton _, fun w hw ↦ ?_⟩
  refine ⟨fun h ↦ ?_, ?_⟩
  · obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hw _ (mem_singleton _) h
    exact ⟨i, hi⟩
  · rintro ⟨i, hi⟩
    exact OrderHomClass.mono w (le_iSup f i) hi

theorem eventually_iInf {ι : Sort v} (f : ι → B) :
    ∀ᶠ w in evaluations B, w (⨅ i, f i) ↔ ∀ i, w (f i) := by
  filter_upwards [eventually_iSup (fun i ↦ (f i)ᶜ)] with w hw
  rw [← compl_iInf, map_compl'] at hw
  simp only [map_compl'] at hw
  change (¬ w (⨅ i, f i)) ↔ ∃ i, ¬ w (f i) at hw
  exact not_iff_not.mp (hw.trans not_forall.symm)

private theorem refine_positive (p : {b : B // b ≠ ⊥}) (s : Set B) :
    ∃ q : {b : B // b ≠ ⊥}, q.val ≤ p.val ∧
      (Disjoint q.val (sSup s) ∨ ∃ b ∈ s, q.val ≤ b) := by
  by_cases hd : Disjoint p.val (sSup s)
  · exact ⟨p, le_rfl, Or.inl hd⟩
  obtain ⟨b, hb, hne⟩ : ∃ b ∈ s, p.val ⊓ b ≠ ⊥ := by
    by_contra! h
    exact hd (disjoint_iff.mpr (by rw [inf_sSup_eq, iSup₂_eq_bot]; exact h))
  exact ⟨⟨_, hne⟩, inf_le_left, Or.inr ⟨b, hb, inf_le_right⟩⟩

private theorem exists_point {b : B} (hb : b ≠ ⊥) {t : Set (Set B)} (ht : t.Countable) :
    ∃ w : Point B, w b ∧ ∀ s ∈ t, Takes w s := by
  obtain ⟨g, hg⟩ := (ht.insert ∅).exists_eq_range (insert_nonempty ∅ t)
  choose next hnext hmeet using (@refine_positive B _)
  let f : ℕ → {b : B // b ≠ ⊥} := Nat.rec ⟨b, hb⟩ fun n p ↦ next p (g n)
  let a (n : ℕ) : B := (f n).val
  have ha : Antitone a := antitone_nat_of_succ_le fun n ↦ hnext _ _
  obtain ⟨w, hw⟩ := Preparation.extend_directed a (fun _ ↦ (⊤ : Prop)) ⟨0, rfl⟩
    (fun n hn ↦ ((f n).property hn).elim)
    (fun m n ↦ ⟨max m n, le_inf (ha (le_max_left _ _)) (ha (le_max_right _ _)), le_top⟩)
  have htrue (n : ℕ) : w (a n) := hw n trivial
  refine ⟨w, htrue 0, fun s hs h ↦ ?_⟩
  obtain ⟨n, he⟩ := show s ∈ range g from hg ▸ mem_insert_of_mem ∅ hs
  rcases hmeet (f n) (g n) with hd | ⟨x, hx, hle⟩
  · have hm : w (a (n + 1) ⊓ sSup s) := by
      rw [map_inf]
      exact ⟨htrue (n + 1), h⟩
    rw [← he, show a (n + 1) ⊓ sSup (g n) = ⊥ from disjoint_iff.mp hd, map_bot] at hm
    exact False.elim hm
  · exact ⟨x, he ▸ hx, OrderHomClass.mono w hle (htrue (n + 1))⟩

/-- Boolean inequalities can be proved at points satisfying countably many
designated preservation requirements. -/
theorem le_of_eventually {a b : B} (h : ∀ᶠ w in evaluations B, w a → w b) : a ≤ b := by
  obtain ⟨t, ht, he⟩ := h
  by_contra hn
  have hne : a ⊓ bᶜ ≠ ⊥ := fun h ↦ hn (disjoint_compl_right_iff.mp (disjoint_iff.mpr h))
  obtain ⟨w, hw, hw'⟩ := exists_point hne ht
  rw [map_inf, map_compl'] at hw
  exact hw.2 (he w hw' hw.1)

end Point

end TopologyByExample.Forcing

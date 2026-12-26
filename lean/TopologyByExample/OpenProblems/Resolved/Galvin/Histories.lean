/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import Mathlib.Data.List.OfFn

/-!
# Two conventions for Banach–Mazur histories

A finite history in chronological order is equivalent to a list in reverse
order. On lists containing an earlier illegal move one may always answer with
the current move itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.Galvin

open Opit2Ch01To17 EncyclopediaAndHandbook

variable {X : Type}

private def history {n : ℕ} (h : Fin n → Set X) := (List.ofFn h).reverse

private theorem history_cons {n : ℕ} (h : Fin (n + 1) → Set X) :
    history h = h (Fin.last n) :: history (fun i : Fin n ↦ h i.castSucc) := by
  unfold history
  rw [List.ofFn_succ', List.concat_eq_append, List.reverse_append]
  rfl

private theorem history_play (p : ℕ → Set X) (n : ℕ) :
    history (fun i : Fin n ↦ p i.val) = (List.range n).reverse.map p := by
  induction n with
  | zero => simp [history]
  | succ n ih =>
    rw [history_cons, List.range_succ, List.reverse_append]
    exact congrArg (List.cons (p n)) ih

private abbrev Strategy (X : Type) := ∀ n : ℕ, (Fin (n + 1) → Set X) → Set X

variable [TopologicalSpace X]

private def Represents (τ : Strategy X) (l : List (Set X)) (V : Set X) : Prop :=
  ∃ n, ∃ h : Fin (n + 1) → Set X, history h = l ∧
    (∀ i, IsOpen (h i) ∧ (h i).Nonempty) ∧ τ n h = V

private theorem to_lists (h : TwoWinsBM X) : TwoWinsBanachMazur X := by
  classical
  obtain ⟨τ, hτ, hw⟩ := h
  let σ (l : List (Set X)) :=
    if p : ∃ V, Represents τ l V then p.choose else l.headD ∅
  have he (n : ℕ) (s : Fin (n + 1) → Set X) (hs : ∀ i, IsOpen (s i) ∧ (s i).Nonempty) :
      σ (history s) = τ n s := by
    have hp : ∃ V, Represents τ (history s) V := ⟨τ n s, n, s, rfl, hs, rfl⟩
    unfold σ
    rw [dite_eq_left hp]
    obtain ⟨m, t, ht, -, hv⟩ := hp.choose_spec
    have hmn : m = n := by simpa [history] using congrArg List.length ht
    subst m
    have heq : t = s := List.ofFn_injective (List.reverse_injective ht)
    subst t
    exact hv.symm
  refine ⟨σ, ?_, ?_⟩
  · intro l U ho hn
    unfold σ
    split
    next hp =>
      obtain ⟨n, s, hs, hv, he⟩ := hp.choose_spec
      rw [history_cons] at hs
      rw [← he, ← (List.cons.inj hs).1]
      exact hτ n s hv
    exact ⟨ho, hn, Subset.rfl⟩
  intro p hp hnext
  have hplay (n) : σ ((List.range (n + 1)).reverse.map p) = τ n (fun i ↦ p i.val) := by
    rw [← history_play]
    exact he n _ fun i ↦ hp i.val
  simp only [hplay] at hnext ⊢
  exact hw p hp hnext

/-- The two catalogue definitions of winning the Banach–Mazur game agree. -/
public theorem winning_iff : TwoWinsBM X ↔ TwoWinsBanachMazur X := by
  refine ⟨to_lists, ?_⟩
  rintro ⟨σ, hσ, hw⟩
  refine ⟨fun _ h ↦ σ (history h), ?_, ?_⟩
  · intro n h hh
    simp only [history_cons]
    exact hσ _ _ (hh _).1 (hh _).2
  intro p hp hnext
  simp only [history_play] at hnext ⊢
  exact hw p hp hnext

end TopologyByExample.OpenProblems.Resolved.Galvin

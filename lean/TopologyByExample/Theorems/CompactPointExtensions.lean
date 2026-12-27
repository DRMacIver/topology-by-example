/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointEscape
public import TopologyByExample.Theorems.CompactPointSequences

/-!
# Infinite plays with prescribed visits

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

namespace Strategy

variable {X A : Type} [TopologicalSpace X] {s : Strategy X} {K : Set X}

/-- Iterate a block extension rule from any initial state. -/
theorem visits (a : A) (H : A → List X) (hl : ∀ b, s.Legal (H b))
    (step : ∀ b, ∃ y ∈ K, ∃ c, H b ++ [y] <+: H c) :
    ∃ p : ℕ → X, s.Plays p ∧ ∀ n, ∃ i ≥ n, p i ∈ K := by
  choose y hy f hf using step
  let u : ℕ → A := Nat.rec a (fun _ b ↦ f b)
  have hs (n : ℕ) : H (u n) ++ [y (u n)] <+: H (u (n + 1)) := hf _
  have hm (n : ℕ) : H (u n) <+: H (u (n + 1)) :=
    (List.prefix_append _ _).trans (hs n)
  have hw (n : ℕ) : (H (u n)).length + 1 ≤ (H (u (n + 1))).length := by
    simpa using (hs n).length_le
  have hn (n) : n ≤ (H (u n)).length := by
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih => exact (Nat.succ_le_succ ih).trans (hw n)
  obtain ⟨p, hp, he⟩ := union_play (fun n ↦ H (u n)) hm hn (fun _ ↦ hl _)
  refine ⟨p, hp, fun n ↦ ⟨_, hn n, ?_⟩⟩
  have hi : (H (u n)).length < (H (u n) ++ [y (u n)]).length := by simp
  have h := ((hs n).getElem hi).trans (he (n + 1) _ _)
  rw [← h, List.getElem_append_right le_rfl]
  simpa using hy (u n)

/-- A winning strategy cannot admit endlessly repeated visits to a compact set. -/
theorem Wins.no_visits (hw : s.Wins) (hk : IsCompact K) (a : A) (H : A → List X)
    (hl : ∀ b, s.Legal (H b)) (step : ∀ b, ∃ y ∈ K, ∃ c, H b ++ [y] <+: H c) : False := by
  obtain ⟨p, hp, hv⟩ := visits a H hl step
  exact (hw p hp).blocked hk hv

/-- In a noncompact space K cannot finish a play in finitely many rounds. -/
theorem Wins.fillers (hw : s.Wins) (hn : ¬ IsCompact (univ : Set X)) :
    ∃ f : ℕ → X, Escapes f := by
  let A := {h : List X // s.Legal h}
  let a : A := ⟨[], s.legal_nil⟩
  have step (b : A) : ∃ y ∈ univ, ∃ c : A, b.val ++ [y] <+: c.val := by
    have hs : s.spent b.val ≠ univ := fun he ↦ hn (he ▸ s.spent_compact b.val)
    obtain ⟨y, hy⟩ := Set.nonempty_compl.mpr hs
    exact ⟨y, mem_univ _, ⟨_, s.legal_append b.property hy⟩, List.prefix_refl _⟩
  obtain ⟨p, hp, -⟩ := visits a Subtype.val (fun b ↦ b.property) step
  exact ⟨p, hw p hp⟩

end Strategy

end TopologyByExample.CompactPoint

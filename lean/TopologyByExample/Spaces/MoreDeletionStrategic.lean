/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MoreDeletionPowers
public import TopologyByExample.Spaces.MoreDeletionSchedule
import all TopologyByExample.Theorems.CoverGames

/-!
# A winning k-Menger strategy for countable deletions

On the refinement of a σ-compact space, protect the finite set
scheduled for the current round and remember all exceptions.
The strategy uses only the history of covers seen so far.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

open CoverGames

variable {X : Type} [TopologicalSpace X] [SigmaCompactSpace X]

/-- List a fixed finite subset by a tuple at a sufficiently late
round of the game. This includes the empty tuple. -/
private theorem tuple {B : Set (CountableDeletion X)} (hb : B.Finite)
    {P : ℕ → Prop} (hp : ∀ᶠ n in atTop, P n) :
    ∃ n, P n ∧ ∃ x : Fin n.unpair.2 → X, (∀ i, x i ∈ compactCovering X n) ∧
      ∀ y ∈ B, ∃ i, mk (x i) = y := by
  have h : ∀ᶠ n in atTop, ∀ y ∈ B, out y ∈ compactCovering X n := by
    refine (eventually_all_finite hb).mpr fun y _ ↦ ?_
    obtain ⟨k, hk⟩ := exists_mem_compactCovering (out y)
    exact (eventually_ge_atTop k).mono fun n hn ↦ compactCovering_subset X hn hk
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hp.and h)
  have : Finite B := hb.to_subtype
  obtain ⟨m, ⟨e⟩⟩ := Finite.exists_equiv_fin B
  obtain ⟨hP, hK⟩ := hk _ (Nat.left_le_pair k m)
  refine ⟨Nat.pair k m, hP, ?_⟩
  rw [Nat.unpair_pair]
  refine ⟨fun i ↦ out (e.symm i).val, fun i ↦ hK _ (e.symm i).property, fun y hy ↦ ?_⟩
  exact ⟨e ⟨y, hy⟩, congrArg (fun b : B ↦ b.val) (e.symm_apply_apply ⟨y, hy⟩)⟩

/-- The refined space is strategically k-Menger. -/
theorem strategic_k_menger : Wins .compact .fin .history (CountableDeletion X) := by
  classical
  choose! W L hw hf hl hm using
    fun n U hu A ha ↦ protect_stage (X := X) n (U := U) hu (A := A) ha
  let S := Strategy.schedule L
  refine ⟨fun U n ↦ W n (U n) (S U n n), ?_, ?_⟩
  · intro U V n he
    have hs : S U n = S V n :=
      Strategy.congr_schedule L U n (fun i hi ↦ he i hi.le)
    dsimp only
    rw [hs, he n (le_refl n)]
  intro U hu
  have hs (n) : (S U n n).Finite :=
    Strategy.finite_schedule L U (fun i A ha ↦ hl i _ (hu i) A ha) n n
  refine ⟨fun n ↦ ⟨hw n _ (hu n) _ (hs n), hf n _ (hu n) _ (hs n)⟩, ?_⟩
  intro B hb
  have h := anticompactSpace.finite_of_isCompact B hb
  obtain ⟨n, hp, x, hx, he⟩ := tuple h (Strategy.protected_eventually L U h)
  obtain ⟨u, hmem, hsub, hmiss⟩ := hm n _ (hu n) _ (hs n) x hx
  refine ⟨u, mem_iUnion.mpr ⟨n, hmem⟩, fun y hy ↦ ?_⟩
  obtain ⟨i, rfl⟩ := he y hy
  by_contra hn
  exact hn (hsub (hp _ hy n (hmiss i hn)))

end TopologyByExample.CountableDeletion

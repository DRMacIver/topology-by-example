/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolarizedBasic
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Splitting blocks by eventual finite selections

A sequence of finite selections from tails of a cover gives two disjoint
sets of indices, each still catching every finite set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PolarizedCovers

open CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- A sequence of ω-covers admits finite selections catching each finite set
in every sufficiently late inning. -/
def EventuallyCatches (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Set (Set X), (∀ n, Legal .omega (U n)) →
    ∃ V : ℕ → Set (Set X), (∀ n, V n ⊆ U n ∧ (V n).Finite) ∧
      ∀ F : Set X, F.Finite → ∀ᶠ n in atTop, ∃ u ∈ V n, F ⊆ u

private theorem tails (M : ℕ → Set (Set X)) (hf : ∀ n, (M n).Finite)
    (hl : Legal .omega (⋃ n, M n)) (n : ℕ) : Legal .omega (⋃ i ∈ Ici n, M i) := by
  refine legal_sub hl (iUnion₂_subset fun i _ ↦ subset_iUnion M i) ?_
  intro F hF
  obtain ⟨u, ⟨hu, hx⟩, hs⟩ := avoid hl hF ((finite_Iio n).biUnion fun i _ ↦ hf i)
  obtain ⟨i, hi⟩ := mem_iUnion.mp hu
  have hn : n ≤ i := le_of_not_gt fun he ↦ hx (mem_iUnion₂.mpr ⟨i, he, hi⟩)
  exact ⟨u, mem_iUnion₂.mpr ⟨i, hn, hi⟩, hs⟩

private theorem supports (T : ℕ → Set ℕ) (hf : ∀ n, (T n).Finite)
    (hl : ∀ n, ∀ i ∈ T n, n ≤ i) :
    ∃ m : ℕ → ℕ, StrictMono m ∧ Pairwise (fun i j ↦ Disjoint (T (m i)) (T (m j))) := by
  choose b hb using fun n ↦ (hf n).bddAbove
  let m : ℕ → ℕ := Nat.rec 0 fun _ t ↦ max t (b t) + 1
  have hm : StrictMono m := strictMono_nat_of_lt_succ fun i ↦
    Nat.lt_succ_of_le (le_max_left ..)
  have hd {i j : ℕ} (h : i < j) : Disjoint (T (m i)) (T (m j)) := by
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    have hx' : x < m (i + 1) := Nat.lt_succ_of_le ((hb _ hx).trans (le_max_right ..))
    exact hx'.not_ge ((hm.monotone h).trans (hl _ _ hy))
  exact ⟨m, hm, fun _ _ h ↦ (lt_or_gt_of_ne h).elim hd fun e ↦ (hd e).symm⟩

/-- Eventual finite selections suffice to split even when the blocks of
the ω-cover overlap. -/
theorem EventuallyCatches.splits (h : EventuallyCatches X) : Splits X := by
  intro M hf hl
  obtain ⟨V, hv, hc⟩ := h _ (tails M hf hl)
  choose! l hl' hm using fun n u (hu : u ∈ V n) ↦ mem_iUnion₂.mp ((hv n).1 hu)
  let T (n) := l n '' V n
  obtain ⟨m, hm', hd⟩ := supports T (fun n ↦ (hv n).2.image _) (by
    rintro n _ ⟨u, hu, rfl⟩
    exact hl' n u hu)
  let I := ⋃ n, T (m (n + n))
  refine ⟨I, ?_, ?_⟩
  · intro F hF
    obtain ⟨n, hn⟩ := eventually_atTop.mp (hc F hF)
    obtain ⟨u, hu, hs⟩ := hn (m (n + n)) ((Nat.le_add_right n n).trans (hm'.id_le _))
    exact ⟨u, mem_iUnion₂.mpr ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hu⟩, hm _ _ hu⟩, hs⟩
  · intro F hF
    obtain ⟨n, hn⟩ := eventually_atTop.mp (hc F hF)
    obtain ⟨u, hu, hs⟩ := hn (m (n + n + 1)) (le_trans (show n ≤ n + n + 1 by omega) (hm'.id_le _))
    refine ⟨u, mem_iUnion₂.mpr ⟨_, ?_, hm _ _ hu⟩, hs⟩
    intro he
    obtain ⟨j, hj⟩ := mem_iUnion.mp he
    exact disjoint_left.mp (hd (show j + j ≠ n + n + 1 by omega)) hj (mem_image_of_mem _ hu)

end TopologyByExample.PolarizedCovers

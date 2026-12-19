/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NetworkHemicompact
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.WCompactCovers
import all TopologyByExample.Theorems.PointGames

/-!
# Detecting compact members of filters by a game

A player names filter members and receives one point from each. In a k-Menger
space, forcing the replies to meet every neighbourhood of a fixed compact set
is possible exactly for filters with a compact member. The reduction to a
countable set retains unbounded traces of all finite intersections of moves.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- Given a filter, one player chooses a member after each finite history.
The replies must meet every open neighbourhood of one fixed compact set. -/
@[expose] def CanHitCompact (F : Filter X) : Prop :=
  ∃ K : Set X, IsCompact K ∧ ∃ U : (n : ℕ) → (Fin n → X) → Set X,
    (∀ n t, U n t ∈ F) ∧ ∀ s : ℕ → X, (∀ n, s n ∈ U n (past s n)) →
      ∀ V : Set X, IsOpen V → K ⊆ V → ∃ n, s n ∈ V

private abbrev Hist (D : Set X) := Σ n : ℕ, Fin n → D

private def move (U : (n : ℕ) → (Fin n → X) → Set X) {D : Set X} (a : Hist D) : Set X :=
  U a.1 (Subtype.val ∘ a.2)

private theorem trace_intersections (h : CountableSubcover .compact X) {F : Filter X}
    (hun : ∀ A ∈ F, Escapes A) (U : (n : ℕ) → (Fin n → X) → Set X)
    (hu : ∀ n t, U n t ∈ F) :
    ∃ D : Set X, D.Countable ∧ ∀ k (a : Fin k → Hist D), Escapes (D ∩ ⋂ i, move U (a i)) := by
  classical
  choose! E he hc hb using fun A (ha : A ∈ F) ↦ countable_escapes h (hun A ha)
  have hm {D : Set X} (k : ℕ) (a : Fin k → Hist D) : (⋂ i, move U (a i)) ∈ F :=
    iInter_mem.mpr fun _ ↦ hu _ _
  let step (A : Set X) := A ∪ ⋃ k, ⋃ a : Fin k → Hist A, E (⋂ i, move U (a i))
  let L : ℕ → Set X := Nat.rec ∅ fun _ ↦ step
  have hL (m : ℕ) : (L m).Countable := by
    induction m with
    | zero => exact countable_empty
    | succ m ih =>
      have := ih.to_subtype
      exact ih.union (countable_iUnion fun k ↦ countable_iUnion fun a ↦ hc _ (hm k a))
  have hmono : Monotone L := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  let D := ⋃ m, L m
  refine ⟨D, countable_iUnion hL, fun k a ↦ ?_⟩
  have bounded (i : Fin k) : ∃ m, ∀ j, ((a i).2 j).val ∈ L m := by
    choose n hn using fun j ↦ mem_iUnion.mp ((a i).2 j).property
    obtain ⟨m, hle⟩ := (finite_range n).bddAbove
    exact ⟨m, fun j ↦ hmono (hle (mem_range_self j)) (hn j)⟩
  choose n hn using bounded
  obtain ⟨m, hle⟩ := (finite_range n).bddAbove
  let b (i : Fin k) : Hist (L m) :=
    ⟨(a i).1, fun j ↦ ⟨_, hmono (hle (mem_range_self i)) (hn i j)⟩⟩
  intro K hK hs
  apply hb _ (hm k b) K hK
  intro x hx
  have hnext : x ∈ L (m + 1) := Or.inr (mem_iUnion₂.mpr ⟨k, b, hx⟩)
  exact hs ⟨mem_iUnion.mpr ⟨m + 1, hnext⟩, he _ (hm k b) hx⟩

/-- On a k-Menger space, a filter has a compact member exactly when the player
choosing filter members can force a hit in each neighbourhood of a compact set. -/
theorem canHitCompact_iff (h : Wins .compact .fin .sequence X) (F : Filter X) :
    CanHitCompact F ↔ ∃ C ∈ F, IsCompact C := by
  constructor
  · rintro ⟨K, hk, U, hu, hw⟩
    by_contra! hn
    have hun (A) (ha : A ∈ F) : Escapes A :=
      fun C hc hs ↦ hn C (mem_of_superset ha hs) hc
    obtain ⟨D, hd, ht⟩ := trace_intersections h.countable hun U hu
    have := hd.to_subtype
    have : Nonempty (Hist D) := ⟨⟨0, Fin.elim0⟩⟩
    obtain ⟨a, ha⟩ := exists_surjective_nat (Hist D)
    let A (n : ℕ) := D ∩ ⋂ i : Fin n, move U (a i.val)
    have he (V : Set X) (ho : IsOpen V) (hs : K ⊆ V) : ∀ᶠ n in atTop, A n ⊆ V := by
      have hit : ∃ i, D ∩ move U (a i) ⊆ V := by
        by_contra! hn'
        have reply (n) (t : Fin n → D) :
            {x : D | x.val ∈ U n (Subtype.val ∘ t) ∧ x.val ∉ V}.Nonempty := by
          obtain ⟨i, hi⟩ := ha ⟨n, t⟩
          obtain ⟨x, ⟨hx, hxu⟩, hxv⟩ := not_subset.mp (hn' i)
          rw [hi] at hxu
          exact ⟨⟨x, hx⟩, hxu, hxv⟩
        obtain ⟨s, hs'⟩ := WSpace.play _ reply
        obtain ⟨n, hn⟩ := hw (Subtype.val ∘ s) (fun i ↦ (hs' i).1) V ho hs
        exact (hs' n).2 hn
      obtain ⟨i, hi⟩ := hit
      filter_upwards [eventually_gt_atTop i] with n hni x hx
      exact hi ⟨hx.1, mem_iInter.mp hx.2 ⟨i, hni⟩⟩
    obtain ⟨n, C, hc, hs⟩ := compact_bound_of_eventually_subset h hk A he
    exact ht n (fun i ↦ a i.val) C hc hs
  · rintro ⟨C, hc, hk⟩
    exact ⟨C, hk, fun _ _ ↦ C, fun _ _ ↦ hc, fun _ hs _ _ hsub ↦ ⟨0, hsub (hs 0)⟩⟩

end TopologyByExample.CoverGames

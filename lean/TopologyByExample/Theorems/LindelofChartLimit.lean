/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofChartStages
import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# The limiting cover on compact tests in a Lindelöf subspace

Each index eventually enters the finite initial segment. Thereafter
its sets decrease, and on each test set they eventually agree. Each
test set is covered by a finite initial segment when its turn comes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.TailDimension

variable {X : Type*} [TopologicalSpace X] {Y : Set X} {K : ℕ → Set X} {W : ℕ → Set X}

private theorem limit_cover (s : ∀ m, ChartStage W Y (K m))
    (hs : ∀ m, (s m).Extends (s (m + 1))) (hk : Monotone K) :
    ∃ (V : ℕ → Set X) (r : ℕ → ℕ), (∀ i, V i ⊆ W (r i)) ∧
      (∀ m, ∀ x ∈ K m, ∃ i, x ∈ V i) ∧
      (∀ x i j l, x ∈ V i → x ∈ V j → x ∈ V l → i = j ∨ i = l ∨ j = l) ∧
      ∀ m i, ∃ O : Set X, IsOpen O ∧ ∀ x ∈ K m, x ∈ V i ↔ x ∈ O := by
  let V (i : ℕ) := {x | ∀ᶠ m in atTop, x ∈ (s m).U i}
  have hn : StrictMono (fun m ↦ (s m).k) :=
    strictMono_nat_of_lt_succ fun m ↦ (hs m).1
  have hsub {m i} (hi : i < (s m).k) : V i ⊆ (s m).U i := by
    intro x hx
    have h {j} (hmj : m ≤ j) : (s j).U i ⊆ (s m).U i := by
      induction j, hmj using Nat.le_induction with
      | base => exact Subset.rfl
      | succ j hmj ih =>
        exact ((hs j).2.2.1 i (hi.trans_le (hn.monotone (Nat.le_succ_of_le hmj)))).trans ih
    obtain ⟨j, hj, hxj⟩ :=
      ((eventually_ge_atTop m).and (show ∀ᶠ n in atTop, x ∈ (s n).U i from hx)).exists
    exact h hj hxj
  have hstay {m i} (hi : i < (s m).k) : K m ∩ (s m).U i ⊆ V i := by
    intro x hx
    refine eventually_atTop.mpr ⟨m, ?_⟩
    intro j hmj
    induction j, hmj using Nat.le_induction with
    | base => exact hx.2
    | succ j hmj ih =>
      exact (hs j).2.2.2 i (hi.trans_le (hn.monotone (Nat.le_succ_of_le hmj)))
        ⟨hk hmj hx.1, ih⟩
  have href (i) : ∃ j, V i ⊆ W j := by
    obtain ⟨j, hj⟩ := (s (i + 1)).refines i
    exact ⟨j, (hsub ((Nat.lt_succ_self i).trans_le (hn.id_le _))).trans hj⟩
  choose r hr using href
  refine ⟨V, r, hr, ?_, ?_, ?_⟩
  · intro m x hx
    obtain ⟨i, hi, hxi⟩ := (hs m).2.1 x hx
    exact ⟨i, hstay hi ⟨hk (Nat.le_succ _) hx, hxi⟩⟩
  · intro x
    apply order_two_of_sorted
    intro a b c ha hb hc hab hbc
    have h : c < (s (c + 1)).k := (Nat.lt_succ_self c).trans_le (hn.id_le _)
    exact (s (c + 1)).front x a b c hab hbc (hbc.trans h)
      (hsub (hab.trans (hbc.trans h)) ha) (hsub (hbc.trans h) hb) (hsub h hc)
  intro m i
  let j := max m (i + 1)
  have hi : i < (s j).k := (Nat.lt_succ_self _).trans_le ((le_max_right ..).trans (hn.id_le _))
  exact ⟨(s j).U i, (s j).opened i, fun x hx ↦
    ⟨fun h ↦ hsub hi h, fun h ↦ hstay hi ⟨hk (le_max_left ..) hx, h⟩⟩⟩

/-- On a closed Lindelöf set with compact ambient point closures a countable
open cover has a refinement of multiplicity at most two over all the test sets
at once. The refining sets are relatively open on each test set. -/
theorem lindelof_refinement [DimAtMostOneSpace X]
    (hp : ∀ x : X, IsCompact (closure ({x} : Set X))) (hY : IsClosed Y) (hy : IsLindelof Y)
    (ho : ∀ i, IsOpen (W i)) (hc : ∀ x ∈ Y, ∃ i, x ∈ W i)
    (h0 : K 0 = ∅) (hk : Monotone K) (hsub : ∀ m, K m ⊆ Y)
    (hcomp : ∀ m, IsCompact (K m)) (hb : ∀ m, BoundedCore (K m)) :
    ∃ (V : ℕ → Set X) (r : ℕ → ℕ), (∀ i, V i ⊆ W (r i)) ∧
      (∀ m, ∀ x ∈ K m, ∃ i, x ∈ V i) ∧
      (∀ x i j l, x ∈ V i → x ∈ V j → x ∈ V l → i = j ∨ i = l ∨ j = l) ∧
      ∀ m i, ∃ O : Set X, IsOpen O ∧ ∀ x ∈ K m, x ∈ V i ↔ x ∈ O := by
  have hsep : SeparatedTail (K 0) W 0 := by
    rw [h0]
    exact fun _ _ ↦ ⟨∅, isOpen_empty, Subset.rfl, fun _ h ↦ h.elim⟩
  let s₀ : ChartStage W Y (K 0) :=
    ⟨0, W, fun i ↦ ⟨i, Subset.rfl⟩, ho, hc, fun _ _ _ _ _ _ h ↦ (Nat.not_lt_zero _ h).elim, hsep⟩
  choose step hstep using fun m (s : ChartStage W Y (K m)) ↦
    s.advance hp hY hy (hcomp m) (hsub m) (hcomp (m + 1)) (hb (m + 1))
  let s : ∀ m, ChartStage W Y (K m) := Nat.rec s₀ step
  exact limit_cover s (fun m ↦ hstep m (s m)) hk

end TopologyByExample.TailDimension

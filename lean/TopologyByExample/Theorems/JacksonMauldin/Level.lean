/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JacksonMauldin.Carrier
public import TopologyByExample.Theorems.JacksonMauldin.Diagonal

/-!
# Countable closed level cuts from an infinite branch

The successive closed gaps along a branch share a level strictly
inside every gap. That level misses each open vertical strip of the
section, leaving only the countably many interfaces and their limit.
The first digit can place such a cut arbitrarily close to the bottom.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.JacksonMauldin

open DescriptiveSetTheory

/-- The exceptional abscissas at the ends of the strips. -/
def seams : Set ℝ := insert 1 (range edge)

theorem seams_countable : seams.Countable := (countable_range edge).insert _

theorem between_edges {x : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) (hn : x ∉ seams) :
    ∃ n, x ∈ Ioo (edge n) (edge (n + 1)) := by
  have hlt : x < 1 := lt_of_le_of_ne hx.2 (fun he ↦ hn (Or.inl he))
  have he : ∃ n, x < edge n := (edge_limit.eventually (lt_mem_nhds hlt)).exists
  have hs := Nat.find_spec he
  obtain ⟨n, h⟩ : ∃ n, Nat.find he = n + 1 := by
    apply Nat.exists_eq_succ_of_ne_zero
    intro h
    rw [h, edge_zero] at hs
    exact hx.1.not_gt hs
  rw [h] at hs
  have hle := le_of_not_gt (Nat.find_min he (show n < Nat.find he by omega))
  exact ⟨n, lt_of_le_of_ne hle (fun heq ↦ hn (Or.inr ⟨n, heq⟩)), hs⟩

/-- There is a common interior height for the entire nested family of gaps. -/
theorem branch_level (g : ℕ → ℕ) :
    ∃ y, ∀ n, y ∈ (gap (initial g n)).inside := by
  let F (n : ℕ) := (gap (initial g n)).closed
  have hs (n) : F (n + 1) ⊆ (gap (initial g n)).inside := by
    unfold F
    rw [initial_succ, gap_append]
    exact (gap _).child_inside _
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed F
    (fun n ↦ (hs n).trans (gap _).inside_closed)
    (fun _ ↦ nonempty_Icc.mpr (gap _).lt.le) isCompact_Icc (fun _ ↦ isClosed_Icc)
  exact ⟨y, fun n ↦ hs n (mem_iInter.mp hy (n + 1))⟩

theorem branch_cut {z : Cantor} {g : ℕ → ℕ} (hg : ∀ n, tree z (initial g (n + 1)))
    {y : ℝ} (hy : ∀ n, y ∈ (gap (initial g n)).inside) {x : ℝ}
    (hp : (x, y) ∈ fibre z) : x ∈ seams := by
  by_contra hn
  obtain ⟨n, hx⟩ := between_edges hp.1.1 hn
  apply hp.2 _ ⟨hg n, ?_⟩
  exact ⟨by simpa only [initial_length, Nat.add_sub_cancel] using! hx, hy (n + 1)⟩

/-- Every bad code has arbitrarily low, positive, countable level cuts. -/
theorem low_cut {z : Cantor} (hz : z ∉ good) {ε : ℝ} (he : 0 < ε) :
    ∃ y ∈ Ioo (0 : ℝ) ε, ∀ x, (x, y) ∈ fibre z → x ∈ seams := by
  obtain ⟨i, hi⟩ := (Band.unit.solid_limit.eventually
    (gt_mem_nhds (show Band.unit.lo < ε from he))).exists
  obtain ⟨g, hg, hb⟩ := branch_start hz i
  obtain ⟨y, hy⟩ := branch_level g
  refine ⟨y, ⟨?_, ?_⟩, fun _ hp ↦ branch_cut hb hy hp⟩
  · simpa only [initial_zero, gap_nil] using! (hy 0).1
  · have h₁ := hy 1
    rw [initial_succ, initial_zero, hg, gap_append, gap_nil] at h₁
    exact h₁.2.trans (((Band.unit.solid i).lt).trans hi)

end TopologyByExample.JacksonMauldin

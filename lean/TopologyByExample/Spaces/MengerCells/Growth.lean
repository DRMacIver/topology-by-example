/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Topology.Separation.Hausdorff

/-!
# Completing an increasing sequence of compact connections

If the new pieces in a growing sequence of compact sets approach a fixed closed set, and
each stage approximates every point of that closed set, adjoining it gives the closure of
the union. This supplies compact connections with controlled boundary points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.MengerCells

variable {X : Type} [MetricSpace X]

private theorem closure_growth {F : Set X} (hF : IsClosed F) (K : ℕ → Set X)
    (hc : ∀ n, IsClosed (K n)) (hm : Monotone K) (ε : ℕ → ℝ)
    (he : ∀ δ > 0, ∃ m, ∀ n, m ≤ n → ε n < δ)
    (ha : ∀ n, ∀ x ∈ F, ∃ y ∈ K n, dist x y ≤ ε n)
    (hb : ∀ n, ∀ y ∈ K (n + 1), y ∈ K n ∨ ∃ x ∈ F, dist y x ≤ ε n) :
    closure (⋃ n, K n) = F ∪ ⋃ n, K n := by
  refine Subset.antisymm ?_ (union_subset ?_ subset_closure)
  · intro x hx
    by_contra hn
    have hnf : x ∉ F := fun h ↦ hn (Or.inl h)
    obtain ⟨δ, hδ, hd⟩ := Metric.isOpen_iff.mp hF.isOpen_compl x hnf
    obtain ⟨m, hm'⟩ := he (δ / 2) (half_pos hδ)
    have hn' : x ∉ K m := fun h ↦ hn (Or.inr (mem_iUnion.mpr ⟨m, h⟩))
    obtain ⟨η, hη, hη'⟩ := Metric.isOpen_iff.mp (hc m).isOpen_compl x hn'
    obtain ⟨y, hy, hxy⟩ := Metric.mem_closure_iff.mp hx _ (lt_min hη (half_pos hδ))
    have hy' : y ∉ K m := hη' (Metric.mem_ball.mpr
      ((dist_comm y x).trans_lt (lt_of_lt_of_le hxy (min_le_left _ _))))
    obtain ⟨k, hk⟩ := mem_iUnion.mp hy
    refine hy' ?_
    induction k with
    | zero => exact hm (Nat.zero_le _) hk
    | succ k ih =>
      by_cases hl : m ≤ k
      · rcases hb k y hk with h | ⟨z, hz, hzy⟩
        · exact ih h
        have h' : dist z x < δ := by
          rw [dist_comm]
          refine (dist_triangle x y z).trans_lt ?_
          exact (add_lt_add (lt_of_lt_of_le hxy (min_le_right _ _))
            (hzy.trans_lt (hm' k hl))).trans_eq (add_halves δ)
        exact (hd (Metric.mem_ball.mpr h') hz).elim
      · exact hm (Nat.lt_of_not_ge hl) hk
  · intro x hx
    rw [Metric.mem_closure_iff]
    intro δ hδ
    obtain ⟨m, hm'⟩ := he δ hδ
    obtain ⟨y, hy, hd⟩ := ha m x hx
    exact ⟨y, mem_iUnion.mpr ⟨m, hy⟩, hd.trans_lt (hm' m le_rfl)⟩

/-- Grow a closed connected set containing `F`, with all other points in `D`. The
stage predicate can keep any extra information needed to construct the next stage. -/
theorem grow {F D : Set X} (hF : IsClosed F) (P : ℕ → Set X → Prop) (ε : ℕ → ℝ)
    (he : ∀ δ > 0, ∃ m, ∀ n, m ≤ n → ε n < δ)
    (start : ∃ K, P 0 K)
    (good : ∀ n K, P n K → IsClosed K ∧ IsConnected K ∧ K ⊆ D ∧
      ∀ x ∈ F, ∃ y ∈ K, dist x y ≤ ε n)
    (step : ∀ n K, P n K → ∃ L, P (n + 1) L ∧ K ⊆ L ∧
      ∀ y ∈ L, y ∈ K ∨ ∃ x ∈ F, dist y x ≤ ε n) :
    ∃ L, IsClosed L ∧ IsConnected L ∧ F ⊆ L ∧ L ⊆ F ∪ D := by
  obtain ⟨K₀, h₀⟩ := start
  let f (n : ℕ) (K : {K | P n K}) : {L | P (n + 1) L} :=
    ⟨_, (step n K.val K.property).choose_spec.1⟩
  let S : ∀ n, {K | P n K} := Nat.rec ⟨K₀, h₀⟩ f
  let K (n : ℕ) := (S n).val
  have hk (n : ℕ) : P n (K n) := (S n).property
  have h (n : ℕ) : K n ⊆ K (n + 1) ∧
      ∀ y ∈ K (n + 1), y ∈ K n ∨ ∃ x ∈ F, dist y x ≤ ε n :=
    (step n _ (S n).property).choose_spec.2
  have hg (n) := good n _ (hk n)
  have hc := closure_growth hF K (fun n ↦ (hg n).1)
    (monotone_nat_of_le_succ fun n ↦ (h n).1) ε he (fun n ↦ (hg n).2.2.2) (fun n ↦ (h n).2)
  have hcon : IsConnected (⋃ n, K n) := by
    apply IsConnected.iUnion_of_chain fun n ↦ (hg n).2.1
    intro n
    obtain ⟨x, hx⟩ := (hg n).2.1.nonempty
    exact ⟨x, hx, (h n).1 hx⟩
  refine ⟨_, isClosed_closure, hcon.closure, ?_, ?_⟩
  · rw [hc]
    exact subset_union_left
  · rw [hc]
    exact union_subset_union Subset.rfl (iUnion_subset fun n ↦ (hg n).2.2.1)

end TopologyByExample.MengerCells

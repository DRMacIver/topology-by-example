/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2248.LocalNets
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Sizing a closed discrete probe set

Suppose every somewhere dense set has cardinal at least κ. A region supporting an
infinite locally finite sequence of nonempty open subsets contains a closed discrete
set of cardinal at least κ. Nets in the individual open sets suffice even at cardinals
of countable cofinality.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Cardinal Set Topology TopologicalSpace Function
namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

private theorem union_size_le {X : Type} (A : ℕ → Set X) {μ : Cardinal} (hμ : ℵ₀ ≤ μ)
    (h : ∀ i, #(A i) ≤ μ) : #(⋃ i, A i) ≤ μ := by
  calc
    #(⋃ i, A i) ≤ #ℕ * ⨆ i, #(A i) := mk_iUnion_le _
    _ ≤ ℵ₀ * μ := by rw [mk_nat]; exact mul_le_mul' le_rfl (ciSup_le' h)
    _ = μ := aleph0_mul_eq hμ

/-- A countable locally finite sequence of open sets in a region provides a closed
discrete set as large as the minimum cardinality of a somewhere dense subset. -/
theorem exists_large_probe {X : Type} [MetricSpace X] (κ : Cardinal)
    (hκ : ∀ S : Set X, (interior (closure S)).Nonempty → κ ≤ #S)
    (W : Set X) (V : ℕ → Set X) (hlf : LocallyFinite V)
    (hV : ∀ n, IsOpen (V n) ∧ (V n).Nonempty ∧ V n ⊆ W) :
    ∃ P : Set X, P ⊆ W ∧ IsClosed P ∧ IsDiscrete P ∧ κ ≤ #P := by
  classical
  choose p hp using fun n => (hV n).2.1
  have hsing : LocallyFinite (fun n => ({p n} : Set X)) :=
    hlf.subset fun n => singleton_subset_iff.2 (hp n)
  have hcd := closed_discrete_union hsing (fun _ => isClosed_singleton)
    fun _ => subsingleton_singleton.isDiscrete
  rw [iUnion_singleton_eq_range] at hcd
  have hpinf : (range p).Infinite := by
    intro hf
    have h := hf.preimage' (f := p) (fun x _ =>
      (hlf.point_finite x).subset fun n (hn : p n = x) => hn ▸ hp n)
    exact infinite_univ (α := ℕ) (by simpa using h)
  by_cases hsmall : κ ≤ ℵ₀
  · have := hpinf.to_subtype
    exact ⟨_, range_subset_iff.2 fun n => (hV n).2.2 (hp n), hcd.1, hcd.2,
      hsmall.trans (aleph0_le_mk _)⟩
  have hk : ℵ₀ < κ := lt_of_not_ge hsmall
  by_contra! hnone
  choose N hN hcover using fun n => exists_dense_nets (V n)
  have hmin (n : ℕ) : κ ≤ #(⋃ j, N n j) := hκ _ ((hV n).2.1.mono
    ((hV n).1.subset_interior_iff.2 (hcover n)))
  have hlt (n j : ℕ) : #(N n j) < κ := hnone _ ((hN n j).1.trans (hV n).2.2)
    (hN n j).2.1 (hN n j).2.2
  have hex (n : ℕ) : ∃ j, #(N 0 n) ≤ #(N n j) := by
    by_contra! h
    let μ := max ℵ₀ (#(N 0 n))
    have hle : #(⋃ j, N n j) ≤ μ := union_size_le _ (le_max_left ..)
      fun j => (h j).le.trans (le_max_right ..)
    exact (not_lt_of_ge (hmin n)) (hle.trans_lt (max_lt hk (hlt 0 n)))
  choose j hj using hex
  let P := ⋃ n, N n (j n)
  have hfP := hlf.subset (fun n => (hN n (j n)).1)
  obtain ⟨hPc, hPd⟩ := closed_discrete_union hfP (fun n => (hN n (j n)).2.1)
    fun n => (hN n (j n)).2.2
  have hPW : P ⊆ W := iUnion_subset fun n => ((hN n (j n)).1.trans (hV n).2.2)
  have hle : #(⋃ j, N 0 j) ≤ max ℵ₀ (#P) := union_size_le _ (le_max_left ..) fun n =>
    ((hj n).trans (mk_le_mk_of_subset (subset_iUnion (fun n => N n (j n)) n))).trans
      (le_max_right ..)
  exact (not_lt_of_ge (hmin 0)) (hle.trans_lt (max_lt hk (hnone P hPW hPc hPd)))

end TopologyByExample.OpenProblems.Solutions.TbeOp2248

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaPairTower
import TopologyByExample.Theorems.LeafBundle030

/-!
# Free positions inside a residual set

Within any infinite set of positions, retain infinitely many such that
some sequence and all its changes on these positions, even after further
finite modifications, belong to the prescribed residual set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SilverSelection

open TopologicalSpace

open GammaPair

/-- A common source of inputs for all finite prefixes. -/
theorem reserve (p : Pattern) {G : Set Bits} (hg : G ∈ residual Bits) :
    ∃ (b : Bits) (S : Set ℕ), S ⊆ p.free ∧ (∀ n, ∃ i ≥ n, i ∈ S) ∧
      ∀ x : Bits, (∀ᶠ i in atTop, i ∉ S → x i = b i) → x ∈ G := by
  have hm : IsMeagre Gᶜ := by rwa [IsMeagre, compl_compl]
  obtain ⟨g, a, hgt, ha⟩ := RearrangementNumber.meagre_subset_eventually_misses_blocks hm
  let t : ℕ → ℕ := Nat.rec 0 fun _ i ↦ g i + 1
  have ht : StrictMono t := strictMono_nat_of_lt_succ fun i ↦
    (hgt (t i)).trans (Nat.lt_succ_self _)
  obtain ⟨b, hb⟩ := RearrangementNumber.exists_pasted_blocks t ht g a
  obtain ⟨q, k, hq, -, -, hk, -, hfree⟩ := p.sparse false fun n ↦ g (t n)
  refine ⟨b, p.free ∩ q.free, inter_subset_left, ?_, fun x hx ↦ ?_⟩
  · intro n
    obtain ⟨m, hm⟩ := eventually_atTop.mp hq
    obtain ⟨i, hi, h⟩ := q.unbounded (max n m)
    exact ⟨i, (le_max_left _ _).trans hi,
      by_contra fun hn ↦ (hm i ((le_max_right _ _).trans hi) hn).1 h, h⟩
  by_contra hn
  obtain ⟨m, hm⟩ := eventually_atTop.mp hx
  obtain ⟨j, hj⟩ := eventually_atTop.mp (ha x hn)
  let r := max m j
  have hr : r ≤ t (k r) := (hk.id_le r).trans (ht.id_le _)
  refine hj _ ((le_max_right m j).trans hr) fun i hi hi' ↦ ?_
  have hs : i ∉ p.free ∩ q.free :=
    fun h ↦ hfree r i ((ht.id_le _).trans hi) hi' h.2
  exact (hm i (((le_max_left m j).trans hr).trans hi) hs).trans
    (hb (k r) (Nat.lt_succ_self _) i hi hi')

end TopologyByExample.OpenProblems.Resolved.SilverSelection

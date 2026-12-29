/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LabelledTowers.Basic
public import TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Forcing.Orthogonal.Diagonal
import TopologyByExample.Theorems.RothbergerQSet
import TopologyByExample.Cardinals.StandardDominatingOne

/-!
# Recovering a choice of gaps from their labels

On the trace of a gap, the successive rows of a single countable matrix
converge to its label. A predicate on a Q-set of labels is an eventual
limit of continuous tests. A bound on the convergence times combines
these limits to recover the predicate on almost all of each trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.LabelledTowers

open CardinalCharacteristics

/-- Label bits read correctly along a family of traces can be replaced by the
answers to an arbitrary yes/no question on the indices. -/
theorem read {x : OmegaOne ↪ (ℕ → Bool)} (hx : IsQSubset (range x))
    (hb : ℵ₁ < boundingNumber) {X : OmegaOne → Set ℕ} (H : ℕ → Set ℕ)
    (hr : ∀ i n, ∀ᶠ m in atTop, m ∈ X i → (m ∈ H n ↔ x i n = true))
    (P : OmegaOne → Prop) :
    ∃ U : Set ℕ, ∀ i, ∀ᶠ m in atTop, m ∈ X i → (m ∈ U ↔ P i) := by
  classical
  let y (m n : ℕ) := decide (m ∈ H n)
  have ht (i) : Tendsto y (atTop ⊓ 𝓟 (X i)) (𝓝 (x i)) := by
    refine tendsto_pi_nhds.mpr fun n ↦ tendsto_const_nhds.congr'
      (eventually_inf_principal.mpr ?_)
    filter_upwards [hr i n] with m hm h
    exact Bool.eq_iff_iff.mpr ((hm h).symm.trans (decide_eq_true_iff).symm)
  let f (i : OmegaOne) := if P i then 1 else 0
  obtain ⟨g, hg, he⟩ := hx.exists_continuous_reading
    (Cardinals.Standard.mk_omegaOne.trans_lt hb) fun i _ ↦ f i
  obtain ⟨s, hs⟩ := WeakSeparation.diagonal hb fun i k m ↦ m ∈ X i → g k (y m) = f i
  refine ⟨{m | g (s m) (y m) = 1}, fun i ↦ ?_⟩
  have h : ∀ᶠ k in atTop, ∀ᶠ m in atTop, m ∈ X i → g k (y m) = f i := by
    filter_upwards [he i] with k hk
    have hh : Tendsto (fun m ↦ g k (y m)) (atTop ⊓ 𝓟 (X i)) (𝓝 (f i)) :=
      hk ▸ (hg k).continuousAt.tendsto.comp (ht i)
    exact eventually_inf_principal.mp
      (hh.eventually ((isOpen_discrete {f i}).mem_nhds (mem_singleton (f i))))
  filter_upwards [hs i h] with m hm hxm
  simp [hm hxm, f]

end TopologyByExample.LabelledTowers

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks
import Mathlib.Order.Filter.AtTopBot.CountablyGenerated
import Mathlib.Logic.Equiv.List
import Mathlib.Tactic.TypeStar

/-!
# Accumulation along convergent nets

When the index order has no countable cofinal sequence, a tail of a
convergent net meets only countably many network members. Finite intersections
around any sufficiently late term therefore keep the original limit in
their closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.NetworkRadial

variable {ι : Type*} [LinearOrder ι] [Nonempty ι]

private theorem eventual_all {J : Type*} [Countable J]
    (h : ¬ ∃ u : ℕ → ι, Tendsto u atTop atTop) {P : ι → J → Prop}
    (hp : ∀ j, ∀ᶠ i in atTop, P i j) : ∀ᶠ i in atTop, ∀ j, P i j := by
  classical
  obtain ⟨F, hf⟩ := exists_seq_tendsto (atTop : Filter (Finset J))
  choose b hb using fun n ↦ eventually_atTop.mp
    ((eventually_all_finite (F n).finite_toSet).mpr (fun j _ ↦ hp j))
  by_contra hn
  apply h
  refine ⟨b, tendsto_atTop.mpr fun i ↦ ?_⟩
  have hfail : ¬ ∀ k ≥ i, ∀ j, P k j := fun h' ↦ hn (eventually_atTop.mpr ⟨i, h'⟩)
  push Not at hfail
  obtain ⟨k, hk, j, hj⟩ := hfail
  filter_upwards [hf.eventually (eventually_ge_atTop {j})] with n hn'
  exact le_of_not_gt fun hni ↦ hj (hb n k (hni.le.trans hk) j (hn' (by simp)))

variable {X : Type*} [TopologicalSpace X] [SigmaLocallyFiniteNetwork X]
  {s : ι → X} {x : X}

/-- In the absence of a countable cofinal sequence, every sufficiently late
term has a sequence of subsets of the range tending to it, each with the
original limit in its closure. -/
theorem to_layers_eventually (hs : Tendsto s atTop (𝓝 x)) :
    (∃ u : ℕ → ι, Tendsto u atTop atTop) ∨
      ∀ᶠ i in atTop, ∃ A : ℕ → Set X, (∀ n, A n ⊆ range s) ∧ (∀ n, x ∈ closure (A n)) ∧
        ∀ U : Set X, IsOpen U → s i ∈ U → ∀ᶠ n in atTop, A n ⊆ U := by
  classical
  refine or_iff_not_imp_left.mpr fun h ↦ ?_
  obtain ⟨B, hn, hf⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  choose U hu hfin using fun n ↦ hf n x
  let D := ⋃ n, (fun A : B n ↦ A.val) '' {A : B n | (A.val ∩ U n).Nonempty}
  have hc : D.Countable := countable_iUnion fun n ↦ (hfin n).countable.image _
  have : Countable D := hc.to_subtype
  let W (F : Finset D) := {y : X | ∀ a ∈ F, y ∈ a.val}
  have he (F : Finset D) : ∀ᶠ i in atTop, s i ∈ W F → x ∈ closure (W F ∩ range s) := by
    by_cases hx : x ∈ closure (W F ∩ range s)
    · exact Eventually.of_forall fun _ _ ↦ hx
    filter_upwards [hs.eventually (isClosed_closure.isOpen_compl.mem_nhds hx)] with i hi
    exact fun hm ↦ (hi (subset_closure ⟨hm, mem_range_self i⟩)).elim
  obtain ⟨F, hF⟩ := exists_seq_tendsto (atTop : Filter (Finset D))
  filter_upwards [eventual_all h he,
    eventual_all (P := fun i n ↦ s i ∈ U n) h (fun n ↦ hs.eventually (hu n))] with i hi hU
  let G (n : ℕ) := (F n).filter fun a ↦ s i ∈ a.val
  refine ⟨fun n ↦ W (G n) ∩ range s, fun _ ↦ inter_subset_right, fun n ↦
    hi (G n) (fun _ ha ↦ (Finset.mem_filter.mp ha).2), ?_⟩
  intro V hv hiv
  obtain ⟨A, hA, ha, hsub⟩ := hn (s i) V hv hiv
  obtain ⟨n, hn⟩ := mem_iUnion.mp hA
  let a : D := ⟨A, mem_iUnion.mpr ⟨n, ⟨A, hn⟩, ⟨s i, ha, hU n⟩, rfl⟩⟩
  filter_upwards [hF.eventually (eventually_ge_atTop {a})] with k hk
  exact fun _ hy ↦ hsub (hy.1 a (Finset.mem_filter.mpr ⟨hk (by simp), ha⟩))

/-- A convergent net in a space with a σ-locally finite network either admits
a countable cofinal sequence of indices or yields a sequence of subsets
of its range tending to one of its terms and accumulating at the limit. -/
theorem to_layers (hs : Tendsto s atTop (𝓝 x)) :
    (∃ u : ℕ → ι, Tendsto u atTop atTop) ∨
      ∃ y ∈ range s, ∃ A : ℕ → Set X, (∀ n, A n ⊆ range s) ∧ (∀ n, x ∈ closure (A n)) ∧
        ∀ U : Set X, IsOpen U → y ∈ U → ∀ᶠ n in atTop, A n ⊆ U := by
  rcases to_layers_eventually hs with h | h
  · exact Or.inl h
  obtain ⟨i, hi⟩ := h.exists
  exact Or.inr ⟨_, mem_range_self i, hi⟩

end TopologyByExample.NetworkRadial

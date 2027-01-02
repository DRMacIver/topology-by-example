/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Bridge.Topology
public import Mathlib.Topology.Sequences
import Mathlib.Data.Nat.Nth

/-!
# Subsequences, convergence and sequential spaces in the full universe

An infinite set of indices and a strictly increasing map have the same
effect on convergence. This lets the forcing arguments use subsets of
`ω` as witnesses and aligns those witnesses with the existing study.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.UniverseCode

open Set Filter Topology Internal TransitiveModel

variable {α : Type} [TopologicalSpace α] {X : ZFSet.{0}} (c : UniverseCode α X)
  {x : α} {f : ℕ → α}

/-- An arbitrary code of a sequence converges at all indices. -/
theorem converges_iff {g : ZFSet.{0}} (h : ∀ i, apply g (nat.enc i) = c.enc (f i)) :
    ConvergesAlong c.opens g ZFSet.omega (c.enc x) ↔ Tendsto f atTop (𝓝 x) := by
  simp only [ConvergesAlong, c.all_opens, c.enc_mem, nat.ex_iff, nat.all_iff, nat_mem_nat, h,
    tendsto_atTop_nhds]
  constructor
  · intro ht U hx ho
    obtain ⟨k, hk⟩ := ht U ho hx
    exact ⟨k + 1, fun n hn ↦ hk n hn⟩
  · intro ht U ho hx
    obtain ⟨k, hk⟩ := ht U hx ho
    exact ⟨k, fun n hn ↦ hk n hn.le⟩

/-- The usual test for convergence along a set of indices. -/
theorem convergesAlong_iff {A : Set ℕ} :
    ConvergesAlong c.opens (nat.graph c f) (nat.subsetCode A) (c.enc x) ↔
      ∀ U, IsOpen U → x ∈ U → ∃ k, ∀ n ∈ A, k < n → f n ∈ U := by
  simp only [ConvergesAlong, c.all_opens, c.enc_mem, nat.ex_iff, nat.all_subset_iff, nat_mem_nat,
    nat.apply_graph]

/-- The criterion for a fixed sequence. No assumption of injectivity is needed. -/
theorem subsequence_iff :
    (∃ A ∈ powersetIn univ ZFSet.omega, IsInfiniteSubOmega A ∧
      ∃ y ∈ X, ConvergesAlong c.opens (nat.graph c f) A y) ↔
    ∃ x : α, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (f ∘ φ) atTop (𝓝 x) := by
  have inf {A : Set ℕ} : IsInfiniteSubOmega (nat.subsetCode A) ↔ A.Infinite :=
    MillerBridge.infinite_iff
  simp only [nat.ex_pow, inf, c.ex_iff, c.convergesAlong_iff, tendsto_atTop_nhds,
    Function.comp_apply]
  constructor
  · rintro ⟨A, ha, x, hx⟩
    have hm := Nat.nth_strictMono (p := (· ∈ A)) ha
    refine ⟨x, _, hm, fun U hi ho ↦ ?_⟩
    obtain ⟨k, hk⟩ := hx U ho hi
    exact ⟨k + 1, fun n hn ↦ hk _ (Nat.nth_mem_of_infinite (p := (· ∈ A)) ha n)
      (lt_of_lt_of_le (show k < n from hn) (hm.id_le n))⟩
  · rintro ⟨x, φ, hm, hx⟩
    refine ⟨range φ, infinite_range_of_injective hm.injective, x, fun U ho hi ↦ ?_⟩
    obtain ⟨k, hk⟩ := hx U hi ho
    refine ⟨φ k, ?_⟩
    rintro _ ⟨n, rfl⟩ hn
    exact hk _ (hm.lt_iff_lt.mp hn).le

/-- Sequential compactness in the full universe is the ordinary topological property. -/
theorem seqCompact_iff : SeqCompact univ X c.opens ↔ SeqCompactSpace α := by
  simp only [SeqCompact, nat.all_maps c, c.subsequence_iff, seqCompactSpace_iff, IsSeqCompact,
    mem_univ, implies_true, true_implies, true_and]

private theorem seqClosed_iff {s : Set α} :
    (∀ g ∈ funsIn univ ZFSet.omega (c.subsetCode s), ∀ y ∈ X,
      ConvergesAlong c.opens g ZFSet.omega y → y ∈ c.subsetCode s) ↔ IsSeqClosed s := by
  rw [nat.all_maps (c.restrict s)]
  have he (g : ℕ → s) (y : α) :
      ConvergesAlong c.opens (nat.graph (c.restrict s) g) ZFSet.omega (c.enc y) ↔
        Tendsto (fun n ↦ (g n).val) atTop (𝓝 y) :=
    c.converges_iff (nat.apply_graph _ _)
  simp only [c.all_iff, he, c.enc_mem]
  exact ⟨fun h g y hg ↦ h (fun n ↦ ⟨g n, hg n⟩) y, fun h g _ ↦ h (fun n ↦ (g n).property)⟩

/-- Internal sequentiality recovers sequentiality. -/
theorem sequential_iff : Sequential univ X c.opens ↔ SequentialSpace α := by
  simp only [Sequential, c.all_pow, c.seqClosed_iff, ← c.subsetCode_compl, c.mem_opens,
    isOpen_compl_iff]
  exact ⟨fun h ↦ ⟨h⟩, fun h ↦ h.isClosed_of_seq⟩

end TopologyByExample.Forcing.UniverseCode

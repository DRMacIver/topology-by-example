/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Primary

/-!
# Continuous binary subproducts by eventual constancy on characters

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {K : Type} [CommGroup K] [TopologicalSpace K] {p : ℕ}

/-- A sequence on which every character eventually vanishes. -/
def Vanishing (z : ℕ → K) : Prop := ∀ χ : Chars K, ∀ᶠ n in atTop, χ (z n) = 1

/-- The finite subproduct selected by the first n bits. -/
def part (z : ℕ → K) (n : ℕ) (b : ℕ → Bool) : K :=
  ∏ i ∈ Finset.range n, if b i then z i else 1

omit [TopologicalSpace K] in
theorem part_succ (z : ℕ → K) (n : ℕ) (b : ℕ → Bool) :
    part z (n + 1) b = part z n b * (if b n then z n else 1) := Finset.prod_range_succ _ _

theorem char_part {z : ℕ → K} (χ : Chars K) {n : ℕ} (hz : ∀ i ≥ n, χ (z i) = 1)
    (b : ℕ → Bool) {k} (hk : n ≤ k) : χ (part z k b) = χ (part z n b) := by
  induction k, hk using Nat.le_induction with
  | base => rfl
  | succ k hk ih => simp [part_succ, map_mul, apply_ite χ, hz k hk, ih]

theorem cluster_value {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
    {v : ℕ → X} {x : X} (h : MapClusterPt x atTop v) {f : X → Y} (hf : Continuous f)
    {y : Y} (he : ∀ᶠ i in atTop, f (v i) = y) : f x = y := by
  have hl : Tendsto (f ∘ v) atTop (𝓝 y) := tendsto_const_nhds.congr' (he.mono fun _ h ↦ h.symm)
  exact eq_of_nhds_neBot (ClusterPt.mono (h.continuousAt_comp hf.continuousAt) hl).neBot

variable [IsTopologicalGroup K] [CompactSpace K] [T2Space K] {z : ℕ → K}

omit [CompactSpace K] [T2Space K] in
theorem continuous_part (z : ℕ → K) (n : ℕ) : Continuous (part z n) := by
  apply continuous_finsetProd
  intro i _
  exact (continuous_of_discreteTopology (f := fun b : Bool ↦ if b then z i else 1)).comp
    (continuous_apply i)

theorem exists_subproduct (hz : Vanishing z) :
    ∃ f : (ℕ → Bool) → K, Continuous f ∧ ∀ χ : Chars K, ∀ n, (∀ i ≥ n, χ (z i) = 1) →
      ∀ b, χ (f b) = χ (part z n b) := by
  have hex (b : ℕ → Bool) : ∃ x : K, MapClusterPt x atTop (fun k ↦ part z k b) := by
    obtain ⟨x, _, hx⟩ := isCompact_univ.exists_mapClusterPt (u := fun k ↦ part z k b)
      (f := atTop) (by simp)
    exact ⟨x, hx⟩
  choose f hf using hex
  have he (χ : Chars K) (n) (hn : ∀ i ≥ n, χ (z i) = 1) (b) :
      χ (f b) = χ (part z n b) :=
    cluster_value (hf b) χ.continuous ((eventually_ge_atTop n).mono fun _ hk ↦
      char_part χ hn b hk)
  refine ⟨f, continuous_chars fun χ ↦ ?_, he⟩
  obtain ⟨n, hn⟩ := eventually_atTop.1 (hz χ)
  exact (χ.continuous.comp (continuous_part z n)).congr fun b ↦ (he χ n hn b).symm

end TopologyByExample.MinimalPowers

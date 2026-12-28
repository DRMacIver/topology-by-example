/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Dual
public import TopologyByExample.Theorems.MinimalPowers.Subproducts
public import Mathlib.Data.Nat.Factorial.Basic

/-!
# Matching countably many characters and annihilating torsion

A countably compact dense subgroup has full image on each countable projection. Taking
factorial powers before passing to a cluster point also annihilates every torsion character.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {K : Type} [CommGroup K] [TopologicalSpace K] {p : ℕ}

variable {G : Subgroup K} {I : Type} [Countable I]

theorem match_countable (hc : IsCountablyCompact (G : Set K)) (hd : Dense (G : Set K))
    (a : I → Dual K) (x : K) : ∃ y ∈ G, ∀ i, ev y (a i) = ev x (a i) := by
  let f (y : K) := fun i ↦ ev y (a i)
  have hf : Continuous f := continuous_pi fun i ↦ continuous_ev _
  have hh : f x ∈ closure (f '' (G : Set K)) :=
    image_closure_subset_closure_image hf ⟨_, hd x, rfl⟩
  rw [(hc.image hf).isCompact.isClosed.closure_eq] at hh
  obtain ⟨y, hy, he⟩ := hh
  exact ⟨y, hy, congrFun he⟩

theorem match_killing_torsion (hc : IsCountablyCompact (G : Set K)) (hd : Dense (G : Set K))
    (a : I → Dual K) (x : K) (hx : ∀ n : ℕ, n ≠ 0 → ∃ z, z ^ n = x) :
    ∃ y ∈ G, (∀ i, ev y (a i) = ev x (a i)) ∧
      ∀ b : Dual K, ∀ m : ℕ, 0 < m → m • b = 0 → ev y b = 0 := by
  choose z hz using fun n : ℕ ↦ hx n.factorial (Nat.factorial_ne_zero n)
  choose g hg he using fun n ↦ match_countable hc hd a (z n)
  let v (n : ℕ) := g n ^ n.factorial
  obtain ⟨y, hy, h⟩ := isCountablyCompact_iff_seq_clusterPt.mp hc v
    (Eventually.of_forall fun n ↦ G.pow_mem (hg n) _)
  refine ⟨y, hy, fun i ↦ cluster_value h (continuous_ev _) ?_,
    fun b m hm hb ↦ cluster_value h (continuous_ev _) ?_⟩
  · refine Eventually.of_forall fun n ↦ ?_
    change ev (g n ^ n.factorial) (a i) = ev x (a i)
    rw [ev_pow, he, ← ev_pow, hz]
  filter_upwards [eventually_ge_atTop m] with n hn
  change ev (g n ^ n.factorial) b = 0
  rw [ev_pow, ← map_nsmul]
  obtain ⟨r, hr⟩ := Nat.dvd_factorial hm hn
  rw [hr, mul_comm, mul_smul, hb, smul_zero, map_zero]

end TopologyByExample.MinimalPowers

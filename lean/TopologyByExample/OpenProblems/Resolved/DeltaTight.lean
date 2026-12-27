/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import Mathlib.Topology.Algebra.Group.Basic

/-!
# Countably compact topological groups have countable `δ`-tightness

Let `Φ` be a union of `G_δ`-subsets of a countably compact group `G`, and let `1` belong to the
closure of `Φ`. For every `g ∈ Φ` there are countably many neighbourhoods of `1` such that `Φ`
contains `g * v` for all their common elements `v`. By recursion we choose symmetric neighbourhoods
`V n` of `1` with `V (n + 1) * V (n + 1) ⊆ V n` and points `h n ∈ Φ ∩ V n`, so that the intersection
`N` of the sets `V n` is contained in all the neighbourhoods which belong to the points `h n`. Then
`N` is a subgroup and `h n * v ∈ Φ` for `v ∈ N`. The sequence `h` has a cluster point `a`, which
belongs to `N`. So the points `h n * a⁻¹` belong to `Φ`, and `1` is a cluster point of the sequence
which they form.

This answers Open Problem 5.3.3 in the book *Topological Groups and Related Structures* by
A. V. Arhangel'skii and M. G. Tkachenko.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Pointwise

namespace TopologyByExample.OpenProblems.Resolved.DeltaTight

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- The recursion: a decreasing sequence of symmetric neighbourhoods and a sequence of points. -/
theorem exists_sequence (Φ : Set G) (u : G → ℕ → Set G) (hu : ∀ g m, u g m ∈ 𝓝 (1 : G))
    (h1 : (1 : G) ∈ closure Φ) : ∃ (V : ℕ → Set G) (h : ℕ → G),
      (∀ n, V n ∈ 𝓝 1) ∧ (∀ n, ∀ x ∈ V (n + 1), ∀ y ∈ V (n + 1), x * y⁻¹ ∈ V n) ∧
        (∀ n, h n ∈ Φ ∩ V n) ∧ ∀ i m, ∃ n, V n ⊆ u (h i) m := by
  classical
  have hsq (W : Set G) : ∃ V ∈ 𝓝 (1 : G), W ∈ 𝓝 1 → V ⊆ W ∧ ∀ x ∈ V, ∀ y ∈ V, x * y⁻¹ ∈ W := by
    by_cases hW : W ∈ 𝓝 (1 : G)
    · have hc : Tendsto (fun p : G × G ↦ p.1 * p.2⁻¹) (𝓝 1 ×ˢ 𝓝 1) (𝓝 1) := by
        have h2 : Continuous fun p : G × G ↦ p.1 * p.2⁻¹ := by fun_prop
        rw [← nhds_prod_eq]
        exact h2.tendsto' _ _ (by simp)
      obtain ⟨V, hV, hVW⟩ := mem_prod_same_iff.1 (hc hW)
      exact ⟨V ∩ W, inter_mem hV hW, fun _ ↦ ⟨inter_subset_right, fun x hx y hy ↦
        hVW (mk_mem_prod hx.1 hy.1)⟩⟩
    · exact ⟨univ, univ_mem, fun h ↦ (hW h).elim⟩
  choose sq hsq1 hsq2 using hsq
  have hp (W : Set G) : ∃ g, W ∈ 𝓝 1 → g ∈ Φ ∩ W := by
    by_cases hW : W ∈ 𝓝 (1 : G)
    · obtain ⟨g, hg, hg'⟩ := mem_closure_iff_nhds.1 h1 W hW
      exact ⟨g, fun _ ↦ ⟨hg', hg⟩⟩
    · exact ⟨1, fun h ↦ (hW h).elim⟩
  choose p hp using hp
  let next (n : ℕ) (s : Set G × Finset G) : Set G × Finset G :=
    (sq (s.1 ∩ ⋂ g ∈ insert (p s.1) s.2, ⋂ m ∈ Finset.range n, u g m), insert (p s.1) s.2)
  let st (n : ℕ) : Set G × Finset G := Nat.rec (univ, ∅) next n
  have hst (n : ℕ) : st (n + 1) = next n (st n) := rfl
  have hin (n : ℕ) (W : Set G) (hW : W ∈ 𝓝 1) (F : Finset G) :
      W ∩ ⋂ g ∈ F, ⋂ m ∈ Finset.range n, u g m ∈ 𝓝 1 :=
    inter_mem hW ((biInter_finset_mem _).2 fun g _ ↦ (biInter_finset_mem _).2 fun m _ ↦ hu g m)
  have hV (n : ℕ) : (st n).1 ∈ 𝓝 (1 : G) := by
    cases n with
    | zero => exact univ_mem
    | succ n => exact hsq1 _
  have hmem (i k : ℕ) : p (st i).1 ∈ (st (i + 1 + k)).2 := by
    induction k with
    | zero => exact Finset.mem_insert_self _ _
    | succ k ih => exact Finset.mem_insert_of_mem ih
  refine ⟨fun n ↦ (st n).1, fun n ↦ p (st n).1, hV, fun n x hx y hy ↦ ?_, fun n ↦ hp _ (hV n),
    fun i m ↦ ⟨i + 1 + m + 1 + 1, ?_⟩⟩
  · exact ((hsq2 _ (hin n _ (hV n) _)).2 x hx y hy).1
  · intro x hx
    have h2 := (hsq2 _ (hin (i + 1 + m + 1) _ (hV (i + 1 + m + 1))
      (insert (p (st (i + 1 + m + 1)).1) (st (i + 1 + m + 1)).2))).1 hx
    exact mem_iInter₂.1 (mem_iInter₂.1 h2.2 (p (st i).1)
      (Finset.mem_insert_of_mem (hmem i (m + 1)))) m (Finset.mem_range.2 (by omega))

/-- **TBE-OP-1932.** Every countably compact Hausdorff topological group has countable
`δ`-tightness. -/
public theorem op1932 : ArhangelskiiTkachenkoGroups1.At533CountablyCompactGroupDeltaTight := by
  intro G _ _ _ _ _ 𝒢 x h𝒢 hx
  -- the translate of the union by `x⁻¹`
  let Φ : Set G := (x * ·) ⁻¹' ⋃₀ 𝒢
  have h1 : (1 : G) ∈ closure Φ := by
    have h2 := (Homeomorph.mulLeft x).preimage_closure (⋃₀ 𝒢)
    change (1 : G) ∈ closure ((Homeomorph.mulLeft x) ⁻¹' ⋃₀ 𝒢)
    rw [← h2]
    change x * 1 ∈ closure (⋃₀ 𝒢)
    rwa [mul_one]
  have hu (g : G) : ∃ u : ℕ → Set G, (∀ m, u m ∈ 𝓝 1) ∧
      (g ∈ Φ → ∀ v, (∀ m, v ∈ u m) → g * v ∈ Φ) := by
    by_cases hg : g ∈ Φ
    · obtain ⟨P, hP, hgP⟩ := hg
      obtain ⟨O, hO, rfl⟩ := isGδ_iff_eq_iInter_nat.1 (h𝒢 P hP)
      refine ⟨fun m ↦ (fun v ↦ x * (g * v)) ⁻¹' O m, fun m ↦ ?_, fun _ v hv ↦
        ⟨_, hP, mem_iInter.2 hv⟩⟩
      have h2 : Continuous fun v ↦ x * (g * v) := by fun_prop
      refine h2.continuousAt.preimage_mem_nhds ((hO m).mem_nhds ?_)
      rw [mul_one]
      exact mem_iInter.1 hgP m
    · exact ⟨fun _ ↦ univ, fun _ ↦ univ_mem, fun h ↦ (hg h).elim⟩
  choose u hu1 hu2 using hu
  obtain ⟨V, h, hV, hVV, hh, hhu⟩ := exists_sequence Φ u hu1 h1
  have hV1 (n : ℕ) : (1 : G) ∈ V n := mem_of_mem_nhds (hV n)
  have hanti : Antitone V := antitone_nat_of_succ_le fun n v hv ↦ by
    simpa using hVV n v hv 1 (hV1 _)
  obtain ⟨a, -, ha⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := G)).seq_clusterPt h
    (.of_forall fun _ ↦ mem_univ _)
  -- the cluster point belongs to all the neighbourhoods
  have haV (n : ℕ) : a⁻¹ ∈ V n := by
    have h2 : {v : G | v⁻¹ * a ∈ V (n + 2)} ∈ 𝓝 a := by
      have h3 : Continuous fun v : G ↦ v⁻¹ * a := by fun_prop
      refine h3.continuousAt.preimage_mem_nhds ?_
      rw [inv_mul_cancel]
      exact hV _
    obtain ⟨k, hk, hkn⟩ := ((ha.frequently h2).and_eventually (eventually_ge_atTop (n + 2))).exists
    have h3 : h k ∈ V (n + 2) := hanti hkn (hh k).2
    have h4 : a⁻¹ * h k ∈ V (n + 1) := by
      simpa using hVV (n + 1) 1 (hV1 _) _ hk
    have h5 := hVV n _ h4 _ (hanti (Nat.le_succ (n + 1)) h3)
    simpa using h5
  have hΦ (n : ℕ) : h n * a⁻¹ ∈ Φ := hu2 (h n) (hh n).1 _ fun m ↦ by
    obtain ⟨k, hk⟩ := hhu n m
    exact hk (haV k)
  refine ⟨range fun n ↦ x * (h n * a⁻¹), range_subset_iff.2 hΦ, countable_range _, ?_⟩
  refine mem_closure_iff_nhds.2 fun U hU ↦ ?_
  have h2 : {v : G | x * (v * a⁻¹) ∈ U} ∈ 𝓝 a := by
    have h3 : Continuous fun v : G ↦ x * (v * a⁻¹) := by fun_prop
    refine h3.continuousAt.preimage_mem_nhds ?_
    simpa using hU
  obtain ⟨k, hk⟩ := (ha.frequently h2).exists
  exact ⟨_, hk, k, rfl⟩

end TopologyByExample.OpenProblems.Resolved.DeltaTight

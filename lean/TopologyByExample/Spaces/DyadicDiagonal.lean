/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicTree
public import Mathlib.Topology.Sequences

/-!
# Diagonal obstruction in the cofinite dyadic tree

The grandchildren of the origin approach it along two successive levels.
One can remove an arbitrary finite initial segment in each row of grandchildren
and still have an open neighbourhood of the origin.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.DyadicTree

open DyadicTree.Tree

private def window (f : ℕ → ℕ) (N : ℕ) : Set CofiniteTree :=
  {x | ∃ s n, x = node s n ∧ ∀ i j, s = [j, i] → i < N ∨ f i < j}

private theorem window_open (f : ℕ → ℕ) (N : ℕ) : IsOpen (window f N) := by
  refine ⟨by simp [window], fun s n _ ↦ ?_⟩
  have he : ∀ᶠ j in (cofinite : Filter ℕ), f (s.headD 0) < j :=
    (eventually_gt_atTop _).filter_mono Nat.cofinite_eq_atTop.le
  refine he.mono fun j hj m _ _ ↦ ⟨_, _, rfl, fun i k hk ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := List.cons.inj hk
  exact .inr hj

private theorem origin_mem (f : ℕ → ℕ) (N : ℕ) : node [] 0 ∈ window f N :=
  ⟨_, _, rfl, by simp⟩

private theorem grandchild_mem {f : ℕ → ℕ} {N i j : ℕ} :
    node [j, i] 0 ∈ window f N ↔ i < N ∨ f i < j := by
  simp [window]

private theorem rows {U : Set CofiniteTree} (ho : IsOpen U) (hx : node [] 0 ∈ U) :
    ∀ᶠ i in (cofinite : Filter ℕ), ∃ j, node [j, i] 0 ∈ U := by
  refine (ho.2 [] 0 hx).mono fun i hi ↦ ?_
  have hn := hi 0 (by decide) (by decide)
  obtain ⟨j, hj⟩ := (ho.2 [i] 0 hn).exists
  exact ⟨j, hj 0 (by decide) (by decide)⟩

private theorem avoid_row (a : ℕ) :
    IsOpen {x : CofiniteTree | ∃ s n, x = node s n ∧ a ∉ s} := by
  refine ⟨by simp, fun s n h ↦ ?_⟩
  have hs : a ∉ s := by simpa using h
  refine (eventually_cofinite_ne a).mono fun i hi m _ _ ↦ ⟨_, _, rfl, ?_⟩
  exact fun hm ↦ (List.mem_cons.mp hm).elim (Ne.symm hi) hs

/-- No sequence of grandchildren converges to the origin. -/
theorem cofinite_not_frechet : ¬ FrechetUrysohnSpace CofiniteTree := by
  intro _
  let S : Set CofiniteTree := {x | ∃ i j : ℕ, x = node [j, i] 0}
  have h : node [] 0 ∈ closure S := by
    refine mem_closure_iff.mpr fun U hu hx ↦ ?_
    obtain ⟨i, j, hj⟩ := (rows hu hx).exists
    exact ⟨_, hj, i, j, rfl⟩
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp h
  choose i j he using (show ∀ n, ∃ i j : ℕ, u n = node [j, i] 0 from hu)
  have hevent (a : ℕ) : ∀ᶠ n in atTop, i n ≠ a := by
    refine (ht.eventually ((avoid_row a).eventually_mem
      (show node [] 0 ∈ _ from ⟨[], 0, rfl, by simp⟩))).mono fun n hn hh ↦ ?_
    rw [he, hh] at hn
    simp at hn
  choose k hk using fun a ↦ eventually_atTop.mp (hevent a)
  let f (a : ℕ) := (Finset.range (k a)).sup j
  obtain ⟨n, hn⟩ := (ht.eventually ((window_open f 0).eventually_mem (origin_mem _ _))).exists
  rw [he, grandchild_mem] at hn
  have hnk : n < k (i n) := lt_of_not_ge fun hle ↦ hk _ n hle rfl
  exact (hn.resolve_left (Nat.not_lt_zero _)).not_ge
    (Finset.le_sup (f := j) (Finset.mem_range.mpr hnk))

/-- A compact neighbourhood cannot contain a grandchild in every sufficiently late row. -/
theorem cofinite_not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace CofiniteTree := by
  intro _
  obtain ⟨K, hc, hk⟩ := exists_compact_mem_nhds (node [] 0 : CofiniteTree)
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hk
  have he := rows ho hx
  obtain ⟨M, hm⟩ := eventually_atTop.mp (he.filter_mono Nat.cofinite_eq_atTop.ge)
  choose f hf using fun i ↦ hm (max M i) (le_max_left _ _)
  let V (N : ℕ) : Set CofiniteTree := tailSet 2 ∪ window f N
  have hop (N) : IsOpen (V N) := (open_tailSet _).union (window_open f N)
  have hmono : Monotone V := by
    intro N L h
    refine union_subset_union Subset.rfl ?_
    rintro _ ⟨s, n, rfl, hn⟩
    exact ⟨_, _, rfl, fun i j hij ↦ (hn i j hij).imp_left (fun hi ↦ hi.trans_le h)⟩
  have hcov : K ⊆ ⋃ N, V N := by
    rintro (_ | ⟨s, n⟩) _
    · exact mem_iUnion.mpr ⟨0, .inl (tip_mem_tailSet _)⟩
    refine mem_iUnion.mpr ⟨(s.getD 1 0) + 1, .inr ⟨s, n, rfl, ?_⟩⟩
    rintro i j rfl
    exact .inl (Nat.lt_succ_self _)
  obtain ⟨N, hn⟩ := hc.elim_directed_cover V hop hcov hmono.directed_le
  let i := max M N
  have hy := hn (hu (hf i))
  rw [show max M i = i from max_eq_right (le_max_left _ _)] at hy
  rcases hy with ht | hw
  · rw [node_mem_tailSet] at ht
    change (0 : ℤ) ≤ 2 * (2 * -(2 : ℤ) + 1) + 1 at ht
    omega
  exact lt_irrefl _ ((grandchild_mem.mp hw).resolve_left (not_lt.mpr (le_max_right _ _)))

end TopologyByExample.DyadicTree

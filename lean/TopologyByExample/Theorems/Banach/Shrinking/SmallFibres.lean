/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Banach.Shrinking.Density
public import TopologyByExample.Theorems.Banach.Shrinking.Disjoint
import TopologyByExample.Theorems.Banach.Frechet.Tolerance
import Mathlib.Analysis.Convex.Combination
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Approximating a continuous map by a map with locally small fibres

Let a metric domain have weight at most the density of an
infinite-dimensional real normed target. One extra real coordinate
suffices to approximate a given map horizontally while making
all inverse images of sufficiently small target neighborhoods
have small diameter, including at points off the range.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Cardinal Topology

namespace TopologyByExample.Banach

universe u

variable {X M : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X] [MetricSpace M]

omit [NormedSpace ℝ X] in
private theorem exists_approximation_cover {f : M → X} (hf : Continuous f)
    {r : X → ℝ} (hr : Continuous r) (hp : ∀ x, 0 < r x) {ε : ℝ} (hε : 0 < ε) :
    ∃ (ι : Type u) (W : ι → Set M) (V : ι → Set X), #ι ≤ Cardinals.weight M ∧
      (∀ i, IsOpen (W i)) ∧ Set.univ ⊆ ⋃ i, W i ∧
      (∀ i, ∀ m ∈ W i, ∀ n ∈ W i, dist m n < ε) ∧
      (∀ i, IsOpen (V i)) ∧ (∀ i, (V i).Nonempty) ∧
      ∀ i, ∀ m ∈ W i, V i ⊆ ball (f m) (3 * r (f m)) := by
  obtain ⟨B, hB, hcard⟩ := Cardinals.exists_basis_mk_le_weight M
  let D (x : M) := ball x (ε / 2) ∩
    {y | dist (f y) (f x) < r (f y)} ∩ {y | r (f x) < 2 * r (f y)}
  have hd (x : M) : D x ∈ 𝓝 x := by
    have ho : IsOpen (D x) := (isOpen_ball.inter
      (isOpen_lt (hf.dist continuous_const) (hr.comp hf))).inter
      (isOpen_lt continuous_const (continuous_const.mul (hr.comp hf)))
    exact ho.mem_nhds ⟨⟨mem_ball_self (half_pos hε), by simpa using hp (f x)⟩,
      show r (f x) < 2 * r (f x) by linarith [hp (f x)]⟩
  choose w hw hx hs using fun x ↦ hB.mem_nhds_iff.mp (hd x)
  choose a ha using fun i : range w ↦ i.property
  refine ⟨range w, Subtype.val, fun i ↦ ball (f (a i)) (r (f (a i))),
    (mk_le_mk_of_subset (range_subset_iff.mpr hw)).trans hcard,
    fun i ↦ hB.isOpen (ha i ▸ hw (a i)), fun x _ ↦ mem_iUnion.mpr
      ⟨⟨w x, mem_range_self _⟩, hx x⟩, ?_, fun _ ↦ isOpen_ball,
      fun i ↦ ⟨_, mem_ball_self (hp _)⟩, ?_⟩
  · intro i m hm n hn
    have h : i.val ⊆ D (a i) := ha i ▸ hs (a i)
    have hm' := mem_ball.mp (h hm).1.1
    have hn' := mem_ball.mp (h hn).1.1
    linarith [dist_triangle_right m n (a i)]
  · intro i m hm v hv
    have h : i.val ⊆ D (a i) := ha i ▸ hs (a i)
    have hm' : dist (f m) (f (a i)) < r (f m) := (h hm).1.2
    have hr' : r (f (a i)) < 2 * r (f m) := (h hm).2
    rw [mem_ball] at hv ⊢
    linarith [dist_triangle_right v (f m) (f (a i))]

/-- Horizontal approximation with one real parameter controlling the
diameters of inverse images of neighborhoods of every point. -/
theorem exists_small_fibres_approximation_real (hi : ¬ FiniteDimensional ℝ X)
    (hweight : Cardinals.weight M ≤ Cardinals.density X) {f : M → X} (hf : Continuous f)
    {U : Set (X × X)} (ho : IsOpen U) (hd : ∀ x, (x, x) ∈ U) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : M → X × ℝ, Continuous g ∧ (∀ m, (f m, (g m).1) ∈ U) ∧
      ∀ z, ∃ V ∈ 𝓝 z, ∀ m n, g m ∈ V → g n ∈ V → dist m n < ε := by
  obtain ⟨r, hr, hp, -, ht⟩ := Frechet.exists_tolerance ho hd
  obtain ⟨ι, W, V, hι, hw, hcov, hdiam, hv, hn, hsub⟩ :=
    exists_approximation_cover hf hr hp hε
  obtain ⟨o, w, hord⟩ := exists_ord_eq_type_lt ι
  obtain ⟨v, hv⟩ := exists_outside_predecessor_span hi hord (hι.trans hweight) hv hn
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ W hw hcov
  obtain ⟨L, hL, hb⟩ := exists_disjoint_support_bound ρ (v := v) (fun i ↦ (hv i).2)
  let g (m : M) := (∑ᶠ i, ρ i m • v i, L m)
  have hg : Continuous g := (ρ.continuous_finsum_smul (g := fun i _ ↦ v i)
    (fun _ _ _ ↦ continuousAt_const)).prodMk hL
  refine ⟨g, hg, fun m ↦ ?_, fun z ↦ ?_⟩
  · apply ht (f m) _ _ (by simpa using hp (f m))
    rw [dist_comm]
    apply (convex_ball (f m) _).finsum_mem (fun i ↦ ρ.nonneg i m) (ρ.sum_eq_one (mem_univ m))
    exact fun i h ↦ hsub i m (hρ i (subset_tsupport _ h)) (hv i).1
  · let S := {p : (X × ℝ) × (X × ℝ) | p.1.2 * p.2.2 * dist p.1.1 p.2.1 < 2}
    have hs : IsOpen S := isOpen_lt (by fun_prop) continuous_const
    obtain ⟨A, ha, B, hb', hAB⟩ := mem_nhds_prod_iff.mp
      (hs.mem_nhds (show (z, z) ∈ S by simp [S]))
    refine ⟨A ∩ B, Filter.inter_mem ha hb', fun m n hm hn ↦ ?_⟩
    have hlt := hAB (show (g m, g n) ∈ A ×ˢ B from ⟨hm.1, hn.2⟩)
    have hnd : ¬ Disjoint (ρ.finsupport m) (ρ.finsupport n) :=
      fun h ↦ (hb m n h).not_gt hlt
    obtain ⟨i, him, hin⟩ := Finset.not_disjoint_iff.mp hnd
    exact hdiam i m (hρ i (subset_tsupport _ ((ρ.mem_finsupport m).mp him))) n
      (hρ i (subset_tsupport _ ((ρ.mem_finsupport n).mp hin)))

/-- Horizontal approximation in the product with countably many real lines. -/
theorem exists_small_fibres_approximation (hi : ¬ FiniteDimensional ℝ X)
    (hweight : Cardinals.weight M ≤ Cardinals.density X) {f : M → X} (hf : Continuous f)
    {U : Set (X × X)} (ho : IsOpen U) (hd : ∀ x, (x, x) ∈ U) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : M → X × (ℕ → ℝ), Continuous g ∧ (∀ m, (f m, (g m).1) ∈ U) ∧
      ∀ z, ∃ V ∈ 𝓝 z, ∀ m n, g m ∈ V → g n ∈ V → dist m n < ε := by
  obtain ⟨g, hg, hu, hv⟩ := exists_small_fibres_approximation_real hi hweight hf ho hd hε
  refine ⟨fun m ↦ ((g m).1, fun _ ↦ (g m).2),
    hg.fst.prodMk (continuous_pi fun _ ↦ hg.snd), hu, fun z ↦ ?_⟩
  let p (z : X × (ℕ → ℝ)) := (z.1, z.2 0)
  have hp : Continuous p := by fun_prop
  obtain ⟨V, hV, hs⟩ := hv (p z)
  exact ⟨p ⁻¹' V, hp.continuousAt.preimage_mem_nhds hV, hs⟩

end TopologyByExample.Banach

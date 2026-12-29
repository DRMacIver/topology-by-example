/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SlowBranches.Rows
import all TopologyByExample.OpenProblems.Resolved.IntervalBranches.Chart

/-!
# Cluster points and oscillation of the isolated labels

A limit satisfies all the off-branch equations. At its on-branch nodes the
integer slots tend to infinity, so the splitting rows can prevent convergence
on any given infinite set of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting work directed by Deklan Webster.
-/

open Set Filter Topology Function TopologicalSpace

@[expose] public noncomputable section

namespace TopologyByExample.IntervalSplitting.Slow

open BinarySplitting (Code Rows numbers SplitsImage)

variable (D : Colouring)

/-- All cluster points of the sequence are branch readings. -/
theorem cluster {c : Cube} (hc : MapClusterPt c atTop (seed D)) : c ∈ range D.read := by
  obtain ⟨x, hx⟩ := Chart.decode c
  obtain ⟨u, hu, hlim⟩ := mapClusterPt_iff_ultrafilter.mp hc
  refine ⟨x, funext ?_⟩
  rintro ⟨i, s⟩
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    let t : Node := ⟨i, s⟩
    change D.read x t = c t
    by_cases hp : path x i = t
    · rw [← hp, D.along, hx]
    have hg : Tendsto (clipped (gap D t)) (u : Filter ℕ) (𝓝 (D.gap x t)) := by
      apply clipped_tendsto D (m := id) t hu
      intro j
      rw [show D.read x (ancestor t j) = c (ancestor t j) from
        ih j.val j.property (ancestor t j).2]
      exact tendsto_pi_nhds.mp hlim (ancestor t j)
    rw [D.read_off hp]
    apply tendsto_nhds_unique ((continuousAt_shape _ (D.gap_pos hp).ne').tendsto.comp hg)
    exact (tendsto_pi_nhds.mp hlim t).congr fun n ↦ seed_eq D n t

/-- The slots of a converging sequence are unbounded on its limiting path. -/
theorem slots_infinite {A : Set ℕ} (hA : A.Infinite) {x : Branch}
    (hx : Tendsto (seed D) (atTop ⊓ 𝓟 A) (𝓝 (D.read x))) (i : OmegaOne) :
    (slot D (path x i) '' A).Infinite := by
  let t := path x i
  have hlim := clipped_tendsto D (m := id) (x := x) t
    (show Tendsto id (atTop ⊓ 𝓟 A) atTop from inf_le_left)
    (fun j ↦ tendsto_pi_nhds.mp hx (ancestor t j))
  rw [show D.gap x t = 0 from D.gap_path x i] at hlim
  have hne : (atTop ⊓ 𝓟 A).NeBot := by
    rw [← Nat.cofinite_eq_atTop]
    exact frequently_iff_neBot.1 (frequently_cofinite_iff_infinite.2 hA)
  intro hf
  obtain ⟨b, hb⟩ := hf.bddAbove
  obtain ⟨n, hn, hn'⟩ := ((hlim.eventually
    (gt_mem_nhds (by positivity : (0 : ℝ) < 1 / ((b : ℝ) + 1)))).and
      (show ∀ᶠ n in atTop ⊓ 𝓟 A, n ∈ A from mem_inf_of_right (mem_principal_self _))).exists
  have hp := clipped_pos D t n
  have hin : (b : ℝ) + 1 < (clipped (gap D t) n)⁻¹ := by
    rw [lt_inv_comm₀ (by positivity) hp]
    rw [one_div] at hn
    exact hn
  have hle : ⌊(clipped (gap D t) n)⁻¹⌋₊ ≤ b := hb (mem_image_of_mem _ hn')
  linarith [Nat.lt_floor_add_one (clipped (gap D t) n)⁻¹,
    (show (⌊(clipped (gap D t) n)⁻¹⌋₊ : ℝ) ≤ b by exact_mod_cast hle)]
private theorem positions_image (t : Node) (A : Set ℕ) :
    numbers (positions D t) ((fun n ↦ {n}) '' A) = slot D t '' A := by
  ext k
  constructor
  · rintro ⟨_, ⟨a, ha, rfl⟩, b, hb⟩
    obtain ⟨h, hk⟩ := Prod.mk.inj hb
    have hba : b = a := singleton_injective h
    exact ⟨a, ha, hba ▸ hk⟩
  · rintro ⟨a, ha, rfl⟩
    exact ⟨{a}, ⟨a, ha, rfl⟩, a, rfl⟩

private theorem oscillate {A : Set ℕ} {x : Branch}
    (hA : A.Infinite) (hx : Tendsto (seed D) (atTop ⊓ 𝓟 A) (𝓝 (D.read x))) (i : OmegaOne)
    (ρ : ℕ → ℕ → Bool) (hlab : D.lab (path x i) = labOf ρ)
    (hs : ∀ m (σ : Fin m → Bool), SplitsImage (ρ m)
      (derived (positions D (path x i)) ρ m σ) ((fun n ↦ {n}) '' A)) : False := by
  let t := path x i
  obtain ⟨e, he⟩ := exists_ne (D.read x t)
  let ε := dist e (D.read x t) / 2
  have hε : 0 < ε := half_pos (dist_pos.mpr he)
  have ht := tendsto_pi_nhds.mp hx t
  obtain ⟨N, hN⟩ := eventually_atTop.1 (eventually_inf_principal.mp
    (Metric.tendsto_nhds.mp ht ε hε))
  have hinf : (numbers (positions D t) ((fun n ↦ {n}) '' A)).Infinite := by
    rw [positions_image]
    exact slots_infinite D hA hx i
  have hpl := plateaus_of_rows hs hinf e hε
  obtain ⟨k, ⟨hk, hk1, v, hv, h1, h2, h3⟩, hout⟩ :=
    hpl.exists_notMem_finite ((finite_Iio N).image (slot D t))
  rw [positions_image] at hk
  obtain ⟨n, hn, rfl⟩ := hk
  have hNn : N ≤ n := not_lt.mp fun h ↦ hout (mem_image_of_mem _ (mem_Iio.mpr h))
  have heq : seed D n t = v := by
    rw [seed_eq, show D.lab t = labOf ρ from hlab]
    apply shape_eq_of_plateau _ hk1 h1 h2 h3
    unfold slot
    rw [abs_lt]
    constructor <;> linarith [Nat.lt_floor_add_one (clipped (gap D t) n)⁻¹,
      Nat.floor_le (inv_nonneg.mpr (clipped_pos D t n).le)]
  have hne : dist (seed D n t) (D.read x t) < ε := hN n hNn hn
  rw [heq] at hne
  unfold ε at hv hne
  linarith [dist_triangle e v (D.read x t), dist_comm e v]

/-- Rows avoiding the second family of exceptions prevent convergent subsequences. -/
theorem no_limit (S : Rows) (hs : S.Splitting) (pool : (Node × ℕ × OmegaOne) ↪ Code)
    (r : Node → ℕ → OmegaOne)
    (hlab : ∀ t n, D.lab t n = labOf (fun m ↦ S.row (pool (t, m, r t m))) n)
    (hfresh : ∀ t m (σ : Fin m → Bool), pool (t, m, r t m) ∉
      S.bad (derived (positions D t) (fun k ↦ S.row (pool (t, k, r t k))) m σ))
    {A : Set ℕ} (hA : A.Infinite) (c : Cube) : ¬ Tendsto (seed D) (atTop ⊓ 𝓟 A) (𝓝 c) := by
  intro hc
  have hne : (atTop ⊓ 𝓟 A).NeBot := by
    rw [← Nat.cofinite_eq_atTop]
    exact frequently_iff_neBot.1 (frequently_cofinite_iff_infinite.2 hA)
  obtain ⟨x, rfl⟩ := cluster D (ClusterPt.mono hc.mapClusterPt (map_mono inf_le_left))
  let P : Set Code := (fun n ↦ {n}) '' A
  obtain ⟨L, hL, hP, hsp⟩ := hs P P (fun _ ↦ P) (fun _ ↦ (to_countable A).image _)
  have hsub : P ⊆ L := hP ∅ (by simp)
  have hsmall := (hL.preimage pool.injective).image fun a ↦ a.1.1
  obtain ⟨i, hi⟩ : ∃ i : OmegaOne, i ∉ (fun a ↦ a.1.1) '' (pool ⁻¹' L) := by
    by_contra! hall
    exact Set.not_countable_univ (hsmall.mono fun i _ ↦ hall i)
  let t := path x i
  apply oscillate D hA hc i _ (funext (hlab t))
  intro m σ
  have ho : pool (t, m, r t m) ∉ L := fun h ↦ hi ⟨(t, m, r t m), h, rfl⟩
  have hR : (positions D t).Countable := countable_range _
  have h := (hsp _ (countable_derived hR _ _ _) _ ho (hfresh t m σ)).1
  rw [inter_eq_self_of_subset_left hsub] at h
  exact h

end TopologyByExample.IntervalSplitting.Slow

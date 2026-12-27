/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LieAd

/-!
# Lifting one-parameter subgroups

Let `f` be a continuous open homomorphism between two groups with the local estimates. Every
one-parameter subgroup of the target is the image of a one-parameter subgroup. Shortest
representatives of the values at `1 / n` have length of order `1 / n`: otherwise a limit of their
powers would lie in the kernel and its roots in the kernel would shorten the representatives.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology
open TopologyByExample.OpenProblems.Solutions.TbeOp0322

namespace TopologyByExample.OpenProblems.Resolved.LieGroups

variable {G G' : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
  [Group G'] [TopologicalSpace G'] [IsTopologicalGroup G'] [T2Space G']
  {L : EscapeLength G} {L' : EscapeLength G'} {f : G →* G'}

omit [IsTopologicalGroup G] [T2Space G] [IsTopologicalGroup G'] in
/-- Shortest representatives of the values at `1 / n`. -/
theorem exists_shortest (D : Flat.Control L) (hf : Continuous f) (ho : IsOpenMap f)
    (X : OneParam G') : ∃ g : ℕ → G, Tendsto (fun n ↦ L (g n)) (hyperfilter ℕ : Filter ℕ) (𝓝 0) ∧
      ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), f (g n) = X (1 / n) ∧
        ∀ a, f a = 1 → L (g n) ≤ L (g n * a) := by
  classical
  have h1 (ε : ℝ) (hε : 0 < ε) : ∀ᶠ n : ℕ in (hyperfilter ℕ : Filter ℕ),
      ∃ h, f h = X (1 / n) ∧ L h < ε := by
    have h2 : f '' {x | L x < ε} ∈ 𝓝 (1 : G') := by
      rw [← map_one f]
      exact ho.image_mem_nhds ((isOpen_lt L.continuous continuous_const).mem_nhds
        (show L 1 < ε by rwa [L.one]))
    have h3 : Tendsto (fun n : ℕ ↦ X (1 / n)) (hyperfilter ℕ : Filter ℕ) (𝓝 1) := by
      rw [← X.map_zero]
      exact (X.continuous.tendsto 0).comp (tendsto_const_div 1)
    filter_upwards [h3.eventually h2] with n hn
    obtain ⟨h, h4, h5⟩ := hn
    exact ⟨h, h5, h4⟩
  let P (n : ℕ) (g : G) : Prop := f g = X (1 / n) ∧ ∀ a, f a = 1 → L g ≤ L (g * a)
  have h2 : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), ∃ g, P n g := by
    filter_upwards [h1 D.r D.rpos] with n hn
    obtain ⟨h, h3, h4⟩ := hn
    have hA : IsClosed {x | f x = X (1 / n)} := isClosed_eq hf continuous_const
    obtain ⟨y, ⟨hy, hyf⟩, hmin⟩ := (D.compact.inter_right hA).exists_isMinOn ⟨h, h4.le, h3⟩
      L.continuous.continuousOn
    refine ⟨y, hyf, fun a ha ↦ ?_⟩
    by_cases h5 : L (y * a) ≤ D.r
    · refine hmin ⟨h5, ?_⟩
      change f (y * a) = _
      rw [map_mul, ha, mul_one]
      exact hyf
    · exact le_trans hy (not_le.1 h5).le
  let g (n : ℕ) : G := if h : ∃ g, P n g then h.choose else 1
  have hg (n : ℕ) (h : ∃ g, P n g) : P n (g n) := by
    change P n (if h : ∃ g, P n g then h.choose else 1)
    rw [dite_eq_left h]
    exact h.choose_spec
  refine ⟨g, ?_, h2.mono hg⟩
  rw [Metric.tendsto_nhds]
  intro ε hε
  filter_upwards [h2, h1 ε hε] with n h3 h4
  obtain ⟨h5, h6⟩ := hg n h3
  obtain ⟨h, h7, h8⟩ := h4
  have h9 := h6 ((g n)⁻¹ * h) (by rw [map_mul, map_inv, h5, h7, inv_mul_cancel])
  rw [mul_inv_cancel_left] at h9
  rw [dist_zero_right, Real.norm_of_nonneg (L.nonneg _)]
  exact h9.trans_lt h8

omit [IsTopologicalGroup G] [T2Space G] in
theorem exists_ultralimit (D : Flat.Control L) {g : ℕ → G} {N : ℕ → ℕ}
    (hN : ∀ n, N n * L (g n) ≤ D.r) :
    ∃ b, Tendsto (fun n ↦ g n ^ N n) (hyperfilter ℕ : Filter ℕ) (𝓝 b) := by
  have h (n : ℕ) : g n ^ N n ∈ {x | L x ≤ D.r} := (length_pow L.one L.mul _ _).trans (hN n)
  obtain ⟨b, -, hb⟩ := D.compact.ultrafilter_le_nhds ((hyperfilter ℕ).map fun n ↦ g n ^ N n)
    (le_principal_iff.2 (Ultrafilter.mem_map.2 (univ_mem' h)))
  exact ⟨b, hb⟩

omit [IsTopologicalGroup G'] in
/-- The shortest representatives have length of order `1 / n`. -/
theorem shortest_bound (D : Flat.Control L) (hf : Continuous f) (X : OneParam G') {g : ℕ → G}
    (h0 : Tendsto (fun n ↦ L (g n)) (hyperfilter ℕ : Filter ℕ) (𝓝 0))
    (hg : ∀ᶠ n : ℕ in (hyperfilter ℕ : Filter ℕ), f (g n) = X (1 / n) ∧
      ∀ a, f a = 1 → L (g n) ≤ L (g n * a)) :
    ∃ c : ℝ, 0 < c ∧ ∀ᶠ n : ℕ in (hyperfilter ℕ : Filter ℕ), n * L (g n) ≤ c := by
  by_contra! hcon
  obtain ⟨m, δ, hδ, hδr, hm, hs⟩ := D.scale
  let N (n : ℕ) : ℕ := ⌊δ / L (g n)⌋₊
  have hN (n : ℕ) : N n * L (g n) ≤ δ := by
    by_cases hx : g n = 1
    · simpa only [hx, L.one, mul_zero] using hδ.le
    · exact (le_div_iff₀ (L.pos _ hx)).1 (Nat.floor_le (div_nonneg hδ.le (L.nonneg _)))
  have hNn : Tendsto (fun n ↦ (N n : ℝ) * (1 / n)) (hyperfilter ℕ : Filter ℕ) (𝓝 0) := by
    rw [Metric.tendsto_nhds]
    intro ε hε
    filter_upwards [hcon (δ / ε) (by positivity), eventually_ge 1] with n h1 hn
    have hn' : (0 : ℝ) < n := by exact_mod_cast hn
    have h2 : 0 < L (g n) := by
      by_contra h
      have h3 : L (g n) = 0 := le_antisymm (not_lt.1 h) (L.nonneg _)
      rw [h3, mul_zero] at h1
      exact absurd h1 (not_lt.2 (by positivity))
    rw [dist_zero_right, Real.norm_of_nonneg (by positivity)]
    rw [div_lt_iff₀ hε] at h1
    have h3 : N n * L (g n) < ε * n * L (g n) := (hN n).trans_lt (by linarith)
    have h4 := lt_of_mul_lt_mul_right h3 h2.le
    rwa [mul_one_div, div_lt_iff₀ hn']
  have hker {N' : ℕ → ℕ} (hN' : ∀ n, N' n ≤ N n) {b : G}
      (hb : Tendsto (fun n ↦ g n ^ N' n) (hyperfilter ℕ : Filter ℕ) (𝓝 b)) : f b = 1 := by
    have h1 : Tendsto (fun n : ℕ ↦ X (N' n * (1 / n))) (hyperfilter ℕ : Filter ℕ) (𝓝 1) := by
      rw [← X.map_zero]
      refine (X.continuous.tendsto 0).comp (squeeze_zero (fun n ↦ by positivity) (fun n ↦ ?_) hNn)
      have : (N' n : ℝ) ≤ N n := by exact_mod_cast hN' n
      gcongr
    refine tendsto_nhds_unique (((hf.tendsto b).comp hb).congr' ?_) h1
    filter_upwards [hg] with n hn
    rw [comp_apply, map_pow, hn.1, X.map_nat]
  obtain ⟨b, hb⟩ := exists_ultralimit D fun n ↦ (hN n).trans hδr
  have hroot (k : ℕ) (hk : 0 < k) : ∃ a, f a = 1 ∧ k * L a ≤ δ ∧ a ^ k = b := by
    have h1 (n : ℕ) : ((N n / k : ℕ) : ℝ) * L (g n) ≤ N n * L (g n) :=
      mul_le_mul_of_nonneg_right (Nat.cast_le.2 (Nat.div_le_self _ _)) (L.nonneg _)
    obtain ⟨a, ha⟩ := exists_ultralimit D (N := fun n ↦ N n / k)
      fun n ↦ (h1 n).trans ((hN n).trans hδr)
    refine ⟨a, hker (fun n ↦ Nat.div_le_self _ _) ha, ?_, ?_⟩
    · refine le_of_tendsto (((L.continuous.tendsto _).comp ha).const_mul (k : ℝ))
        (Eventually.of_forall fun n ↦ ?_)
      refine (mul_le_mul_of_nonneg_left (length_pow L.one L.mul _ _) (Nat.cast_nonneg _)).trans ?_
      rw [← mul_assoc, ← Nat.cast_mul]
      exact (mul_le_mul_of_nonneg_right (Nat.cast_le.2 (Nat.mul_div_le _ _))
        (L.nonneg _)).trans (hN n)
    · have h2 : Tendsto (fun n ↦ g n ^ (N n % k)) (hyperfilter ℕ : Filter ℕ) (𝓝 1) := by
        refine tendsto_one L (squeeze_zero (fun n ↦ L.nonneg _) (fun n ↦ ?_)
          (by simpa using h0.const_mul (k : ℝ)))
        exact (length_pow L.one L.mul _ _).trans (mul_le_mul_of_nonneg_right
          (Nat.cast_le.2 (Nat.mod_lt _ hk).le) (L.nonneg _))
      have h3 := (ha.pow k).mul h2
      rw [mul_one] at h3
      refine tendsto_nhds_unique (h3.congr fun n ↦ ?_) hb
      rw [← pow_mul, ← pow_add, mul_comm, Nat.div_add_mod]
  have hclose : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), L (g n ^ N n * b⁻¹) < δ * δ := by
    have h1 := (L.continuous.tendsto _).comp (hb.mul_const b⁻¹)
    rw [mul_inv_cancel, L.one] at h1
    exact h1.eventually (gt_mem_nhds (by positivity))
  obtain ⟨n, ⟨h1, h2⟩, h3, h4, h5⟩ := (hg.and (hclose.and ((h0.eventually
    (gt_mem_nhds (half_pos hδ))).and (hcon 1 one_pos)))).exists
  have hx : 0 < L (g n) := by
    by_contra h
    have h6 : L (g n) = 0 := le_antisymm (not_lt.1 h) (L.nonneg _)
    rw [h6, mul_zero] at h5
    exact absurd h5 (by norm_num)
  have hNpos : 0 < N n := Nat.floor_pos.2 ((one_le_div hx).2 (by linarith))
  have hl : δ / 2 ≤ N n * L (g n) := by
    have ht : δ < ((N n : ℝ) + 1) * L (g n) := (div_lt_iff₀ hx).1 (Nat.lt_floor_add_one _)
    linarith
  obtain ⟨a, ha, ha', heq⟩ := hroot (N n) hNpos
  exact (h2 a⁻¹ (by rw [map_inv, ha, inv_one])).not_gt (D.shorter hδr hm hs hNpos hl (hN n)
    (by rwa [L.inv]) (by rw [inv_pow, heq]; exact h3.le))

/-- One-parameter subgroups lift through continuous open homomorphisms. -/
theorem Lie.exists_lift {D : Flat.Control L} {D' : Flat.Control L'} (hf : Continuous f)
    (ho : IsOpenMap f) (X : Lie D') : ∃ Y : Lie D, Lie.map D D' hf Y = X := by
  classical
  obtain ⟨g, h0, hg⟩ := exists_shortest D hf ho X
  obtain ⟨c, hc, h1⟩ := shortest_bound D hf X h0 hg
  let x (n : ℕ) : G := if n * L (g n) ≤ c then g n else 1
  obtain ⟨Z, hZ, -⟩ := exists_limit D (x := x) hc fun n ↦ by
    by_cases h : n * L (g n) ≤ c
    · simpa only [x, ite_eq_left h] using h
    · simpa only [x, ite_eq_right h, L.one, mul_zero] using hc.le
  have key (t : ℝ) (ht : 0 ≤ t) : f (Z t) = X t := by
    refine tendsto_nhds_unique (((hf.tendsto _).comp (tendsto_nat hZ ht)).congr' ?_)
      (tendsto_param X ht)
    filter_upwards [hg, h1] with n h2 h3
    rw [comp_apply, map_pow]
    simp only [x, ite_eq_left h3, h2.1]
  refine ⟨Z, OneParam.ext' fun s ↦ ?_⟩
  change f (Z s) = X s
  rcases le_total 0 s with hs | hs
  · exact key s hs
  · have h2 := key (-s) (by linarith)
    rwa [Z.map_neg, OneParam.map_neg X, map_inv, inv_inj] at h2

end TopologyByExample.OpenProblems.Resolved.LieGroups

/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.LinkedCompact
import TopologyByExample.OpenProblems.Resolved.CCompact

/-!
# The product of the two `C`-compact sets is bounded

The product of the sets `A u true` and `A u false` of `LinkedCompact` is bounded in the product
of the two spaces. If a continuous function is unbounded on it, then it is unbounded on the pairs of
limits of the same row, or it takes large values at pairs of points in different rows; in either
case it is unbounded on a sequence that converges along an ultrafilter.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.LinkedRows

open FilterSpace QagtPartQ1

variable {u : Phi ⊕ Seq → Ultrafilter ℕ}

/-- A sequence of isolated points of the product at which the function is large contradicts
convergence along an ultrafilter. -/
private theorem no_limit (hu : Adm u) {l : Phi ⊕ Seq} {G : ℕ → ℝ} {c : ℝ}
    (h : Tendsto G (u l) (𝓝 c)) (hG : ∀ j : ℕ, (j : ℝ) - 2 ≤ |G j|) : False := by
  have hle : (u l : Filter ℕ) ≤ atTop := by
    rw [← Nat.cofinite_eq_atTop]
    exact hu.free _
  have h1 : Tendsto (fun j ↦ |G j|) (u l) atTop := by
    refine tendsto_atTop_mono hG (Tendsto.mono_left ?_ hle)
    exact tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop
  exact not_tendsto_nhds_of_tendsto_atTop h1 _ h.abs

/-- A continuous function is bounded on the pairs of limits of the same row. -/
private theorem bounded_diagonal (hu : Adm u) {g : Pts (fil u true) × Pts (fil u false) → ℝ}
    (hg : Continuous g)
    (h : ∀ m : ℕ, ∃ n > m, (m : ℝ) < |g (ptA u true (Sum.inl n), ptA u false (Sum.inl n))|) :
    False := by
  choose c hc hcg using h
  have h1 (n : ℕ) : ∃ j, ∀ p q, rho p = n → rho q = n → j ≤ nu p → j ≤ nu q →
      |g (pt _ p, pt _ q) - g (ptA u true (Sum.inl n), ptA u false (Sum.inl n))| < 1 := by
    have h2 : Tendsto (fun z : D × D ↦ g (pt (fil u true) z.1, pt (fil u false) z.2))
        (fil u true (Sum.inl n) ×ˢ fil u false (Sum.inl n))
        (𝓝 (g (ptA u true (Sum.inl n), ptA u false (Sum.inl n)))) := by
      have h0 := (tendsto_pt (ptA u true (Sum.inl n))).prodMap
        (tendsto_pt (ptA u false (Sum.inl n)))
      rw [← nhds_prod_eq] at h0
      exact (hg.tendsto _).comp h0
    obtain ⟨S, hS, T, hT, hST⟩ := mem_prod_iff.mp (Metric.tendsto_nhds.mp h2 1 one_pos)
    obtain ⟨i, hi⟩ := mem_fil_inl.mp hS
    obtain ⟨j, hj⟩ := mem_fil_inl.mp hT
    refine ⟨max i j, fun p q hp hq hp' hq' ↦ ?_⟩
    exact hST (mk_mem_prod (hi p hp ((le_max_left _ _).trans hp'))
      (hj q hq ((le_max_right _ _).trans hq')))
  choose j hj using h1
  obtain ⟨s, hs⟩ : ∃ s : ℕ → ℕ, ∀ k, s (k + 1) = c (max (s k) (j (s k))) :=
    ⟨fun k ↦ Nat.rec 0 (fun _ i ↦ c (max i (j i))) k, fun _ ↦ rfl⟩
  have hs1 (k : ℕ) : max (s k) (j (s k)) < s (k + 1) := by
    rw [hs]
    exact hc _
  have hmono : StrictMono s := strictMono_nat_of_lt_succ fun k ↦ (le_max_left _ _).trans_lt (hs1 k)
  let S : Seq := ⟨fun k ↦ s (k + 1), fun i j h ↦ hmono (by omega)⟩
  have hlim : Tendsto (fun k ↦ g (pt _ (Sum.inl (S, k)), pt _ (Sum.inl (S, k)))) (u (Sum.inr S))
      (𝓝 (g (lim (fil u true) (Sum.inr (Sum.inr S)), lim (fil u false) (Sum.inr (Sum.inr S))))) :=
    (hg.tendsto _).comp
      ((tendsto_map'_iff.mp (tendsto_pt (lim (fil u true) (Sum.inr (Sum.inr S))))).prodMk_nhds
        (tendsto_map'_iff.mp (tendsto_pt (lim (fil u false) (Sum.inr (Sum.inr S))))))
  refine no_limit hu hlim fun k ↦ ?_
  have h2 := hj (s (k + 1)) (Sum.inl (S, k)) (Sum.inl (S, k)) rfl rfl
    ((le_max_right _ _).trans (hs1 (k + 1)).le) ((le_max_right _ _).trans (hs1 (k + 1)).le)
  have h3 := hcg (max (s k) (j (s k)))
  rw [← hs] at h3
  have h4 : (k : ℝ) ≤ (max (s k) (j (s k)) : ℕ) :=
    Nat.cast_le.mpr ((hmono.le_apply).trans (le_max_left _ _))
  have h5 := abs_sub_abs_le_abs_sub (g (ptA u true (Sum.inl (s (k + 1))),
    ptA u false (Sum.inl (s (k + 1))))) (g (pt _ (Sum.inl (S, k)), pt _ (Sum.inl (S, k))))
  rw [abs_sub_comm] at h5
  linarith

/-- A continuous function is not large at pairs of points that are not limits of the same row. -/
private theorem bounded_off_diagonal (hu : Adm u)
    {g : Pts (fil u true) × Pts (fil u false) → ℝ} (hg : Continuous g)
    (h : ∀ m : ℕ, ∃ a a' : ℕ ⊕ Phi, (∀ n ≤ m, a ≠ Sum.inl n) ∧ (∀ n ≤ m, a' ≠ Sum.inl n) ∧
      (¬ ∃ n, a = Sum.inl n ∧ a' = Sum.inl n) ∧ (m : ℝ) < |g (ptA u true a, ptA u false a')|) :
    False := by
  have step (m : ℕ) : ∃ z z' : ℕ × ℕ, m < z.2 ∧ m < z'.2 ∧ z.2 ≠ z'.2 ∧
      (m : ℝ) - 1 < |g (pz u true z, pz u false z')| := by
    obtain ⟨a, a', ha, ha', haa, hm⟩ := h m
    have := nz_neBot (u := u) true a
    have := nz_neBot (u := u) false a'
    have h2 : Tendsto (fun z : (ℕ × ℕ) × (ℕ × ℕ) ↦ g (pz u true z.1, pz u false z.2))
        (nz u true a ×ˢ nz u false a') (𝓝 (g (ptA u true a, ptA u false a'))) := by
      have h0 := (tendsto_nz (u := u) true a).prodMap (tendsto_nz (u := u) false a')
      rw [← nhds_prod_eq] at h0
      exact (hg.tendsto _).comp h0
    obtain ⟨⟨z, z'⟩, ⟨h3, h4⟩, h5, h6⟩ := ((h2.abs.eventually (lt_mem_nhds
      (show (m : ℝ) - 1 < _ by linarith))).and (hu.eventually_ne haa)).and
        ((hu.eventually_row true ha).prod_mk (hu.eventually_row false ha')) |>.exists
    exact ⟨z, z', h5, h6, h4, h3⟩
  choose Z Z' hZ hZ' hne hbig using step
  obtain ⟨m, hm⟩ : ∃ m : ℕ → ℕ, ∀ j, m (j + 1) = max (Z (m j)).2 (Z' (m j)).2 :=
    ⟨fun j ↦ Nat.rec 0 (fun _ i ↦ max (Z i).2 (Z' i).2) j, fun _ ↦ rfl⟩
  have h1 (j : ℕ) : (Z (m j)).2 ≤ m (j + 1) := (le_max_left _ _).trans_eq (hm j).symm
  have h2 (j : ℕ) : (Z' (m j)).2 ≤ m (j + 1) := (le_max_right _ _).trans_eq (hm j).symm
  have hmono : StrictMono m := strictMono_nat_of_lt_succ fun j ↦ (hZ _).trans_le (h1 j)
  let φ : Phi := ⟨fun c j ↦ if c = true then Z (m j) else Z' (m j), fun c ↦ by
      cases c
      · exact strictMono_nat_of_lt_succ fun j ↦ (h2 j).trans_lt (hZ' _)
      · exact strictMono_nat_of_lt_succ fun j ↦ (h1 j).trans_lt (hZ _), by
      refine Set.disjoint_left.mpr ?_
      rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
      have hj : (Z' (m j)).2 = (Z (m i)).2 := hj
      have h3 := hZ (m i)
      have h4 := hZ' (m j)
      have h5 := h1 i
      have h6 := h2 j
      rcases lt_trichotomy i j with h | h | h
      · have := hmono.monotone (show i + 1 ≤ j from h)
        omega
      · subst h
        exact hne _ hj.symm
      · have := hmono.monotone (show j + 1 ≤ i from h)
        omega⟩
  have hlim : Tendsto (fun j ↦ g (pz u true (φ.val true j), pz u false (φ.val false j)))
      (u (Sum.inl φ)) (𝓝 (g (ptA u true (Sum.inr φ), ptA u false (Sum.inr φ)))) :=
    (hg.tendsto _).comp ((tendsto_phi_pt true φ).prodMk_nhds (tendsto_phi_pt false φ))
  refine no_limit hu hlim fun j ↦ ?_
  have h3 : (m j : ℝ) - 1 < |g (pz u true (φ.val true j), pz u false (φ.val false j))| :=
    hbig (m j)
  have h4 : (j : ℝ) ≤ m j := Nat.cast_le.mpr hmono.le_apply
  linarith

/-- The product of the two sets is bounded in the product of the spaces. -/
public theorem Adm.isBounded_prod (hu : Adm u) : IsBoundedSubset (A u true ×ˢ A u false) := by
  intro g
  by_contra! hcon
  have hc1 (n : ℕ) : ∃ M : ℕ, ∀ a, |g (ptA u true (Sum.inl n), ptA u false a)| ≤ M := by
    obtain ⟨M, hM⟩ := CCompact.exists_bound (hu.isCCompact false)
      (g := fun y ↦ g (ptA u true (Sum.inl n), y)) (by fun_prop)
    exact ⟨M, fun a ↦ hM _ ⟨a, rfl⟩⟩
  have hc2 (n : ℕ) : ∃ M : ℕ, ∀ a, |g (ptA u true a, ptA u false (Sum.inl n))| ≤ M := by
    obtain ⟨M, hM⟩ := CCompact.exists_bound (hu.isCCompact true)
      (g := fun x ↦ g (x, ptA u false (Sum.inl n))) (by fun_prop)
    exact ⟨M, fun a ↦ hM _ ⟨a, rfl⟩⟩
  choose M₁ hM₁ using hc1
  choose M₂ hM₂ using hc2
  have h (m : ℕ) : ∃ a a' : ℕ ⊕ Phi, (∀ n ≤ m, a ≠ Sum.inl n) ∧ (∀ n ≤ m, a' ≠ Sum.inl n) ∧
      (m : ℝ) < |g (ptA u true a, ptA u false a')| := by
    obtain ⟨B, hB⟩ := ((finite_Iic m).image fun n ↦ max (M₁ n) (M₂ n)).bddAbove
    obtain ⟨⟨_, _⟩, ⟨⟨a, rfl⟩, ⟨a', rfl⟩⟩, ha⟩ := hcon (max m B : ℕ)
    refine ⟨a, a', ?_, ?_, (Nat.cast_le.mpr (le_max_left m B)).trans_lt ha⟩
    · rintro n hn rfl
      have h1 : M₁ n ≤ max m B :=
        (le_max_left _ _).trans ((hB ⟨n, hn, rfl⟩).trans (le_max_right _ _))
      exact absurd ((hM₁ n a').trans (Nat.cast_le.mpr h1)) (not_le.mpr ha)
    · rintro n hn rfl
      have h1 : M₂ n ≤ max m B :=
        (le_max_right _ _).trans ((hB ⟨n, hn, rfl⟩).trans (le_max_right _ _))
      exact absurd ((hM₂ n a).trans (Nat.cast_le.mpr h1)) (not_le.mpr ha)
  by_cases hd : ∀ m : ℕ, ∃ n > m,
      (m : ℝ) < |g (ptA u true (Sum.inl n), ptA u false (Sum.inl n))|
  · exact bounded_diagonal hu g.continuous hd
  · push Not at hd
    obtain ⟨m₀, hm₀⟩ := hd
    refine bounded_off_diagonal hu g.continuous fun m ↦ ?_
    obtain ⟨a, a', h1, h2, h3⟩ := h (max m m₀)
    refine ⟨a, a', fun n hn ↦ h1 n (hn.trans (le_max_left _ _)),
      fun n hn ↦ h2 n (hn.trans (le_max_left _ _)), ?_,
      (Nat.cast_le.mpr (le_max_left _ _)).trans_lt h3⟩
    rintro ⟨n, rfl, rfl⟩
    have h4 : m₀ < n := by
      by_contra hle
      exact h1 n ((not_lt.mp hle).trans (le_max_right _ _)) rfl
    exact absurd ((Nat.cast_le.mpr (le_max_right m m₀)).trans_lt h3) (not_lt.mpr (hm₀ n h4))

end TopologyByExample.OpenProblems.Resolved.LinkedRows

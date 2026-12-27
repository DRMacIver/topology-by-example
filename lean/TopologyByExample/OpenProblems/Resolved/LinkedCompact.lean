/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.LinkedRows
public import TopologyByExample.OpenProblems.QagtPartQ1
import Mathlib.Topology.Sequences

/-!
# `C`-compact sets with a bounded product in the spaces of linked rows

In the space given by the filters `fil u b`, let `A u b` be the set of the limits of rows and of the
limits belonging to pairs of sequences of pairs of numbers. This set is `C`-compact, and the product
of the sets for the two values of `b` is bounded.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.LinkedRows

open FilterSpace QagtPartQ1

/-- A set of real numbers is compact if every sequence in it converges to a point of the set along
some filter finer than the filter at infinity. -/
theorem isCompact_of_limits {S : Set ℝ} (h : ∀ y : ℕ → ℝ, (∀ k, y k ∈ S) →
    ∃ c ∈ S, ∃ L : Filter ℕ, NeBot L ∧ L ≤ atTop ∧ Tendsto y L (𝓝 c)) : IsCompact S := by
  refine IsSeqCompact.isCompact fun y hy ↦ ?_
  obtain ⟨c, hc, L, hL, hLe, hlim⟩ := h y hy
  have h1 : MapClusterPt c atTop y := hlim.mapClusterPt.mono hLe
  obtain ⟨φ, hφ, hφl⟩ := h1.tendsto_subseq
  exact ⟨c, hc, φ, hφ, hφl⟩

variable {u : Phi ⊕ Seq → Ultrafilter ℕ}

/-- The limits of rows, and the limits belonging to pairs of sequences. -/
def ptA (u : Phi ⊕ Seq → Ultrafilter ℕ) (b : Bool) : ℕ ⊕ Phi → Pts (fil u b)
  | Sum.inl n => lim (fil u b) (Sum.inl n)
  | Sum.inr φ => lim (fil u b) (Sum.inr (Sum.inl φ))

/-- The set of these points. -/
def A (u : Phi ⊕ Seq → Ultrafilter ℕ) (b : Bool) : Set (Pts (fil u b)) := range (ptA u b)

/-- A filter on the set of pairs of numbers that tends to a point of the set. -/
def nz (u : Phi ⊕ Seq → Ultrafilter ℕ) (b : Bool) : ℕ ⊕ Phi → Filter (ℕ × ℕ)
  | Sum.inl n => map (fun i ↦ (i, n)) atTop
  | Sum.inr φ => map (φ.val b) (u (Sum.inl φ))

theorem nz_neBot (b : Bool) (a : ℕ ⊕ Phi) : NeBot (nz u b a) := by
  rcases a with n | φ
  · exact map_neBot
  · exact map_neBot

/-- The isolated point given by a pair of numbers. -/
def pz (u : Phi ⊕ Seq → Ultrafilter ℕ) (b : Bool) (z : ℕ × ℕ) : Pts (fil u b) :=
  pt (fil u b) (Sum.inr z)

theorem tendsto_nz (b : Bool) (a : ℕ ⊕ Phi) : Tendsto (pz u b) (nz u b a) (𝓝 (ptA u b a)) := by
  rcases a with n | φ
  · exact tendsto_map'_iff.mpr ((tendsto_pt (ptA u b (Sum.inl n))).comp (tendsto_inr (u := u) b n))
  · exact tendsto_map'_iff.mpr ((tendsto_pt (ptA u b (Sum.inr φ))).comp
      (tendsto_map (f := sq b (Sum.inl φ))))

theorem tendsto_phi_pt (b : Bool) (φ : Phi) :
    Tendsto (fun k ↦ pz u b (φ.val b k)) (u (Sum.inl φ)) (𝓝 (ptA u b (Sum.inr φ))) :=
  tendsto_map'_iff.mp (tendsto_nz b (Sum.inr φ))

/-- The rows of the pairs approaching a point are large if the point is not the limit of one of the
first rows. -/
theorem Adm.eventually_row (hu : Adm u) (b : Bool) {m : ℕ} {a : ℕ ⊕ Phi}
    (ha : ∀ n ≤ m, a ≠ Sum.inl n) : ∀ᶠ z in nz u b a, m < z.2 := by
  rcases a with n | φ
  · refine eventually_map.mpr (Eventually.of_forall fun i ↦ ?_)
    by_contra h
    exact ha n (not_lt.mp h) rfl
  · exact ((tendsto_map'_iff.mp (hu.tendsto_rho b (Sum.inl φ))).eventually_gt_atTop m)

/-- The rows of the pairs approaching two points are different unless the points are limits of the
same row. -/
theorem Adm.eventually_ne (hu : Adm u) {a a' : ℕ ⊕ Phi}
    (h : ¬ ∃ n, a = Sum.inl n ∧ a' = Sum.inl n) :
    ∀ᶠ z in nz u true a ×ˢ nz u false a', z.1.2 ≠ z.2.2 := by
  rcases a with n | φ <;> rcases a' with m | φ'
  · have hnm : n ≠ m := fun h' ↦ h ⟨n, rfl, by rw [h']⟩
    have h1 : ∀ᶠ z in nz u true (Sum.inl n), z.2 = n :=
      eventually_map.mpr (Eventually.of_forall fun i ↦ rfl)
    have h2 : ∀ᶠ z in nz u false (Sum.inl m), z.2 = m :=
      eventually_map.mpr (Eventually.of_forall fun i ↦ rfl)
    filter_upwards [h1.prod_mk h2] with z hz
    rw [hz.1, hz.2]
    exact hnm
  · have h1 : ∀ᶠ z in nz u true (Sum.inl n), z.2 = n :=
      eventually_map.mpr (Eventually.of_forall fun i ↦ rfl)
    have h2 := hu.eventually_row false (m := n) (a := Sum.inr φ') (by simp)
    filter_upwards [h1.prod_mk h2] with z hz
    have := hz.1
    have := hz.2
    omega
  · have h1 : ∀ᶠ z in nz u false (Sum.inl m), z.2 = m :=
      eventually_map.mpr (Eventually.of_forall fun i ↦ rfl)
    have h2 := hu.eventually_row true (m := m) (a := Sum.inr φ) (by simp)
    filter_upwards [h2.prod_mk h1] with z hz
    have := hz.1
    have := hz.2
    omega
  · have hne : (u (Sum.inl φ)).map (rho ∘ sq true (Sum.inl φ)) ≠
        (u (Sum.inl φ')).map (rho ∘ sq false (Sum.inl φ')) := by
      by_cases h' : φ = φ'
      · subst h'
        exact hu.sep' φ true false (by simp)
      · exact hu.sep _ _ true false (by simpa using h')
    obtain ⟨Q, hQ, hQ'⟩ := exists_rows hne
    have h1 : ∀ᶠ z in nz u true (Sum.inr φ), z.2 ∈ Q := hQ
    have h2 : ∀ᶠ z in nz u false (Sum.inr φ'), z.2 ∉ Q := hQ'
    filter_upwards [h1.prod_mk h2] with z hz h
    exact hz.2 (h ▸ hz.1)

/-- The values of a continuous function at a sequence of points of the set converge to a value of
the function on the set along some filter. -/
theorem Adm.exists_limit (hu : Adm u) (b : Bool) {g : Pts (fil u b) → ℝ} (hg : Continuous g)
    (s : ℕ → ℕ ⊕ Phi) : ∃ a, ∃ L : Filter ℕ, NeBot L ∧ L ≤ atTop ∧
      Tendsto (fun k ↦ g (ptA u b (s k))) L (𝓝 (g (ptA u b a))) := by
  by_cases h : ∃ n, ∃ᶠ k in atTop, s k = Sum.inl n
  · obtain ⟨n, hn⟩ := h
    refine ⟨Sum.inl n, atTop ⊓ 𝓟 {k | s k = Sum.inl n}, frequently_mem_iff_neBot.mp hn,
      inf_le_left, tendsto_nhds_of_eventually_eq (mem_inf_principal.mpr ?_)⟩
    exact Eventually.of_forall fun k (hk : s k = Sum.inl n) ↦ by
      change g (ptA u b (s k)) = _
      rw [hk]
  push Not at h
  have step (m : ℕ) : ∃ k z, m < k ∧ m < z.2 ∧
      |g (pz u b z) - g (ptA u b (s k))| < 1 / ((m : ℝ) + 1) := by
    have h1 : ∀ᶠ k in atTop, ∀ n ∈ Iic m, s k ≠ Sum.inl n :=
      (eventually_all_finite (finite_Iic m)).mpr fun n _ ↦ h n
    obtain ⟨k, hk, hmk⟩ := (h1.and (eventually_gt_atTop m)).exists
    have := nz_neBot (u := u) b (s k)
    have h2 := Metric.tendsto_nhds.mp ((hg.tendsto _).comp (tendsto_nz (u := u) b (s k)))
      (1 / ((m : ℝ) + 1)) (by positivity)
    obtain ⟨z, hz, hz'⟩ := (h2.and (hu.eventually_row b hk)).exists
    exact ⟨k, z, hmk, hz', hz⟩
  choose K Z hK hZ hKZ using step
  obtain ⟨m, hm⟩ : ∃ m : ℕ → ℕ, ∀ j, m (j + 1) = max (K (m j)) (Z (m j)).2 :=
    ⟨fun j ↦ Nat.rec 0 (fun _ i ↦ max (K i) (Z i).2) j, fun _ ↦ rfl⟩
  have hmono : StrictMono m := strictMono_nat_of_lt_succ fun j ↦ by
    rw [hm]
    exact lt_max_of_lt_left (hK _)
  have hrow : StrictMono fun j ↦ (Z (m j)).2 := strictMono_nat_of_lt_succ fun j ↦
    (((le_max_right _ _).trans_eq (hm j).symm).trans_lt (hZ _))
  let φ : Phi := ⟨fun c j ↦ if c = b then Z (m (2 * j)) else Z (m (2 * j + 1)), fun c ↦ by
      by_cases hc : c = b
      · simp only [hc, ite_true]
        exact fun i j hij ↦ hrow (by omega)
      · simp only [hc, ite_false]
        exact fun i j hij ↦ hrow (by omega), by
      have key (i j : ℕ) : (Z (m (2 * i))).2 ≠ (Z (m (2 * j + 1))).2 := fun h ↦ by
        have := hrow.injective h
        omega
      refine Set.disjoint_left.mpr ?_
      rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
      cases b
      · exact key j i (by simpa using hj)
      · exact key i j (by simpa using hj.symm)⟩
  have hφ (j : ℕ) : φ.val b j = Z (m (2 * j)) := ite_eq_left rfl
  have hle : (u (Sum.inl φ) : Filter ℕ) ≤ atTop := by
    rw [← Nat.cofinite_eq_atTop]
    exact hu.free _
  have hm2 : Tendsto (fun j ↦ m (2 * j)) (u (Sum.inl φ)) atTop :=
    (hmono.comp (strictMono_mul_left_of_pos two_pos)).tendsto_atTop.mono_left hle
  refine ⟨Sum.inr φ, map (fun j ↦ K (m (2 * j))) (u (Sum.inl φ)), map_neBot, ?_, ?_⟩
  · exact tendsto_atTop_mono (fun j ↦ (hK _).le) hm2
  · refine tendsto_map'_iff.mpr ?_
    have h1 := (hg.tendsto _).comp (tendsto_phi_pt (u := u) b φ)
    have h2 : Tendsto (fun j ↦ g (pz u b (φ.val b j)) - g (ptA u b (s (K (m (2 * j))))))
        (u (Sum.inl φ)) (𝓝 0) := by
      refine squeeze_zero_norm (fun j ↦ ?_) (tendsto_one_div_add_atTop_nhds_zero_nat.comp hm2)
      rw [hφ]
      exact (hKZ _).le
    have h3 := h1.sub h2
    simp only [Function.comp_def, sub_sub_cancel, sub_zero] at h3
    exact h3

/-- The set is `C`-compact. -/
theorem Adm.isCCompact (hu : Adm u) (b : Bool) : IsCCompactSubset (A u b) := by
  intro g
  refine isCompact_of_limits fun y hy ↦ ?_
  have h1 (k : ℕ) : ∃ a, g (ptA u b a) = y k := by
    obtain ⟨_, ⟨a, rfl⟩, h⟩ := hy k
    exact ⟨a, h⟩
  choose s hs using h1
  obtain ⟨a, L, hL, hLe, hlim⟩ := hu.exists_limit b g.continuous s
  refine ⟨_, ⟨_, ⟨a, rfl⟩, rfl⟩, L, hL, hLe, ?_⟩
  simpa only [hs] using hlim

end TopologyByExample.OpenProblems.Resolved.LinkedRows

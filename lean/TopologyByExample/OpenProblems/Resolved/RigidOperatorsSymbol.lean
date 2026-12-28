/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RigidOperatorsModel

/-!
# Operators induced on two columns of null sequences

We adapt the multipliers of Koszmider (Studia Math. 212, 2012) to the branch
evaluations of a Koszmider–Laustsen family.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open scoped BoundedContinuousFunction ZeroAtInfty

namespace TopologyByExample.OpenProblems.Resolved.Koszmider

variable {D A E : Type} [TopologicalSpace D] [CompactSpace D]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A patch equal to one on one branch and zero on all other marked points. -/
structure Patch (m : Marking D A) (a : A) where
  /-- The continuous patch function. -/
  w : C(D, ℝ)
  /-- Bound on its norm. -/
  le : ‖w‖ ≤ 1
  /-- It vanishes at the base. -/
  base : w m.base = 0
  /-- Its value at its own branch. -/
  one : w (m.pt a) = 1
  /-- Its value at other branches. -/
  off : ∀ b, b ≠ a → w (m.pt b) = 0

/-- The properties needed from the base compactum. -/
structure Rich (m : Marking D A) : Prop where
  /-- Each color occurs off any countable exceptional set. -/
  fresh : ∀ s : Set A, s.Countable → ∀ c, ∃ a ∉ s, m.color a = c
  /-- Operators have a scalar action at almost all branches. -/
  scalar : ∀ T : C(D, ℝ) →L[ℝ] C(D, ℝ), ∃ (c : ℝ) (s : Set A), s.Countable ∧
    ∀ a ∉ s, ∀ x, m.q a (T x) = c * m.q a x
  /-- Individual patches exist. -/
  patch : ∀ a, Nonempty (Patch m a)
  /-- Disjoint patches can be selected away from a countable set. -/
  many : ∀ s : Set A, s.Countable → ∃ (a : ℕ → A) (w : ∀ j, Patch m (a j)),
    (∀ j, a j ∉ s) ∧ (∀ j k x, (w j).w x ≠ 0 → (w k).w x ≠ 0 → j = k) ∧
    ∀ x, Tendsto (fun j ↦ m.q (a j) x) atTop (𝓝 0)

/-- A realization of the prescribed branch differences. -/
structure System (m : Marking D A) (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E]
    extends Rows E (Row D) (Option A) where
  /-- The differences are precisely those specified by the marking. -/
  test : ∀ i x, gap i x = m.diff i x

namespace System

variable {m : Marking D A} (p : System m E)

/-- Apply the centered branch evaluation in each column. -/
def read (a : A) (n : ℕ) : E →L[ℝ] ℝ × ℝ := ((m.q a).prodMap (m.q a)).comp (p.row n)

/-- Pair of scalar values at a row. -/
def val (v : Pair) (n : ℕ) : ℝ × ℝ := (v.1 n, v.2 n)

/-- Functions with row norms tending to zero. -/
def Vanish (x : E) : Prop := Tendsto (fun n ↦ p.row n x) atTop (𝓝 0)

/-- At a test point the discrepancy vanishes. -/
theorem test_null (i : Option A) (x : E) :
    Tendsto (fun n ↦ m.diff i (p.row n x)) atTop (𝓝 0) := by
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  filter_upwards [p.null x ε hε] with n hn
  rw [Real.dist_0_eq_abs, ← p.test]
  exact hn i

/-- Any row-wise null sequence defines an operator if its rows are uniformly bounded. -/
theorem lift_null {B : Type} [NormedAddCommGroup B] [NormedSpace ℝ B] (u : ℕ → B →ₗ[ℝ] Row D)
    (hu : ∀ b n, ‖u n b‖ ≤ ‖b‖) (ht : ∀ b, Tendsto (fun n ↦ u n b) atTop (𝓝 0)) :
    ∃ T : B →L[ℝ] E, ∀ b n, p.row n (T b) = u n b := by
  apply p.toRows.lift u 1 zero_le_one (by simpa using hu)
  intro b ε hε
  filter_upwards [(ht b).norm.eventually_lt_const
    (show ‖(0 : Row D)‖ < ε / 2 by simpa using half_pos hε)] with n hn i
  rw [p.test]
  exact lt_of_le_of_lt (abs_sub _ _) (by
    linarith [cell_le (m.left i) (u n b), cell_le (m.right i) (u n b)] :
      |atCell (m.left i) (u n b)| + |atCell (m.right i) (u n b)| < ε)

/-- Insert a single row. -/
theorem insert_row (j : ℕ) : ∃ J : Row D →L[ℝ] E,
    ∀ b n, p.row n (J b) = if n = j then b else 0 := by
  let u (n : ℕ) : Row D →ₗ[ℝ] Row D := if n = j then LinearMap.id else 0
  obtain ⟨J, hJ⟩ := p.lift_null u (fun b n ↦ by by_cases h : n = j <;> simp [u, h])
    fun b ↦ tendsto_const_nhds.congr' ((eventually_gt_atTop j).mono fun n hn ↦ by
      simp [u, hn.ne'])
  exact ⟨J, fun b n ↦ by by_cases h : n = j <;> simp [hJ, u, h]⟩

/-- On row-wise null inputs the output evaluations depend just on the input evaluations. -/
theorem compare (hm : Rich m) (S : E →L[ℝ] E) :
    ∃ s : Set A, s.Countable ∧ ∀ a ∉ s, ∀ b ∉ s, ∀ x y, p.Vanish x → p.Vanish y →
      (∀ n, p.read a n x = p.read b n y) → ∀ n, p.read a n (S x) = p.read b n (S y) := by
  choose J hJ using p.insert_row
  let f := ContinuousLinearMap.fst ℝ C(D, ℝ) C(D, ℝ)
  let g := ContinuousLinearMap.snd ℝ C(D, ℝ) C(D, ℝ)
  let i := ContinuousLinearMap.inl ℝ C(D, ℝ) C(D, ℝ)
  let j := ContinuousLinearMap.inr ℝ C(D, ℝ) C(D, ℝ)
  let M (n k : ℕ) := p.row n ∘L S ∘L J k
  have aux (n k : ℕ) : ∃ s : Set A, s.Countable ∧ ∀ a ∉ s, ∀ b ∉ s, ∀ x y : Row D,
      (m.q a).prodMap (m.q a) x = (m.q b).prodMap (m.q b) y →
      (m.q a).prodMap (m.q a) (M n k x) = (m.q b).prodMap (m.q b) (M n k y) := by
    obtain ⟨_, s, hs, h1⟩ := hm.scalar (f ∘L M n k ∘L i)
    obtain ⟨_, t, ht, h2⟩ := hm.scalar (f ∘L M n k ∘L j)
    obtain ⟨_, u, hu, h3⟩ := hm.scalar (g ∘L M n k ∘L i)
    obtain ⟨_, v, hv, h4⟩ := hm.scalar (g ∘L M n k ∘L j)
    refine ⟨(s ∪ t) ∪ (u ∪ v), (hs.union ht).union (hu.union hv), fun a ha b hb x y h ↦ ?_⟩
    simp only [mem_union, not_or] at ha hb
    have hx : m.q a x.1 = m.q b y.1 := congrArg Prod.fst h
    have hy : m.q a x.2 = m.q b y.2 := congrArg Prod.snd h
    have add (z : Row D) : M n k z = M n k (i z.1) + M n k (j z.2) := by
      rw [← map_add]
      simp [i, j]
    rw [add x, add y, map_add, map_add]
    apply Prod.ext
    · change m.q a ((f ∘L M n k ∘L i) x.1) + m.q a ((f ∘L M n k ∘L j) x.2) =
        m.q b ((f ∘L M n k ∘L i) y.1) + m.q b ((f ∘L M n k ∘L j) y.2)
      rw [h1 a ha.1.1, h1 b hb.1.1, h2 a ha.1.2, h2 b hb.1.2, hx, hy]
    · change m.q a ((g ∘L M n k ∘L i) x.1) + m.q a ((g ∘L M n k ∘L j) x.2) =
        m.q b ((g ∘L M n k ∘L i) y.1) + m.q b ((g ∘L M n k ∘L j) y.2)
      rw [h3 a ha.2.1, h3 b hb.2.1, h4 a ha.2.2, h4 b hb.2.2, hx, hy]
  choose s hs h using aux
  let L (x : E) (N : ℕ) := ∑ k ∈ Finset.range N, J k (p.row k x)
  have ht (x : E) (hx : p.Vanish x) : Tendsto (L x) atTop (𝓝 x) := by
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp hx _ (half_pos hε)
    filter_upwards [eventually_ge_atTop N] with k hk
    rw [dist_comm, dist_eq_norm]
    refine lt_of_le_of_lt (p.bound _ _ (half_pos hε).le fun n ↦ ?_) (half_lt_self hε)
    by_cases hn : n < k
    · simp [map_sum, L, hJ, hn, (half_pos hε).le]
    · simpa [map_sum, L, hJ, hn] using (hN n (hk.trans (le_of_not_gt hn))).le
  refine ⟨⋃ n, ⋃ k, s n k, countable_iUnion fun n ↦ countable_iUnion (hs n),
    fun a ha b hb x y hx hy he n ↦ ?_⟩
  apply tendsto_nhds_unique_of_eventuallyEq
    (((p.read a n ∘L S).continuous.tendsto x).comp (ht x hx))
    (((p.read b n ∘L S).continuous.tendsto y).comp (ht y hy))
  refine Eventually.of_forall fun N ↦ ?_
  simp only [comp_apply, L, map_sum]
  exact Finset.sum_congr rfl fun k _ ↦ h n k a
    (fun hh ↦ ha (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨k, hh⟩⟩)) b
    (fun hh ↦ hb (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨k, hh⟩⟩)) _ _ (he k)

end System
end TopologyByExample.OpenProblems.Resolved.Koszmider

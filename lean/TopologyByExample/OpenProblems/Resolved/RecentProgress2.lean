/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

import Mathlib.Algebra.MonoidAlgebra.Cardinal
import Mathlib.Algebra.MvPolynomial.Variables
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.Real.Hyperreal
import Mathlib.Data.Nat.Nth
import Mathlib.Data.Nat.Pairing
import Mathlib.RingTheory.Algebraic.Cardinality
public import Mathlib.RingTheory.AlgebraicIndependent.RankAndCardinality
public import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.Tactic
public import Mathlib.Topology.Algebra.Order.Field
public import Mathlib.Topology.Algebra.Ring.Real
public import Mathlib.Topology.ContinuousMap.Bounded.Normed
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.Order.ScottTopology
public import Mathlib.Topology.Separation.Hausdorff
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.Theorems.Consolidated.GeneralLayer018
public import TopologyByExample.Theorems.Consolidated.GeneralLayer022
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.Consolidated.TbeOp1672
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer006
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer007
public import TopologyByExample.OpenProblems.Resolved.Helpers.KorovinOrbits

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.RecentProgress2`

Consolidated from 25 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0153.lean
section _Consolidated_001

/-!
# Michael's selection theorem fails for convex `G_δ` targets

Problem TBE-OP-0153 asks whether every lower semicontinuous map `Φ` from a paracompact Hausdorff
space into a `G_δ` subset `Y` of a Banach space, with nonempty convex values closed in `Y`, has a
continuous selection. Filippov answered Michael's question in the negative with a compact metrizable
domain and a convex `Y`. We formalize a variant of his example in which the space of probability
measures on `[0, 1]` is replaced by a countable product of finite simplices.

## The example

* The domain `X` is the product `∏ₙ Δₙ` of the standard simplices `Δₙ ⊆ ℝⁿ⁺¹`, realized as the set
  `simplexProd` of functions `x : ℕ × ℕ → ℝ` with `x ≥ 0`, `x (n, i) = 0` for `i > n` and
  `∑_{i ≤ n} x (n, i) = 1`. It is compact, hence paracompact.
* The Banach space is `B = ℕ × ℕ →ᵇ ℝ` with the supremum norm; a point `z` of `X` is encoded as
  `k ↦ z k / 2 ^ k.1`, and `decode b k = 2 ^ k.1 * b k`.
* `Y` consists of the encoded points `b` with `sup_k (k.1 + 1) * decode b k = ∞`. It is convex and
  `G_δ`, and it misses the encoding of the point `unif` that is uniform on every block.
* `Φ x` is the set of points of `Y` whose support lies in the support of `x`.

A continuous selection `f` would give a continuous map `F = decode ∘ f : X → X` preserving every
face. Brouwer's fixed-point theorem, applied to a blockwise renormalization of `p + unif - F p` on
the first `N` blocks, yields a point `p` with `F p = unif` on those blocks. By compactness the
encoding of `unif` would then lie in the image of `f`, hence in `Y`, which it does not.

## Main results

* `exists_eq_unif_of_face_preserving`: a face-preserving continuous self-map of `simplexProd`
  attains `unif` on any finite number of blocks.
* `disproved`: the negation of the problem.

Filippov's Example (Comment. Math. Univ. Carolin. 45 (2004), pp. 735–736) and Michael's Question
3.3 (*Open Problems in Topology*, 1990, p. 276) were read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Finset BoundedContinuousFunction TopologyByExample.PolishSpaces

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0153

/-! ### The domain: a product of simplices -/

/-- The product of the simplices `Δₙ`, as functions `ℕ × ℕ → ℝ`: the block `n` is the vector
`(x (n, 0), …, x (n, n))` of a probability distribution on `n + 1` points. -/
def simplexProd : Set (ℕ × ℕ → ℝ) :=
  {x | (∀ k, 0 ≤ x k) ∧ (∀ k : ℕ × ℕ, k.1 < k.2 → x k = 0) ∧
    ∀ n, ∑ i ∈ range (n + 1), x (n, i) = 1}

theorem le_one_of_mem {x : ℕ × ℕ → ℝ} (hx : x ∈ simplexProd) (k : ℕ × ℕ) : x k ≤ 1 := by
  obtain ⟨n, i⟩ := k
  rcases le_or_gt i n with h | h
  · rw [← hx.2.2 n]
    exact single_le_sum (fun j _ => hx.1 (n, j)) (mem_range.2 (by omega))
  · rw [hx.2.1 (n, i) h]
    exact zero_le_one

theorem isClosed_simplexProd : IsClosed simplexProd := by
  have h1 : IsClosed {x : ℕ × ℕ → ℝ | ∀ k, 0 ≤ x k} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun k => isClosed_le continuous_const (continuous_apply k)
  have h2 : IsClosed {x : ℕ × ℕ → ℝ | ∀ k : ℕ × ℕ, k.1 < k.2 → x k = 0} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun k => isClosed_iInter fun _ =>
      isClosed_eq (continuous_apply k) continuous_const
  have h3 : IsClosed {x : ℕ × ℕ → ℝ | ∀ n, ∑ i ∈ range (n + 1), x (n, i) = 1} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun n =>
      isClosed_eq (continuous_finsetSum _ fun i _ => continuous_apply _) continuous_const
  exact h1.inter (h2.inter h3)

theorem isCompact_simplexProd : IsCompact simplexProd :=
  (isCompact_univ_pi fun _ => isCompact_Icc (a := (0 : ℝ)) (b := 1)).of_isClosed_subset
    isClosed_simplexProd fun _ hx => mem_univ_pi.2 fun k => ⟨hx.1 k, le_one_of_mem hx k⟩

instance : CompactSpace simplexProd := isCompact_iff_compactSpace.1 isCompact_simplexProd

/-- The point of `simplexProd` that is uniform on every block. -/
noncomputable def unif (k : ℕ × ℕ) : ℝ := if k.2 ≤ k.1 then 1 / (k.1 + 1) else 0

theorem sum_unif (n : ℕ) : ∑ i ∈ range (n + 1), unif (n, i) = 1 := by
  have : ∀ i ∈ range (n + 1), unif (n, i) = 1 / (n + 1) := fun i hi => by
    simp only [unif, show i ≤ n by have := mem_range.1 hi; omega, ↓reduceIte, one_div]
  rw [sum_congr rfl this, sum_const, card_range, nsmul_eq_mul]
  push_cast
  field_simp

theorem unif_mem : unif ∈ simplexProd :=
  ⟨fun k => by unfold unif; split_ifs <;> positivity,
    fun k hk => by simp only [unif, not_le.2 hk, ↓reduceIte], sum_unif⟩

theorem succ_mul_unif_le_one (k : ℕ × ℕ) : ((k.1 : ℝ) + 1) * unif k ≤ 1 := by
  unfold unif
  split_ifs
  · rw [mul_one_div_cancel (by positivity)]
  · simp only [mul_zero, zero_le_one]

theorem unif_pos {n i : ℕ} (h : i ≤ n) : 0 < unif (n, i) := by
  simp only [unif, h, ↓reduceIte]
  positivity

/-! ### The Banach space, the target `Y` and the map `Φ` -/

/-- The Banach space `ℓ^∞(ℕ × ℕ)`. -/
abbrev B := ℕ × ℕ →ᵇ ℝ

/-- Undo the scaling of block `n` by `2 ^ (-n)`. -/
def decode (b : B) (k : ℕ × ℕ) : ℝ := 2 ^ k.1 * b k

theorem continuous_decode : Continuous decode :=
  continuous_pi fun k => continuous_const.mul (continuous_eval_const k)

/-- The target: encoded points of `simplexProd` with `sup_k (k.1 + 1) * x k = ∞`. -/
def Y : Set B :=
  {b | decode b ∈ simplexProd ∧ ∀ M : ℕ, ∃ k : ℕ × ℕ, (M : ℝ) < (k.1 + 1) * decode b k}

theorem isGδ_Y : IsGδ Y := by
  have hY : Y = decode ⁻¹' simplexProd ∩
      ⋂ M : ℕ, ⋃ k : ℕ × ℕ, {b | (M : ℝ) < (k.1 + 1) * decode b k} := by
    ext b
    simp only [Y, Prod.exists, mem_ofPred_eq, mem_inter_iff, Set.mem_preimage, mem_iInter,
        mem_iUnion]
  rw [hY]
  refine (isClosed_simplexProd.preimage continuous_decode).isGδ.inter
    (IsGδ.iInter_of_isOpen fun M => isOpen_iUnion fun k => ?_)
  exact isOpen_lt continuous_const
    (continuous_const.mul ((continuous_apply k).comp continuous_decode))

/-- The encoding of a point of `simplexProd` in `B`: block `n` is scaled by `2 ^ (-n)`. -/
noncomputable def encode (z : simplexProd) : B :=
  BoundedContinuousFunction.mkOfDiscrete (fun k => (z : ℕ × ℕ → ℝ) k / 2 ^ k.1) 1 fun k l => by
    have h : ∀ k : ℕ × ℕ, 0 ≤ (z : ℕ × ℕ → ℝ) k / 2 ^ k.1 ∧ (z : ℕ × ℕ → ℝ) k / 2 ^ k.1 ≤ 1 :=
      fun k => ⟨div_nonneg (z.property.1 k) (by positivity),
        div_le_one_of_le₀ ((le_one_of_mem z.property k).trans (one_le_pow₀ one_le_two))
          (by positivity)⟩
    rw [Real.dist_eq]
    exact abs_sub_le_of_nonneg_of_le (h k).1 (h k).2 (h l).1 (h l).2

theorem encode_apply (z : simplexProd) (k : ℕ × ℕ) :
    encode z k = (z : ℕ × ℕ → ℝ) k / 2 ^ k.1 := rfl

theorem decode_encode (z : simplexProd) : decode (encode z) = z := by
  funext k
  simp only [decode, encode_apply, ne_eq, pow_eq_zero_iff', OfNat.ofNat_ne_zero, false_and,
      not_false_eq_true, mul_div_cancel₀]

/-- The multivalued map: the points of `Y` supported in the support of `x`. -/
def Φ (x : simplexProd) : Set Y := {y | ∀ k, (x : ℕ × ℕ → ℝ) k = 0 → (y : B) k = 0}

theorem isClosed_Φ (x : simplexProd) : IsClosed (Φ x) := by
  have : Φ x = ⋂ k, ⋂ (_ : (x : ℕ × ℕ → ℝ) k = 0), {y : Y | (y : B) k = 0} := by
    ext y
    simp only [Φ, Prod.forall, mem_ofPred_eq, mem_iInter]
  rw [this]
  exact isClosed_iInter fun k => isClosed_iInter fun _ => isClosed_eq
    ((continuous_eval_const k).comp continuous_subtypeVal)
    continuous_const

theorem isRealConvex_Φ (x : simplexProd) :
    RecentProgress2.IsRealConvex (Subtype.val '' Φ x) := by
  rintro _ ⟨y, hy, rfl⟩ _ ⟨y', hy', rfl⟩ t ht0 ht1
  set c : B := (1 - t) • (y : B) + t • (y' : B)
  have hc : ∀ k, decode c k = (1 - t) * decode y k + t * decode y' k := fun k => by
    simp only [decode, c, FunLike.coe_add, FunLike.coe_smul,
      Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring
  have hyX := y.property.1
  have hy'X := y'.property.1
  have hcX : decode c ∈ simplexProd := by
    refine ⟨fun k => ?_, fun k hk => ?_, fun n => ?_⟩
    · rw [hc]
      have := hyX.1 k
      have := hy'X.1 k
      have : 0 ≤ 1 - t := by linarith
      positivity
    · rw [hc, hyX.2.1 k hk, hy'X.2.1 k hk]
      ring
    · simp only [hc, sum_add_distrib, ← mul_sum, hyX.2.2 n, hy'X.2.2 n]
      ring
  have hcY : c ∈ Y := by
    refine ⟨hcX, fun M => ?_⟩
    rcases le_total (1 / 2 : ℝ) (1 - t) with h | h
    · obtain ⟨k, hk⟩ := y.property.2 (2 * M)
      refine ⟨k, ?_⟩
      have h1 := hyX.1 k
      have h2 := hy'X.1 k
      have h3 : (0 : ℝ) ≤ k.1 + 1 := by positivity
      rw [hc]
      push_cast at hk
      nlinarith [mul_nonneg (mul_nonneg h3 h2) ht0, mul_le_mul_of_nonneg_left h
        (mul_nonneg h3 h1)]
    · obtain ⟨k, hk⟩ := y'.property.2 (2 * M)
      refine ⟨k, ?_⟩
      have h1 := hyX.1 k
      have h2 := hy'X.1 k
      have h3 : (0 : ℝ) ≤ k.1 + 1 := by positivity
      have h4 : (1 / 2 : ℝ) ≤ t := by linarith
      rw [hc]
      push_cast at hk
      nlinarith [mul_nonneg (mul_nonneg h3 h1) (by linarith : (0 : ℝ) ≤ 1 - t),
        mul_le_mul_of_nonneg_left h4 (mul_nonneg h3 h2)]
  refine ⟨⟨c, hcY⟩, fun k hk => ?_, rfl⟩
  change ((1 - t) • (y : B) + t • (y' : B)) k = 0
  simp only [FunLike.coe_add, FunLike.coe_smul, Pi.add_apply,
    Pi.smul_apply, smul_eq_mul, hy k hk, hy' k hk, mul_zero, add_zero]

/-- `Y` is itself convex: it is the value of `Φ` at the uniform point. -/
theorem isRealConvex_Y : RecentProgress2.IsRealConvex Y := by
  have hY : Y = Subtype.val '' Φ ⟨unif, unif_mem⟩ := by
    ext b
    refine ⟨fun hb => ⟨⟨b, hb⟩, fun k hk => ?_, rfl⟩, fun ⟨y, _, hy⟩ => hy ▸ y.property⟩
    have hlt : k.1 < k.2 := by
      by_contra hle
      exact (unif_pos (not_lt.1 hle)).ne' hk
    have h0 : (2 : ℝ) ^ k.1 * b k = 0 := hb.1.2.1 k hlt
    exact (mul_eq_zero.1 h0).resolve_left (by positivity)
  rw [hY]
  exact isRealConvex_Φ _

/-! ### Patching: nonemptiness and lower semicontinuity -/

theorem exists_pos (x : simplexProd) (n : ℕ) : ∃ i ≤ n, 0 < (x : ℕ × ℕ → ℝ) (n, i) := by
  by_contra h
  push Not at h
  have : ∑ i ∈ range (n + 1), (x : ℕ × ℕ → ℝ) (n, i) ≤ 0 :=
    sum_nonpos fun i hi => h i (by have := mem_range.1 hi; omega)
  rw [x.property.2.2 n] at this
  exact absurd this (by norm_num)

/-- A coordinate of block `n` at which `x` is positive. -/
noncomputable def vtx (x : simplexProd) (n : ℕ) : ℕ := (exists_pos x n).choose

theorem vtx_le (x : simplexProd) (n : ℕ) : vtx x n ≤ n := (exists_pos x n).choose_spec.1

theorem vtx_pos (x : simplexProd) (n : ℕ) : 0 < (x : ℕ × ℕ → ℝ) (n, vtx x n) :=
  (exists_pos x n).choose_spec.2

/-- Keep `z₀` on the blocks below `N`; on each later block `n` put the vertex `vtx x n`. -/
noncomputable def patch (z₀ : ℕ × ℕ → ℝ) (x : simplexProd) (N : ℕ) (k : ℕ × ℕ) : ℝ :=
  if k.1 < N then z₀ k else if k.2 = vtx x k.1 then 1 else 0

theorem patch_mem {z₀ : ℕ × ℕ → ℝ} (hz₀ : z₀ ∈ simplexProd) (x : simplexProd) (N : ℕ) :
    patch z₀ x N ∈ simplexProd := by
  refine ⟨fun k => ?_, fun k hk => ?_, fun n => ?_⟩
  · unfold patch
    split_ifs
    exacts [hz₀.1 k, zero_le_one, le_rfl]
  · unfold patch
    have := vtx_le x k.1
    split_ifs with h1 h2
    · exact hz₀.2.1 k hk
    · omega
    · rfl
  · unfold patch
    by_cases hn : n < N
    · simp only [hn, ↓reduceIte]
      exact hz₀.2.2 n
    · simp only [hn, ↓reduceIte]
      rw [sum_ite_eq' (range (n + 1)) (vtx x n)]
      simp only [Finset.mem_range, show vtx x n < n + 1 by have := vtx_le x n; omega, ↓reduceIte]

theorem patch_ne_zero {z₀ : ℕ × ℕ → ℝ} {x : simplexProd} {N : ℕ} {k : ℕ × ℕ}
    (h : patch z₀ x N k ≠ 0) : (k.1 < N ∧ z₀ k ≠ 0) ∨ 0 < (x : ℕ × ℕ → ℝ) k := by
  unfold patch at h
  split_ifs at h with h1 h2
  · exact Or.inl ⟨h1, h⟩
  · right
    obtain ⟨n, i⟩ := k
    simp only at h2
    subst h2
    exact vtx_pos x n
  · exact absurd rfl h

theorem patch_mem_Y {z₀ : ℕ × ℕ → ℝ} (hz₀ : z₀ ∈ simplexProd) (x : simplexProd) (N : ℕ) :
    encode ⟨_, patch_mem hz₀ x N⟩ ∈ Y := by
  refine ⟨by rw [decode_encode]; exact patch_mem hz₀ x N, fun M => ⟨(max M N, vtx x (max M N)), ?_⟩⟩
  rw [decode_encode]
  simp only [patch, show ¬ max M N < N by omega, ↓reduceIte, mul_one]
  have : (M : ℝ) ≤ (max M N : ℕ) := by exact_mod_cast le_max_left M N
  linarith

theorem dist_encode_patch_le (y₀ : B) (hy₀ : decode y₀ ∈ simplexProd) (x : simplexProd) (N : ℕ) :
    dist (encode ⟨_, patch_mem hy₀ x N⟩) y₀ ≤ (1 / 2) ^ N := by
  refine (BoundedContinuousFunction.dist_le (by positivity)).2 fun k => ?_
  rw [encode_apply]
  have hy : y₀ k = decode y₀ k / 2 ^ k.1 := by
    simp only [decode, ne_eq, pow_eq_zero_iff', OfNat.ofNat_ne_zero, false_and, not_false_eq_true,
        mul_div_cancel_left₀]
  rw [hy, Real.dist_eq, ← sub_div, abs_div, abs_of_pos (by positivity : (0 : ℝ) < 2 ^ k.1)]
  by_cases hk : k.1 < N
  · simp only [patch, hk, ↓reduceIte, sub_self, abs_zero, zero_div, one_div, inv_pow, inv_nonneg,
      Nat.ofNat_nonneg, pow_nonneg]
  · have hp := patch_mem hy₀ x N
    have h1 : |patch (decode y₀) x N k - decode y₀ k| ≤ 1 :=
      abs_sub_le_of_nonneg_of_le (hp.1 k) (le_one_of_mem hp k) (hy₀.1 k) (le_one_of_mem hy₀ k)
    calc |patch (decode y₀) x N k - decode y₀ k| / 2 ^ k.1 ≤ 1 / 2 ^ k.1 := by
          gcongr
      _ = (1 / 2) ^ k.1 := by rw [one_div_pow]
      _ ≤ (1 / 2) ^ N := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)

theorem Φ_nonempty (x : simplexProd) : (Φ x).Nonempty :=
  ⟨⟨_, patch_mem_Y unif_mem x 0⟩, fun k hk => by
    rw [encode_apply]
    by_contra h
    rcases patch_ne_zero (z₀ := unif) (x := x) (N := 0) (k := k)
      (fun h0 => h (by change patch unif x 0 k / _ = 0; rw [h0, zero_div])) with h' | h'
    · omega
    · exact h'.ne' hk⟩

theorem isLscMultimap_Φ : RecentProgress2.IsLscMultimap Φ := by
  intro U hU
  rw [isOpen_iff_mem_nhds]
  rintro x₀ ⟨y₀, hy₀Φ, hy₀U⟩
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV _ hy₀U
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
  set S := (range N ×ˢ range N).filter fun k => 0 < (x₀ : ℕ × ℕ → ℝ) k
  have hev : ∀ᶠ x : simplexProd in 𝓝 x₀, ∀ k ∈ S, 0 < (x : ℕ × ℕ → ℝ) k := by
    rw [eventually_all_finset]
    intro k hk
    have hcont : Continuous fun x : simplexProd => (x : ℕ × ℕ → ℝ) k :=
      (continuous_apply k).comp continuous_subtypeVal
    exact (hcont.tendsto x₀).eventually (lt_mem_nhds (mem_filter.1 hk).2)
  refine Filter.mem_of_superset hev fun x hx => ?_
  have hy₀X : decode (y₀ : B) ∈ simplexProd := y₀.property.1
  refine ⟨⟨_, patch_mem_Y hy₀X x N⟩, fun k hk => ?_, ?_⟩
  · rw [encode_apply]
    by_contra h
    rcases patch_ne_zero (z₀ := decode (y₀ : B)) (x := x) (N := N) (k := k)
      (fun h0 => h (by change patch _ x N k / _ = 0; rw [h0, zero_div])) with ⟨hkN, hk0⟩ | h'
    · have hyk : (y₀ : B) k ≠ 0 := fun h0 =>
        hk0 (by change (2 : ℝ) ^ k.1 * (y₀ : B) k = 0; rw [h0, mul_zero])
      have hx₀k : (x₀ : ℕ × ℕ → ℝ) k ≠ 0 := fun h0 => hyk (hy₀Φ k h0)
      have hle : k.2 ≤ k.1 := by
        by_contra hlt
        exact hx₀k (x₀.property.2.1 k (not_le.1 hlt))
      have hkS : k ∈ S := mem_filter.2 ⟨mem_product.2 ⟨mem_range.2 hkN,
        mem_range.2 (by omega)⟩, lt_of_le_of_ne (x₀.property.1 k) (Ne.symm hx₀k)⟩
      exact (hx k hkS).ne' hk
    · exact h'.ne' hk
  · apply hball
    rw [Metric.mem_ball]
    exact (dist_encode_patch_le _ hy₀X x N).trans_lt hN

/-! ### Brouwer's theorem on a slice of `simplexProd` -/

section Brouwer

variable (N : ℕ)

/-- The cube coordinates: `t` read at `(n, j)` for `n, j < N`, and `0` elsewhere. -/
noncomputable def cubeCoord (t : Fin (N * N) → unitInterval) (k : ℕ × ℕ) : ℝ :=
  if h : k.1 < N ∧ k.2 < N then (t (finProdFinEquiv (⟨k.1, h.1⟩, ⟨k.2, h.2⟩)) : ℝ) else 0

theorem cubeCoord_nonneg (t : Fin (N * N) → unitInterval) (k : ℕ × ℕ) : 0 ≤ cubeCoord N t k := by
  unfold cubeCoord
  split_ifs
  exacts [(t _).property.1, le_rfl]

theorem continuous_cubeCoord (k : ℕ × ℕ) : Continuous fun t => cubeCoord N t k := by
  unfold cubeCoord
  split_ifs
  exacts [continuous_subtypeVal.comp (continuous_apply _), continuous_const]

/-- The normalizer `max 1 (∑_{j < n} t (n, j))` of block `n`. -/
noncomputable def cubeNorm (t : Fin (N * N) → unitInterval) (n : ℕ) : ℝ :=
  max 1 (∑ j ∈ range n, cubeCoord N t (n, j))

theorem cubeNorm_pos (t : Fin (N * N) → unitInterval) (n : ℕ) : 0 < cubeNorm N t n :=
  zero_lt_one.trans_le (le_max_left _ _)

/-- The retraction of the cube onto the slice `{p | p = unif beyond block N}`, written as a
function: on block `n < N` it sends `t` to `(t / m, 1 - ∑ t / m)` with `m = max 1 (∑ t)`. -/
noncomputable def retractFun (t : Fin (N * N) → unitInterval) (k : ℕ × ℕ) : ℝ :=
  if k.1 < N then
    (if k.2 < k.1 then cubeCoord N t k / cubeNorm N t k.1
    else if k.2 = k.1 then 1 - (∑ j ∈ range k.1, cubeCoord N t (k.1, j)) / cubeNorm N t k.1
    else 0)
  else unif k

theorem retractFun_mem (t : Fin (N * N) → unitInterval) : retractFun N t ∈ simplexProd := by
  refine ⟨fun k => ?_, fun k hk => ?_, fun n => ?_⟩
  · unfold retractFun
    have hm := cubeNorm_pos N t k.1
    split_ifs
    · exact div_nonneg (cubeCoord_nonneg N t k) hm.le
    · rw [sub_nonneg]
      exact div_le_one_of_le₀ (le_max_right _ _) hm.le
    · exact le_rfl
    · exact unif_mem.1 k
  · unfold retractFun
    split_ifs with h1 h2 h3
    · omega
    · omega
    · rfl
    · exact unif_mem.2.1 k hk
  · unfold retractFun
    by_cases hn : n < N
    · simp only [hn, ↓reduceIte]
      rw [sum_range_succ]
      simp only [lt_irrefl, ↓reduceIte]
      rw [sum_congr rfl fun i hi => ite_eq_left (mem_range.1 hi), ← sum_div]
      ring
    · simp only [hn, ↓reduceIte]
      exact sum_unif n

theorem continuous_retractFun (k : ℕ × ℕ) : Continuous fun t => retractFun N t k := by
  unfold retractFun
  have hm : Continuous fun t => cubeNorm N t k.1 :=
    continuous_const.max (continuous_finsetSum _ fun j _ => continuous_cubeCoord N _)
  have hm0 : ∀ t, cubeNorm N t k.1 ≠ 0 := fun t => (cubeNorm_pos N t k.1).ne'
  by_cases h1 : k.1 < N
  · simp only [h1, ↓reduceIte]
    by_cases h2 : k.2 < k.1
    · simp only [h2, ↓reduceIte]
      exact (continuous_cubeCoord N k).div hm hm0
    · simp only [h2, ↓reduceIte]
      by_cases h3 : k.2 = k.1
      · simp only [h3, ↓reduceIte]
        exact continuous_const.sub
          ((continuous_finsetSum _ fun j _ => continuous_cubeCoord N _).div hm hm0)
      · simp only [h3, ↓reduceIte]
        exact continuous_const
  · simp only [h1, ↓reduceIte]
    exact continuous_const

/-- The retraction of the cube onto the slice. -/
noncomputable def retract (t : Fin (N * N) → unitInterval) : simplexProd :=
  ⟨retractFun N t, retractFun_mem N t⟩

theorem continuous_retract : Continuous (retract N) :=
  continuous_induced_rng.2 (continuous_pi fun k => continuous_retractFun N k)

/-- The inclusion of `simplexProd` into the cube, reading the coordinates `(n, j)`, `n, j < N`. -/
noncomputable def toCube (p : simplexProd) : Fin (N * N) → unitInterval := fun c =>
  ⟨(p : ℕ × ℕ → ℝ) ((finProdFinEquiv.symm c).1, (finProdFinEquiv.symm c).2),
    p.property.1 _, le_one_of_mem p.property _⟩

theorem continuous_toCube : Continuous (toCube N) :=
  continuous_pi fun _ => Continuous.subtype_mk
    ((continuous_apply _).comp continuous_subtypeVal) _

theorem cubeCoord_toCube (p : simplexProd) {n j : ℕ} (hn : n < N) (hj : j < N) :
    cubeCoord N (toCube N p) (n, j) = (p : ℕ × ℕ → ℝ) (n, j) := by
  simp only [cubeCoord, hn, hj, and_self, ↓reduceDIte, toCube, Equiv.symm_apply_apply]

theorem retract_toCube (p : simplexProd)
    (hp : ∀ k : ℕ × ℕ, N ≤ k.1 → (p : ℕ × ℕ → ℝ) k = unif k) :
    retract N (toCube N p) = p := by
  apply Subtype.ext
  funext k
  obtain ⟨n, i⟩ := k
  have hsum : ∀ n, n < N → ∑ j ∈ range n, cubeCoord N (toCube N p) (n, j) =
      ∑ j ∈ range n, (p : ℕ × ℕ → ℝ) (n, j) := fun n hn =>
    sum_congr rfl fun j hj => cubeCoord_toCube N p hn (by have := mem_range.1 hj; omega)
  have hlast : ∀ n, ∑ j ∈ range n, (p : ℕ × ℕ → ℝ) (n, j) = 1 - (p : ℕ × ℕ → ℝ) (n, n) :=
    fun n => by
      have := p.property.2.2 n
      rw [sum_range_succ] at this
      linarith
  change retractFun N (toCube N p) (n, i) = _
  unfold retractFun
  dsimp only
  by_cases hn : n < N
  · simp only [hn, ↓reduceIte]
    have hnorm : cubeNorm N (toCube N p) n = 1 := by
      rw [cubeNorm, hsum n hn, hlast n]
      exact max_eq_left (by linarith [p.property.1 (n, n)])
    rw [hnorm, div_one, div_one]
    split_ifs with h1 h2
    · exact cubeCoord_toCube N p hn (by omega)
    · subst h2
      rw [hsum i hn, hlast i]
      ring
    · exact (p.property.2.1 (n, i) (by simp only; omega)).symm
  · simp only [hn, ↓reduceIte]
    exact (hp (n, i) (not_lt.1 hn)).symm

/-- A continuous self-map of `simplexProd` that is `unif` beyond block `N` has a fixed point. -/
theorem exists_fixed (G : simplexProd → simplexProd) (hG : Continuous G)
    (hGu : ∀ p (k : ℕ × ℕ), N ≤ k.1 → (G p : ℕ × ℕ → ℝ) k = unif k) : ∃ p, G p = p := by
  obtain ⟨c, hc⟩ := (fixedPointProperty_fin_unitInterval (N * N)).out
    (toCube N ∘ G ∘ retract N)
    ((continuous_toCube N).comp (hG.comp (continuous_retract N)))
  refine ⟨retract N c, ?_⟩
  have h1 : retract N (toCube N (G (retract N c))) = G (retract N c) :=
    retract_toCube N _ (hGu _)
  rw [← h1]
  exact congrArg (retract N) hc

end Brouwer

/-! ### Face-preserving maps attain the uniform point -/

section FacePreserving

variable (F : simplexProd → simplexProd)

/-- The positive part of `p + unif - F p` at `(n, i)`. -/
noncomputable def apos (p : simplexProd) (n i : ℕ) : ℝ :=
  max 0 ((p : ℕ × ℕ → ℝ) (n, i) + unif (n, i) - (F p : ℕ × ℕ → ℝ) (n, i))

/-- The block sum of `apos`. -/
noncomputable def asum (p : simplexProd) (n : ℕ) : ℝ := ∑ i ∈ range (n + 1), apos F p n i

theorem one_le_asum (p : simplexProd) (n : ℕ) : 1 ≤ asum F p n := by
  calc (1 : ℝ) = ∑ i ∈ range (n + 1),
        ((p : ℕ × ℕ → ℝ) (n, i) + unif (n, i) - (F p : ℕ × ℕ → ℝ) (n, i)) := by
          rw [sum_sub_distrib, sum_add_distrib, p.property.2.2 n, sum_unif, (F p).property.2.2 n]
          norm_num
    _ ≤ asum F p n := sum_le_sum fun i _ => le_max_right _ _

theorem asum_pos (p : simplexProd) (n : ℕ) : 0 < asum F p n :=
  zero_lt_one.trans_le (one_le_asum F p n)

/-- The blockwise renormalization of `(p + unif - F p)₊` on the blocks below `N`, and `unif`
beyond. -/
noncomputable def normFun (N : ℕ) (p : simplexProd) (k : ℕ × ℕ) : ℝ :=
  if k.1 < N then (if k.2 ≤ k.1 then apos F p k.1 k.2 / asum F p k.1 else 0) else unif k

theorem normFun_mem (N : ℕ) (p : simplexProd) : normFun F N p ∈ simplexProd := by
  refine ⟨fun k => ?_, fun k hk => ?_, fun n => ?_⟩
  · unfold normFun
    split_ifs
    · exact div_nonneg (le_max_left _ _) (asum_pos F p _).le
    · exact le_rfl
    · exact unif_mem.1 k
  · unfold normFun
    split_ifs with h1 h2
    · omega
    · rfl
    · exact unif_mem.2.1 k hk
  · unfold normFun
    by_cases hn : n < N
    · simp only [hn, ↓reduceIte]
      rw [sum_congr rfl fun i hi => ite_eq_left (by have := mem_range.1 hi; omega : i ≤ n),
        ← sum_div]
      exact div_self (asum_pos F p n).ne'
    · simp only [hn, ↓reduceIte]
      exact sum_unif n

/-- The self-map of `simplexProd` used in the Brouwer argument. -/
noncomputable def normMap (N : ℕ) (p : simplexProd) : simplexProd :=
  ⟨normFun F N p, normFun_mem F N p⟩

theorem continuous_normMap (hF : Continuous F) (N : ℕ) : Continuous (normMap F N) := by
  refine continuous_induced_rng.2 (continuous_pi fun k => ?_)
  have hapos : ∀ n i, Continuous fun p => apos F p n i := fun n i =>
    continuous_const.max ((((continuous_apply _).comp continuous_subtypeVal).add
      continuous_const).sub ((continuous_apply _).comp (continuous_subtypeVal.comp hF)))
  change Continuous fun p => normFun F N p k
  unfold normFun
  by_cases h1 : k.1 < N
  · simp only [h1, ↓reduceIte]
    by_cases h2 : k.2 ≤ k.1
    · simp only [h2, ↓reduceIte]
      exact (hapos _ _).div (continuous_finsetSum _ fun i _ => hapos _ _)
        fun p => (asum_pos F p _).ne'
    · simp only [h2, ↓reduceIte]
      exact continuous_const
  · simp only [h1, ↓reduceIte]
    exact continuous_const

theorem eq_unif_of_fixed (hface : ∀ (x : simplexProd) (k : ℕ × ℕ), (x : ℕ × ℕ → ℝ) k = 0 →
      (F x : ℕ × ℕ → ℝ) k = 0)
    {N : ℕ} {p : simplexProd} (hp : normMap F N p = p) {n : ℕ} (hn : n < N) {i : ℕ}
    (hi : i ≤ n) : (F p : ℕ × ℕ → ℝ) (n, i) = unif (n, i) := by
  have hval : ∀ i ≤ n, (p : ℕ × ℕ → ℝ) (n, i) = apos F p n i / asum F p n := fun i hi => by
    have := congrFun (congrArg Subtype.val hp) (n, i)
    simp only [normMap, normFun, hn, hi, ↓reduceIte] at this
    exact this.symm
  have hs := asum_pos F p n
  have hpos : ∀ i ≤ n, 0 < (p : ℕ × ℕ → ℝ) (n, i) := fun i hi => by
    rcases (p.property.1 (n, i)).lt_or_eq with h | h
    · exact h
    · have hF0 := hface p (n, i) h.symm
      have : apos F p n i = unif (n, i) := by
        simp only [apos, ← h, hF0, zero_add, sub_zero]
        exact max_eq_right (unif_pos hi).le
      rw [hval i hi, this]
      exact div_pos (unif_pos hi) hs
  have hlin : ∀ i ≤ n, asum F p n * (p : ℕ × ℕ → ℝ) (n, i) =
      (p : ℕ × ℕ → ℝ) (n, i) + unif (n, i) - (F p : ℕ × ℕ → ℝ) (n, i) := fun i hi => by
    have h1 : asum F p n * (p : ℕ × ℕ → ℝ) (n, i) = apos F p n i := by
      rw [hval i hi, mul_div_cancel₀ _ hs.ne']
    rw [h1, apos]
    apply max_eq_right
    by_contra hneg
    have h0 : apos F p n i = 0 := max_eq_left (not_le.1 hneg).le
    have := hpos i hi
    rw [hval i hi, h0, zero_div] at this
    exact lt_irrefl 0 this
  have hs1 : asum F p n = 1 := by
    have hsum := sum_congr rfl fun i (hi : i ∈ range (n + 1)) =>
      hlin i (by have := mem_range.1 hi; omega)
    rw [← mul_sum, p.property.2.2 n, sum_sub_distrib, sum_add_distrib, p.property.2.2 n, sum_unif,
      (F p).property.2.2 n] at hsum
    linarith
  have := hlin i hi
  rw [hs1, one_mul] at this
  linarith

/-- A continuous self-map of `simplexProd` sending every face into itself attains the uniform
point on the first `N` blocks. -/
theorem exists_eq_unif_of_face_preserving (hF : Continuous F)
    (hface : ∀ (x : simplexProd) (k : ℕ × ℕ), (x : ℕ × ℕ → ℝ) k = 0 →
      (F x : ℕ × ℕ → ℝ) k = 0) (N : ℕ) :
    ∃ p : simplexProd, ∀ k : ℕ × ℕ, k.1 < N → (F p : ℕ × ℕ → ℝ) k = unif k := by
  obtain ⟨p, hp⟩ := exists_fixed N (normMap F N) (continuous_normMap F hF N)
    fun p k hk => by simp only [normMap, normFun, not_lt.2 hk, ↓reduceIte]
  refine ⟨p, fun k hk => ?_⟩
  obtain ⟨n, i⟩ := k
  by_cases hi : i ≤ n
  · exact eq_unif_of_fixed F hface hp hk hi
  · rw [(F p).property.2.1 (n, i) (not_le.1 hi), unif_mem.2.1 (n, i) (not_le.1 hi)]

end FacePreserving

/-! ### No continuous selection -/

theorem not_exists_selection :
    ¬ ∃ f : simplexProd → Y, Continuous f ∧ ∀ x, f x ∈ Φ x := by
  rintro ⟨f, hf, hsel⟩
  let F : simplexProd → simplexProd := fun x => ⟨decode (f x : B), (f x).property.1⟩
  have hFc : Continuous F :=
    (continuous_decode.comp (continuous_subtypeVal.comp hf)).subtype_mk _
  have hface : ∀ (x : simplexProd) (k : ℕ × ℕ), (x : ℕ × ℕ → ℝ) k = 0 → (F x : ℕ × ℕ → ℝ) k = 0 :=
    fun x k hk => by simp only [decode, hsel x k hk, mul_zero, F]
  choose p hp using exists_eq_unif_of_face_preserving F hFc hface
  have hcpt : IsCompact (range fun x => (f x : B)) :=
    isCompact_range (continuous_subtypeVal.comp hf)
  obtain ⟨a, ⟨x, rfl⟩, φ, hφ, hlim⟩ :=
    hcpt.tendsto_subseq (x := fun N => (f (p N) : B)) fun N => mem_range_self _
  have h1 : Tendsto (fun j => decode (f (p (φ j)) : B)) atTop (𝓝 (decode (f x : B))) :=
    (continuous_decode.tendsto _).comp hlim
  have h2 : Tendsto (fun N => decode (f (p N) : B)) atTop (𝓝 unif) := by
    refine tendsto_pi_nhds.2 fun k => tendsto_atTop_of_eventually_const (i₀ := k.1 + 1)
      fun N hN => ?_
    exact hp N k (by omega)
  have hx : decode (f x : B) = unif := tendsto_nhds_unique h1 (h2.comp hφ.tendsto_atTop)
  obtain ⟨k, hk⟩ := (f x).property.2 1
  rw [hx] at hk
  have := succ_mul_unif_le_one k
  push_cast at hk
  linarith

/-- **TBE-OP-0153** fails: there are a compact metrizable space `X`, a convex `G_δ` subset `Y` of
the Banach space `ℓ^∞(ℕ × ℕ)` and a lower semicontinuous map `Φ : X → Set Y` with nonempty convex
values closed in `Y` that admits no continuous selection. -/
theorem disproved : ¬ RecentProgress2.MichaelLscConvexClosedIntoGDeltaBanachHasSelection := by
  intro h
  exact not_exists_selection (h simplexProd B Y Φ inferInstance inferInstance inferInstance isGδ_Y
    isLscMultimap_Φ fun x => ⟨Φ_nonempty x, isClosed_Φ x, isRealConvex_Φ x⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0153

end
end _Consolidated_001

-- Source: TbeOp1000/Basic.lean
section _Consolidated_002

/-!
# Basic facts about convergence in `C_p(X)`

Convergence of a sequence in `C_p(X)` is pointwise convergence, `C_p(X)` is Hausdorff, and
two elementary filter facts about the pairing function on `ℕ` and about eventually holding,
finitely many conditions are recorded for use in the proof that `X` is a `QN`-space exactly
when `C_p(X)` is an `α₁`-space.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1000

open TopologyByExample.OpenProblems

variable {X : Type} [TopologicalSpace X]

/-- Convergence in `C_p(X)` is pointwise convergence. -/
theorem tendsto_cp_iff {α : Type*} {l : Filter α} {u : α → CpSpace X} {f : CpSpace X} :
    Tendsto u l (𝓝 f) ↔ ∀ x, Tendsto (fun a => (u a).val x) l (𝓝 (f.val x)) := by
  have hi : IsInducing (Subtype.val : {g : X → ℝ // Continuous g} → X → ℝ) :=
    IsEmbedding.subtypeVal.isInducing
  exact (hi.tendsto_nhds_iff (f := u) (y := f)).trans tendsto_pi_nhds

/-- `C_p(X)` is Hausdorff. Not a global instance: it is enabled locally where it is used. -/
theorem t2Space_cp : T2Space (CpSpace X) :=
  inferInstanceAs (T2Space {f : X → ℝ // Continuous f})

/-- If `i < I` and `m < M` then `Nat.pair i m < Nat.pair I M`. -/
theorem pair_lt_pair_of_lt {i m I M : ℕ} (hi : i < I) (hm : m < M) :
    Nat.pair i m < Nat.pair I M :=
  (Nat.pair_lt_pair_left m hi).trans (Nat.pair_lt_pair_right I hm)

/-- For large `k`, the pair `Nat.unpair k` has first coordinate at least `I` or second
coordinate at least `M`. -/
theorem eventually_unpair_ge (I M : ℕ) :
    ∀ᶠ k in atTop, I ≤ (Nat.unpair k).1 ∨ M ≤ (Nat.unpair k).2 := by
  refine eventually_atTop.2 ⟨Nat.pair I M, fun k hk => ?_⟩
  by_contra h
  push Not at h
  have := pair_lt_pair_of_lt h.1 h.2
  rw [Nat.pair_unpair] at this
  omega

/-- If for each `i ≤ I` a property holds eventually, then all of them hold eventually
together. -/
theorem eventually_forall_le {p : ℕ → ℕ → Prop} (I : ℕ) (h : ∀ i, ∀ᶠ n in atTop, p i n) :
    ∀ᶠ n in atTop, ∀ i ≤ I, p i n := by
  have := (Set.finite_Iic I).eventually_all (l := atTop) (p := p)
  simpa only [Set.mem_Iic] using this.2 fun i _ => h i

end TopologyByExample.OpenProblems.Solutions.TbeOp1000

end
end _Consolidated_002

-- Source: TbeOp1570.lean
section _Consolidated_003

/-!
# TBE-OP-1570: a topological field of countable cellularity need not be separable

We disprove `RecentProgress2.ShakhmatovCccTopologicalFieldSeparable` (Problem 10.15 of
Arhangel'skii's chapter of *Recent Progress in General Topology II*, after D. B. Shakhmatov): there
is a Hausdorff topological field of countable cellularity that is not separable. Shakhmatov asked
more generally, in 1987, whether `c(F) = d(F)` for every topological field `F`; the example below
has `c(F) = ℵ₀` and `d(F) = ℵ₁`.

The field is `F = ℚ(t_j : j < ω₁)`. Fix reals `r (inl j)`, `r (inr j)` (`j < ω₁`), algebraically
independent over `ℚ`. There is one field embedding `emb none : F → ℝ`, sending `t_j` to
`r (inl j)`, and for each `γ < ω₁` one embedding `emb (some γ)`, sending `t_j` to `r (inl j)` when
`j < γ` and to `r (inr j)` when `j ≥ γ`. Topologize `F` by all these embeddings, that is, as a
subspace of `ℝ ^ Option ω₁`.

* `F` is a Hausdorff topological field: the operations are continuous coordinatewise, and the
  embeddings never vanish off `0`.
* `F` is dense in `ℝ ^ Option ω₁` (`exists_approx`): a target on finitely many coordinates is
  reached by induction, adding the smallest new coordinate `β` with a rational polynomial in `t_β`,
  which is small at `r (inl β)` and prescribed at `r (inr β)`. Since `ℝ ^ Option ω₁` is separable
  (an explicit Hewitt–Marczewski–Pondiczery argument with rational polynomials), its dense
  subspace `F` has countable cellularity.
* `F` is not separable: a countable subset lies in some `ℚ(t_j : j < γ)`, on which `emb none` and
  `emb (some γ)` agree; the closed set where they agree misses `t_γ`.

No published source recording this answer was found. A topology on `ℚ(t_j : j < ω₁)` given by
field embeddings was proposed for this question by an AI model (OpenAI's Codex, GPT-6.2 Astra);
the construction and proof here were worked out by Claude and checked by Lean.

## References

* D. B. Shakhmatov, *The structure of topological fields, and cardinal invariants* (Russian), Trudy
  Moskov. Mat. Obshch. 50 (1987), 249–259, §3, Question 9.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Function Cardinal Topology TopologicalSpace Polynomial
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1570

/-! ### Approximation by polynomials with rational coefficients -/

/-- At finitely many points, a real polynomial is uniformly approximated by a polynomial with
rational coefficients. -/
theorem exists_rat_approx (Q : ℝ[X]) (S : Finset ℝ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ q : ℚ[X], ∀ x ∈ S, |aeval x q - Q.eval x| < δ := by
  induction Q using Polynomial.induction_on' generalizing δ with
  | add p q hp hq =>
    obtain ⟨a, ha⟩ := hp (half_pos hδ)
    obtain ⟨b, hb⟩ := hq (half_pos hδ)
    refine ⟨a + b, fun x hx => ?_⟩
    rw [map_add, eval_add, show aeval x a + aeval x b - (p.eval x + q.eval x) =
      (aeval x a - p.eval x) + (aeval x b - q.eval x) by ring]
    calc _ ≤ |aeval x a - p.eval x| + |aeval x b - q.eval x| := abs_add_le _ _
      _ < δ / 2 + δ / 2 := add_lt_add (ha x hx) (hb x hx)
      _ = δ := add_halves δ
  | monomial n c =>
    set M : ℝ := ∑ x ∈ S, |x| ^ n + 1
    have hM : 0 < M := by positivity
    have hδM : 0 < δ / M := div_pos hδ hM
    obtain ⟨c', hc'1, hc'2⟩ := exists_rat_btwn (show c - δ / M < c + δ / M by linarith)
    refine ⟨monomial n c', fun x hx => ?_⟩
    have hxM : |x| ^ n ≤ M := by
      have := Finset.single_le_sum (f := fun y => |y| ^ n) (fun y _ => by positivity) hx
      linarith
    rw [aeval_monomial, eval_monomial, eq_ratCast, ← sub_mul, abs_mul, abs_pow]
    calc |(c' : ℝ) - c| * |x| ^ n ≤ |(c' : ℝ) - c| * M :=
          mul_le_mul_of_nonneg_left hxM (abs_nonneg _)
      _ < δ / M * M := mul_lt_mul_of_pos_right (abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩) hM
      _ = δ := div_mul_cancel₀ _ hM.ne'

/-- Given finitely many reals `S`, a point `a ∉ S`, a target `d` and `δ > 0`, some polynomial with
rational coefficients is `δ`-close to `0` on `S` and `δ`-close to `d` at `a`. -/
theorem exists_rat_bump (S : Finset ℝ) {a : ℝ} (ha : a ∉ S) (d : ℝ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ q : ℚ[X], (∀ x ∈ S, |aeval x q| < δ) ∧ |aeval a q - d| < δ := by
  set P : ℝ[X] := ∏ s ∈ S, (X - C s)
  have hPa : P.eval a ≠ 0 := by
    rw [eval_prod]
    refine Finset.prod_ne_zero_iff.2 fun s hs => ?_
    simp only [eval_sub, eval_X, eval_C]
    exact sub_ne_zero.2 fun h => ha (h ▸ hs)
  obtain ⟨q, hq⟩ := exists_rat_approx (C (d / P.eval a) * P) (insert a S) hδ
  refine ⟨q, fun x hx => ?_, ?_⟩
  · have h := hq x (Finset.mem_insert_of_mem hx)
    have hPx : P.eval x = 0 := by
      rw [eval_prod]
      exact Finset.prod_eq_zero hx (by simp only [eval_sub, eval_X, eval_C, sub_self])
    have h0 : (C (d / P.eval a) * P).eval x = 0 := by
      rw [eval_mul, hPx, mul_zero]
    rwa [h0, sub_zero] at h
  · have h := hq a (Finset.mem_insert_self a S)
    rwa [eval_mul, eval_C, div_mul_cancel₀ _ hPa] at h

/-! ### Density and cellularity in powers of the real line -/

/-- A set of real-valued functions that approximates every function uniformly on every finite set
of coordinates is dense in the product topology. -/
theorem dense_of_approx {ι : Type*} {D : Set (ι → ℝ)}
    (h : ∀ (I : Finset ι) (c : ι → ℝ) (ε : ℝ), 0 < ε → ∃ x ∈ D, ∀ i ∈ I, |x i - c i| < ε) :
    Dense D := by
  classical
  refine dense_iff_inter_open.2 fun U hU ⟨c, hc⟩ => ?_
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU c hc
  have hball : ∀ i ∈ I, ∃ ε > 0, Metric.ball (c i) ε ⊆ u i := fun i hi =>
    Metric.isOpen_iff.1 (hu i hi).1 _ (hu i hi).2
  choose! ε hε hεu using hball
  have key : ∀ J : Finset ι, J ⊆ I → ∃ δ > 0, ∀ i ∈ J, δ ≤ ε i := by
    intro J
    induction J using Finset.induction_on with
    | empty => exact fun _ => ⟨1, one_pos, by simp⟩
    | insert j J _ ih =>
      intro hJ
      obtain ⟨δ, hδ, hδJ⟩ := ih ((Finset.subset_insert _ _).trans hJ)
      refine ⟨min δ (ε j), lt_min hδ (hε j (hJ (Finset.mem_insert_self _ _))), fun i hi => ?_⟩
      rcases Finset.mem_insert.1 hi with rfl | hi
      · exact min_le_right _ _
      · exact (min_le_left _ _).trans (hδJ i hi)
  obtain ⟨δ, hδ, hδI⟩ := key I subset_rfl
  obtain ⟨x, hxD, hx⟩ := h I c δ hδ
  refine ⟨x, hsub fun i hi => hεu i hi ?_, hxD⟩
  rw [Metric.mem_ball, Real.dist_eq]
  exact (hx i (Finset.mem_coe.1 hi)).trans_le (hδI i hi)

/-- Hewitt–Marczewski–Pondiczery for powers of `ℝ` indexed by a set of size at most `𝔠`, in an
explicit form: if `e : ι → ℝ` is injective, the functions `i ↦ q (e i)`, `q` a polynomial with
rational coefficients, are dense in `ι → ℝ`. -/
theorem separableSpace_pi_real {ι : Type*} {e : ι → ℝ} (he : Injective e) :
    SeparableSpace (ι → ℝ) := by
  classical
  refine ⟨⟨range fun q : ℚ[X] => fun i => aeval (e i) q, countable_range _, ?_⟩⟩
  refine dense_of_approx fun I c ε hε => ?_
  suffices ∀ I : Finset ι, ∀ ε > 0, ∃ q : ℚ[X], ∀ i ∈ I, |aeval (e i) q - c i| < ε by
    obtain ⟨q, hq⟩ := this I ε hε
    exact ⟨_, mem_range_self q, hq⟩
  intro I
  induction I using Finset.induction_on with
  | empty => exact fun _ _ => ⟨0, by simp⟩
  | insert a I haI ih =>
    intro ε hε
    obtain ⟨q₀, hq₀⟩ := ih (ε / 2) (half_pos hε)
    have hea : e a ∉ I.image e := fun h => by
      obtain ⟨b, hb, hba⟩ := Finset.mem_image.1 h
      exact haI (he hba ▸ hb)
    obtain ⟨q, hq0, hqa⟩ := exists_rat_bump (I.image e) hea (c a - aeval (e a) q₀) (half_pos hε)
    refine ⟨q₀ + q, fun i hi => ?_⟩
    rw [map_add]
    rcases Finset.mem_insert.1 hi with rfl | hi
    · rw [show aeval (e i) q₀ + aeval (e i) q - c i = aeval (e i) q - (c i - aeval (e i) q₀) by
        ring]
      linarith
    · have h1 := hq₀ i hi
      have h2 := hq0 (e i) (Finset.mem_image_of_mem e hi)
      calc |aeval (e i) q₀ + aeval (e i) q - c i|
          = |(aeval (e i) q₀ - c i) + aeval (e i) q| := by ring_nf
        _ ≤ |aeval (e i) q₀ - c i| + |aeval (e i) q| := abs_add_le _ _
        _ < ε / 2 + ε / 2 := add_lt_add h1 h2
        _ = ε := add_halves ε

/-- A space admitting an inducing map with dense range into a separable space has countable
cellularity. -/
theorem topCellularity_le_aleph0_of_denseRange {X Y : Type} [TopologicalSpace X]
    [TopologicalSpace Y] [SeparableSpace Y] {f : X → Y} (hf : IsInducing f) (hd : DenseRange f) :
    topCellularity X ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro κ ⟨𝒰, hopen, hdisj, rfl⟩
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense Y
  have hpick : ∀ U : 𝒰, ∃ d ∈ D, ∃ V : Set Y, IsOpen V ∧ f ⁻¹' V = U ∧ d ∈ V := by
    intro U
    obtain ⟨V, hV, hVU⟩ := hf.isOpen_iff.1 (hopen U U.property).1
    obtain ⟨x, hx⟩ := (hopen U U.property).2
    have hVne : V.Nonempty := ⟨f x, by rw [← mem_preimage, hVU]; exact hx⟩
    obtain ⟨d, hdV, hdD⟩ := hDd.inter_open_nonempty V hV hVne
    exact ⟨d, hdD, V, hV, hVU, hdV⟩
  choose g hgD V hV hVU hgV using hpick
  have hinj : Injective fun U : 𝒰 => (⟨g U, hgD U⟩ : D) := by
    intro U W h
    simp only [Subtype.mk.injEq] at h
    by_contra hne
    have hne' : (U : Set X) ≠ W := fun h' => hne (Subtype.ext h')
    obtain ⟨x, hx⟩ := hd.exists_mem_open ((hV U).inter (hV W)) ⟨g U, hgV U, h ▸ hgV W⟩
    have hxU : x ∈ (U : Set X) := by rw [← hVU U]; exact hx.1
    have hxW : x ∈ (W : Set X) := by rw [← hVU W]; exact hx.2
    exact Set.disjoint_left.1 (hdisj U.property W.property hne') hxU hxW
  calc #𝒰 ≤ #D := mk_le_of_injective hinj
    _ ≤ ℵ₀ := mk_le_aleph0_iff.2 hDc.to_subtype

/-! ### An algebraically independent family of reals indexed by `ω₁ ⊕ ω₁` -/

/-- The type `ω₁` has cardinality `ℵ₁`. -/
theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
  rw [mk_toType, Ordinal.card_omega]

/-- The reals are transcendental over `ℚ`: they are uncountable. -/
theorem not_isAlgebraic_rat_real : ¬ Algebra.IsAlgebraic ℚ ℝ := by
  intro h
  have := Algebra.IsAlgebraic.cardinalMk_le_max ℚ ℝ
  rw [Cardinal.mk_real, Cardinal.mkRat, max_self] at this
  exact (Cardinal.aleph0_lt_continuum.trans_le this).false

/-- There is an algebraically independent family of reals indexed by `ω₁ ⊕ ω₁`. -/
theorem exists_family : ∃ r : OmegaOne ⊕ OmegaOne → ℝ, AlgebraicIndependent ℚ r := by
  obtain ⟨ι, x, hx⟩ := exists_isTranscendenceBasis' ℚ ℝ
  have hne : Nonempty ι := hx.nonempty_iff_transcendental.2
    (Algebra.transcendental_iff_not_isAlgebraic.2 not_isAlgebraic_rat_real)
  have hcard := hx.lift_cardinalMk_eq_max_lift
  simp only [lift_id, Cardinal.mk_real, Cardinal.mkRat] at hcard
  have hι : 𝔠 ≤ #ι := by
    by_contra hlt
    rw [not_le] at hlt
    have : ℵ₀ ⊔ #ι ⊔ ℵ₀ < 𝔠 :=
      max_lt (max_lt aleph0_lt_continuum hlt) aleph0_lt_continuum
    exact this.ne hcard.symm
  have hle : #(OmegaOne ⊕ OmegaOne) ≤ #ι := by
    rw [mk_sum, lift_id, mk_omegaOne, add_eq_self (aleph0_le_aleph 1)]
    exact aleph_one_le_continuum.trans hι
  obtain ⟨f⟩ := hle
  exact ⟨x ∘ f, hx.1.comp f f.injective⟩

/-- A fixed algebraically independent family of reals indexed by `ω₁ ⊕ ω₁`. -/
def r : OmegaOne ⊕ OmegaOne → ℝ := Classical.choose exists_family

/-- The family `r` is algebraically independent over `ℚ`. -/
theorem r_algebraicIndependent : AlgebraicIndependent ℚ r := Classical.choose_spec exists_family

/-- The family `r` is injective. -/
theorem r_injective : Injective r := r_algebraicIndependent.injective

/-! ### The field and its embeddings -/

/-- For `o = none`, the variable `t_j` is sent to `r (inl j)`; for `o = some γ`, it is sent to
`r (inl j)` when `j < γ` and to `r (inr j)` otherwise. -/
def idx : Option OmegaOne → OmegaOne → OmegaOne ⊕ OmegaOne
  | none, j => Sum.inl j
  | some γ, j => if j < γ then Sum.inl j else Sum.inr j

/-- Each `idx o` is injective. -/
theorem idx_injective (o : Option OmegaOne) : Injective (idx o) := by
  intro j k h
  cases o with
  | none => exact Sum.inl_injective h
  | some γ =>
    simp only [idx] at h
    split_ifs at h <;> simp_all

/-- The polynomial ring `ℚ[t_j : j < ω₁]`. -/
abbrev P : Type := MvPolynomial OmegaOne ℚ

/-- The evaluation of `ℚ[t_j : j < ω₁]` at the family `r ∘ idx o`. -/
def ev (o : Option OmegaOne) : P →ₐ[ℚ] ℝ := MvPolynomial.aeval (r ∘ idx o)

/-- Each evaluation `ev o` is injective. -/
theorem ev_injective (o : Option OmegaOne) : Injective (ev o : P →+* ℝ) :=
  r_algebraicIndependent.comp _ (idx_injective o)

/-- The rational function field `ℚ(t_j : j < ω₁)`. -/
def Witness : Type := FractionRing P

instance : Field Witness := inferInstanceAs (Field (FractionRing P))

instance : Algebra P Witness := inferInstanceAs (Algebra P (FractionRing P))

instance : IsFractionRing P Witness := inferInstanceAs (IsFractionRing P (FractionRing P))

/-- The field embeddings `ℚ(t_j : j < ω₁) → ℝ` extending `ev o`. -/
def emb (o : Option OmegaOne) : Witness →+* ℝ := IsFractionRing.lift (ev_injective o)

/-- `emb o` extends `ev o`. -/
theorem emb_algebraMap (o : Option OmegaOne) (p : P) :
    emb o (algebraMap P Witness p) = ev o p :=
  IsFractionRing.lift_algebraMap _ _

/-- All the embeddings at once. -/
def Φ (x : Witness) : Option OmegaOne → ℝ := fun o => emb o x

/-- The topology induced by the embeddings `emb o`. -/
instance : TopologicalSpace Witness := .induced Φ inferInstance

/-- The topology of `Witness` is induced by `Φ`. -/
theorem isInducing_Φ : IsInducing Φ := ⟨rfl⟩

/-- Each embedding is continuous. -/
theorem continuous_emb (o : Option OmegaOne) : Continuous (emb o) :=
  (continuous_apply o).comp isInducing_Φ.continuous

/-- `Φ` is a topological embedding. -/
theorem isEmbedding_Φ : IsEmbedding Φ :=
  ⟨isInducing_Φ, fun _ _ h => (emb none).injective (congrFun h none)⟩

/-! ### Topological field -/

/-- `Witness` is a Hausdorff topological field. -/
theorem isTopologicalField : IsTopologicalField Witness := by
  refine ⟨isEmbedding_Φ.t2Space, ?_, ?_, ?_, ?_⟩
  · refine isInducing_Φ.continuous_iff.2 (continuous_pi fun o => ?_)
    simp only [comp_def, Φ, map_add]
    exact ((continuous_emb o).comp continuous_fst).add ((continuous_emb o).comp continuous_snd)
  · refine isInducing_Φ.continuous_iff.2 (continuous_pi fun o => ?_)
    simp only [comp_def, Φ, map_neg]
    exact (continuous_emb o).neg
  · refine isInducing_Φ.continuous_iff.2 (continuous_pi fun o => ?_)
    simp only [comp_def, Φ, map_mul]
    exact ((continuous_emb o).comp continuous_fst).mul ((continuous_emb o).comp continuous_snd)
  · refine isInducing_Φ.continuousOn_iff.2 (continuousOn_pi.2 fun o => ?_)
    simp only [comp_def, Φ, map_inv₀]
    exact (continuous_emb o).continuousOn.inv₀ fun x hx => (_root_.map_ne_zero _).2 hx

/-! ### Countable cellularity -/

/-- Evaluation of `emb o` at the image of a one-variable polynomial in `t_β`. -/
theorem emb_poly (o : Option OmegaOne) (β : OmegaOne) (q : ℚ[X]) :
    emb o (algebraMap P Witness (aeval (MvPolynomial.X β) q)) = aeval (r (idx o β)) q := by
  rw [emb_algebraMap, ev, ← Polynomial.aeval_algHom_apply, MvPolynomial.aeval_X, comp_apply]

/-- The embeddings jointly approximate any targets on finitely many coordinates. -/
theorem exists_approx (S : Finset OmegaOne) (c : Option OmegaOne → ℝ) :
    ∀ ε > 0, ∃ x : Witness, |emb none x - c none| < ε ∧
      ∀ s ∈ S, |emb (some s) x - c (some s)| < ε := by
  classical
  induction S using Finset.induction_on_min with
  | empty =>
    intro ε hε
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show c none - ε < c none + ε by linarith)
    refine ⟨(q : Witness), ?_, by simp⟩
    rw [map_ratCast]
    exact abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩
  | insert β S hβ ih =>
    intro ε hε
    obtain ⟨x, hx0, hxS⟩ := ih (ε / 2) (half_pos hε)
    have hne : r (Sum.inr β) ∉ ({r (Sum.inl β)} : Finset ℝ) := by
      simp only [Finset.mem_singleton]
      exact fun h => Sum.inr_ne_inl (r_injective h)
    obtain ⟨q, hq0, hqa⟩ := exists_rat_bump {r (Sum.inl β)} hne
      (c (some β) - emb (some β) x) (half_pos hε)
    have hq0' := hq0 _ (Finset.mem_singleton_self _)
    set y : Witness := algebraMap P Witness (aeval (MvPolynomial.X β) q)
    have small : ∀ o, idx o β = Sum.inl β → ∀ t, |emb o x - t| < ε / 2 →
        |emb o (x + y) - t| < ε := by
      intro o ho t ht
      rw [map_add, emb_poly, ho]
      calc |emb o x + aeval (r (Sum.inl β)) q - t|
          = |(emb o x - t) + aeval (r (Sum.inl β)) q| := by ring_nf
        _ ≤ |emb o x - t| + |aeval (r (Sum.inl β)) q| := abs_add_le _ _
        _ < ε / 2 + ε / 2 := add_lt_add ht hq0'
        _ = ε := add_halves ε
    refine ⟨x + y, small none rfl _ hx0, fun s hs => ?_⟩
    rcases Finset.mem_insert.1 hs with rfl | hs
    · rw [map_add, emb_poly, show idx (some s) s = Sum.inr s by simp [idx],
        show emb (some s) x + aeval (r (Sum.inr s)) q - c (some s) =
          aeval (r (Sum.inr s)) q - (c (some s) - emb (some s) x) by ring]
      linarith
    · exact small (some s) (by simp only [idx, hβ s hs, ↓reduceIte]) _ (hxS s hs)

/-- `Witness` is dense in `ℝ ^ Option ω₁`. -/
theorem denseRange_Φ : DenseRange Φ := by
  classical
  refine dense_of_approx fun I c ε hε => ?_
  obtain ⟨x, hx0, hxS⟩ := exists_approx (I.preimage some (Option.some_injective _).injOn) c ε hε
  refine ⟨Φ x, mem_range_self x, fun o _ => ?_⟩
  cases o with
  | none => exact hx0
  | some s => exact hxS s (Finset.mem_preimage.2 ‹_›)

/-- `Option ω₁` injects into `ℝ`. -/
theorem exists_injective_option_real : ∃ e : Option OmegaOne → ℝ, Injective e := by
  have : #(Option OmegaOne) ≤ #ℝ := by
    rw [mk_option, mk_omegaOne, Cardinal.mk_real]
    rw [add_one_eq (aleph0_le_aleph 1)]
    exact aleph_one_le_continuum
  obtain ⟨f⟩ := this
  exact ⟨f, f.injective⟩

/-- `Witness` has countable cellularity. -/
theorem topCellularity_le : topCellularity Witness ≤ ℵ₀ := by
  obtain ⟨e, he⟩ := exists_injective_option_real
  have := separableSpace_pi_real he
  exact topCellularity_le_aleph0_of_denseRange isInducing_Φ denseRange_Φ

/-! ### Non-separability -/

/-- `Witness` is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace Witness := by
  intro hs
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense Witness
  have hfr : ∀ z : Witness, ∃ a b : P, algebraMap P Witness a / algebraMap P Witness b = z :=
    fun z => let ⟨a, b, _, h⟩ := IsFractionRing.div_surjective P z; ⟨a, b, h⟩
  choose A B hAB using hfr
  set V : Set OmegaOne := ⋃ z ∈ D, (((A z).vars ∪ (B z).vars : Finset OmegaOne) : Set OmegaOne)
  have hV : V.Countable := hDc.biUnion fun z _ => Finset.countable_toSet _
  obtain ⟨u, hu⟩ := OmegaOne.bddAbove_of_countable hV
  obtain ⟨γ, hγ⟩ := exists_gt u
  have hagree : ∀ p : P, (∀ j ∈ p.vars, j < γ) → ev none p = ev (some γ) p := by
    intro p hp
    refine MvPolynomial.hom_congr_vars (f₁ := (ev none : P →+* ℝ))
      (f₂ := (ev (some γ) : P →+* ℝ)) ?_ (fun i hi _ => ?_) rfl
    · ext a
      simp only [ev, eq_ratCast]
    · simp only [ev, RingHom.coe_coe, MvPolynomial.aeval_X, comp_apply, idx, hp i hi, ↓reduceIte]
  have hvA : ∀ z ∈ D, ∀ j ∈ (A z).vars, j < γ := fun z hz j hj =>
    (hu (mem_biUnion hz (by simp [hj]))).trans_lt hγ
  have hvB : ∀ z ∈ D, ∀ j ∈ (B z).vars, j < γ := fun z hz j hj =>
    (hu (mem_biUnion hz (by simp [hj]))).trans_lt hγ
  have hE : IsClosed {z : Witness | emb none z = emb (some γ) z} :=
    isClosed_eq (continuous_emb _) (continuous_emb _)
  have hsub : D ⊆ {z : Witness | emb none z = emb (some γ) z} := by
    intro z hz
    simp only [mem_ofPred_eq]
    rw [← hAB z, map_div₀, map_div₀, emb_algebraMap, emb_algebraMap, emb_algebraMap,
      emb_algebraMap, hagree _ (hvA z hz), hagree _ (hvB z hz)]
  have hcl := hE.closure_subset_iff.2 hsub
  rw [hDd.closure_eq] at hcl
  have ht := hcl (mem_univ (algebraMap P Witness (MvPolynomial.X γ)))
  simp only [mem_ofPred_eq, emb_algebraMap, ev, MvPolynomial.aeval_X, comp_apply, idx,
    lt_irrefl, ite_false] at ht
  exact Sum.inl_ne_inr (r_injective ht)

/-- Shakhmatov's question (Problem 10.15 of Arhangel'skii's chapter) has a negative answer: the
field `ℚ(t_j : j < ω₁)`, topologized by `ω₁` many embeddings into `ℝ`, is a Hausdorff topological
field of countable cellularity that is not separable. -/
theorem disproved : ¬ ShakhmatovCccTopologicalFieldSeparable := fun h =>
  not_separableSpace (h Witness isTopologicalField topCellularity_le)

end TopologyByExample.OpenProblems.Solutions.TbeOp1570

end
end
end _Consolidated_003

-- Source: TbeOp2258.lean
section _Consolidated_004

/-!
# Refutation of Martin's conjecture (`TBE-OP-2258`)

We refute `TBE-OP-2258` (`MartinDevelopableScottDomainIffCechComplete`): there exists a
Čech-complete Moore space (`BennettLutzerMooreSpace.Space`) that is not Scott-domain
representable.

Every bounded-complete continuous dcpo `(D, ≤)` satisfies a finite-intersection-property
compactness principle on the upper closures `{x ∈ max(D) | k ≤ x}` of way-below elements:
finite intersections yield finite upper-bounded sets, whose suprema form a directed set in `D`,
and Zorn's lemma lifts the directed supremum to a maximal element. Applying this to
`BennettLutzerMooreSpace.not_fip_intersection_basicNbhd` yields a direct contradiction.

## References

* H. Bennett, D. Lutzer, *Scott-representability of some spaces of Tall and Miškin*,
  Applied General Topology 9(2) (2008), 281–292, Lemma 2.3, Corollary 2.4, §3(d).
* H. Bennett, D. Lutzer, G. M. Reed, *Domain representability and the Choquet game in Moore
  and BCO-spaces*, Topology Appl. 155 (2008), 445–458.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.RecentProgress2
open TopologyByExample.BennettLutzerMooreSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2258

theorem isMooreSpace_bennettLutzer : IsMooreSpace BennettLutzerMooreSpace.Space :=
  ⟨inferInstance, inferInstance, devCover,
    fun m => ⟨devCover_isOpen m, devCover_sUnion m⟩,
    fun z U hU hzU => by
      obtain ⟨m, hm⟩ := devCover_star_subset z U hU hzU
      refine ⟨m, fun w hw => hm ?_⟩
      obtain ⟨V, ⟨hVm, hzV⟩, hwV⟩ := hw
      exact mem_iUnion₂.2 ⟨V, ⟨hVm, hzV⟩, hwV⟩⟩

theorem isCechComplete_bennettLutzer : IsCechComplete BennettLutzerMooreSpace.Space :=
  ⟨inferInstance, isGDelta_range_stoneCechUnit⟩

theorem not_isScottDomainRepresentable_bennettLutzer :
    ¬ IsScottDomainRepresentable BennettLutzerMooreSpace.Space := by
  rintro ⟨D, po, hdir, hbc, hcont, ⟨e⟩⟩
  let : PartialOrder D := po
  let isDir (S : Set D) : Prop :=
    S.Nonempty ∧ ∀ a ∈ S, ∀ b ∈ S, ∃ c ∈ S, a ≤ c ∧ b ≤ c
  let hasSup (S : Set D) (s : D) : Prop :=
    (∀ a ∈ S, a ≤ s) ∧ ∀ u : D, (∀ a ∈ S, a ≤ u) → s ≤ u
  let wayBelow (k d : D) : Prop :=
    ∀ S : Set D, ∀ s : D, isDir S → hasSup S s → d ≤ s → ∃ a ∈ S, k ≤ a
  let tScott : TopologicalSpace D :=
    { IsOpen := fun U =>
        (∀ a ∈ U, ∀ b : D, a ≤ b → b ∈ U) ∧
        ∀ S : Set D, ∀ s : D, isDir S → hasSup S s → s ∈ U → (S ∩ U).Nonempty
      isOpen_univ := ⟨fun _ _ _ _ => trivial, fun _ _ hS _ _ =>
        let ⟨a, ha⟩ := hS.1; ⟨a, ha, trivial⟩⟩
      isOpen_inter := fun _ _ hU hV =>
        ⟨fun a ha b hab => ⟨hU.1 a ha.1 b hab, hV.1 a ha.2 b hab⟩,
         fun S s hS hs hUV =>
          let ⟨a, haS, haU⟩ := hU.2 S s hS hs hUV.1
          let ⟨b, hbS, hbV⟩ := hV.2 S s hS hs hUV.2
          let ⟨c, hcS, hac, hbc⟩ := hS.2 a haS b hbS
          ⟨c, hcS, hU.1 a haU c hac, hV.1 b hbV c hbc⟩⟩
      isOpen_sUnion := fun _ h𝒮 =>
        ⟨fun a ⟨U, hU, haU⟩ b hab => ⟨U, hU, (h𝒮 U hU).1 a haU b hab⟩,
         fun S s hS hs ⟨U, hU, hsU⟩ =>
          let ⟨a, haS, haU⟩ := (h𝒮 U hU).2 S s hS hs hsU
          ⟨a, haS, U, hU, haU⟩⟩ }
  let MaxD := {d : D // ∀ x : D, d ≤ x → x = d}
  -- Every element of a dcpo lies below some maximal element (by Zorn's lemma).
  have hmax : ∀ d : D, ∃ m : MaxD, d ≤ m.val := by
    intro d
    obtain ⟨m, hdm, hm⟩ := zorn_le_nonempty₀ (Ici d) (fun c hc hchain a ha => by
      have hcdir : isDir c := ⟨⟨a, ha⟩, fun x hx y hy => by
        rcases hchain.total hx hy with hxy | hyx
        · exact ⟨y, hy, hxy, le_rfl⟩
        · exact ⟨x, hx, le_rfl, hyx⟩⟩
      obtain ⟨s, hs⟩ := hdir c hcdir
      exact ⟨s, le_trans (hc ha) (hs.1 a ha), fun b hb => hs.1 b hb⟩) d le_rfl
    exact ⟨⟨m, fun x hmx => le_antisymm (hm.le_of_ge (le_trans hdm hmx) hmx) hmx⟩, hdm⟩
  -- For each `y : Cantor`, choose `k y ∈ D` with
  -- `e (limit y) ∈ B(k y) ⊆ C(k y) ⊆ e '' basicNbhd y 0`.
  have hopen_way : ∀ k : D, @IsOpen D tScott {d : D | wayBelow k d} := by
    intro k
    refine ⟨fun a ha b hab S s hS hs hbs => ha S s hS hs (le_trans hab hbs), ?_⟩
    intro S s hS hs hks
    -- Interpolation in a continuous dcpo: if `k ≪ s` and `s = ⋁ S` directed, `∃ a ∈ S, k ≪ a`.
    let T : Set D := ⋃ a ∈ S, {x : D | wayBelow x a}
    have hTdir : isDir T := by
      obtain ⟨a₀, ha₀⟩ := hS.1
      obtain ⟨x₀, hx₀⟩ := (hcont a₀).1.1
      refine ⟨⟨x₀, mem_iUnion₂.2 ⟨a₀, ha₀, hx₀⟩⟩, ?_⟩
      intro x hx y hy
      obtain ⟨a, haS, hxa⟩ := mem_iUnion₂.1 hx
      obtain ⟨b, hbS, hyb⟩ := mem_iUnion₂.1 hy
      obtain ⟨c, hcS, hac, hbc⟩ := hS.2 a haS b hbS
      have hxc : wayBelow x c := fun S' s' hS' hs' hcs' => hxa S' s' hS' hs' (le_trans hac hcs')
      have hyc : wayBelow y c := fun S' s' hS' hs' hcs' => hyb S' s' hS' hs' (le_trans hbc hcs')
      obtain ⟨z, hzc, hxz, hyz⟩ := (hcont c).1.2 x hxc y hyc
      exact ⟨z, mem_iUnion₂.2 ⟨c, hcS, hzc⟩, hxz, hyz⟩
    have hTsup : hasSup T s := by
      refine ⟨fun x hx => ?_, fun u hu => ?_⟩
      · obtain ⟨a, haS, hxa⟩ := mem_iUnion₂.1 hx
        exact le_trans ((hcont a).2.1 x hxa) (hs.1 a haS)
      · exact hs.2 u fun a haS => (hcont a).2.2 u fun x hxa => hu x (mem_iUnion₂.2 ⟨a, haS, hxa⟩)
    obtain ⟨x, hxT, hkx⟩ := hks T s hTdir hTsup le_rfl
    obtain ⟨a, haS, hxa⟩ := mem_iUnion₂.1 hxT
    exact ⟨a, haS, fun S' s' hS' hs' has' => by
      obtain ⟨b, hbS', hxb⟩ := hxa S' s' hS' hs' has'
      exact ⟨b, hbS', le_trans hkx hxb⟩⟩
  have hchoose : ∀ y : Cantor, ∃ k : D,
      wayBelow k (e (Space.limit y)).val ∧
      ∀ z : Space, k ≤ (e z).val → z ∈ basicNbhd y 0 := by
    intro y
    have hUopen : @IsOpen MaxD (@instTopologicalSpaceSubtype D _ tScott)
        (e '' basicNbhd y 0) :=
      e.isOpenMap _ (isOpen_basicNbhd y 0)
    rw [isOpen_induced_iff] at hUopen
    obtain ⟨U, hUo, hUeq⟩ := hUopen
    have hyU : (e (Space.limit y)).val ∈ U := by
      have : e (Space.limit y) ∈ Subtype.val ⁻¹' U := by
        rw [hUeq]
        exact ⟨Space.limit y, limit_mem_basicNbhd y 0, rfl⟩
      exact this
    obtain ⟨k, hky, hkU⟩ := hUo.2 _ _ (hcont (e (Space.limit y)).val).1
      (hcont (e (Space.limit y)).val).2 hyU
    refine ⟨k, hky, fun z hkz => ?_⟩
    have hzU : e z ∈ Subtype.val ⁻¹' U := hUo.1 k hkU (e z).val hkz
    rw [hUeq] at hzU
    obtain ⟨w, hw, hwz⟩ := hzU
    exact (e.injective hwz) ▸ hw
  choose k hky hkN using hchoose
  let B : Cantor → Set Space := fun y => {z | wayBelow (k y) (e z).val}
  let C : Cantor → Set Space := fun y => {z | k y ≤ (e z).val}
  have hBo : ∀ y, IsOpen (B y) := fun y => by
    have h1 : @IsOpen MaxD (@instTopologicalSpaceSubtype D _ tScott)
        (Subtype.val ⁻¹' {d : D | wayBelow (k y) d}) :=
      (hopen_way (k y)).preimage (@continuous_subtypeVal D tScott _)
    exact h1.preimage e.continuous
  have hBC : ∀ y, B y ⊆ C y := fun y z hz => (hcont (e z).val).2.1 (k y) hz
  obtain ⟨I, hFIP, hEmpty⟩ := not_fip_intersection_basicNbhd B C hBo hky hBC hkN
  -- Since `D` is bounded-complete, the finite suprema of `{k y | y ∈ F}` form a directed set.
  let supF : ∀ F : Finset Cantor, F.Nonempty → (↑F : Set Cantor) ⊆ I →
      ∃ s : D, hasSup (k '' (↑F : Set Cantor)) s := by
    intro F hFne hFI
    obtain ⟨z, hz⟩ := hFIP F hFne hFI
    rw [mem_iInter₂] at hz
    refine hbc (k '' (↑F : Set Cantor)) ⟨(e z).val, ?_⟩
    rintro _ ⟨y, hyF, rfl⟩
    exact hz y hyF
  let S : Set D := {s : D | ∃ F : Finset Cantor, F.Nonempty ∧ (↑F : Set Cantor) ⊆ I ∧
    hasSup (k '' (↑F : Set Cantor)) s}
  have hIne : I.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    rw [h] at hEmpty
    have : Space.limit (fun _ => false) ∈ (⋂ y ∈ (∅ : Set Cantor), C y) := by simp only [
        mem_empty_iff_false, iInter_of_empty, iInter_univ, mem_univ]
    rw [hEmpty] at this
    exact this
  have hSdir : isDir S := by
    obtain ⟨y₀, hy₀⟩ := hIne
    obtain ⟨s₀, hs₀⟩ := supF {y₀} (Finset.singleton_nonempty y₀)
      (by simpa only [Finset.coe_singleton, singleton_subset_iff] using hy₀)
    refine ⟨⟨s₀, {y₀}, Finset.singleton_nonempty y₀, by simpa using hy₀, hs₀⟩, ?_⟩
    rintro a ⟨F₁, hF₁ne, hF₁I, ha⟩ b ⟨F₂, hF₂ne, hF₂I, hb⟩
    classical
    have hF12ne : (F₁ ∪ F₂).Nonempty := hF₁ne.mono Finset.subset_union_left
    have hF12I : (↑(F₁ ∪ F₂) : Set Cantor) ⊆ I := by
      rw [Finset.coe_union]
      exact union_subset hF₁I hF₂I
    obtain ⟨c, hc⟩ := supF (F₁ ∪ F₂) hF12ne hF12I
    refine ⟨c, ⟨F₁ ∪ F₂, hF12ne, hF12I, hc⟩, ?_, ?_⟩
    · exact ha.2 c fun _ ⟨y, hy, hyEq⟩ => hyEq ▸ hc.1 _ ⟨y, Finset.mem_union_left F₂ hy, rfl⟩
    · exact hb.2 c fun _ ⟨y, hy, hyEq⟩ => hyEq ▸ hc.1 _ ⟨y, Finset.mem_union_right F₁ hy, rfl⟩
  obtain ⟨s, hs⟩ := hdir S hSdir
  obtain ⟨m, hsm⟩ := hmax s
  have hm_inter : e.symm m ∈ ⋂ y ∈ I, C y := by
    rw [mem_iInter₂]
    intro y hyI
    change k y ≤ (e (e.symm m)).val
    rw [e.apply_symm_apply]
    obtain ⟨sy, hsy⟩ := supF {y} (Finset.singleton_nonempty y) (by simpa using hyI)
    have hky_le : k y ≤ sy := hsy.1 (k y) ⟨y, Finset.mem_singleton_self y, rfl⟩
    have hsy_le : sy ≤ s := hs.1 sy ⟨{y}, Finset.singleton_nonempty y, by simpa using hyI, hsy⟩
    exact le_trans (le_trans hky_le hsy_le) hsm
  rw [hEmpty] at hm_inter
  exact hm_inter

/-- **Refutation of `TBE-OP-2258` (`MartinDevelopableScottDomainIffCechComplete`).**
Bennett and Lutzer's Moore space is Čech-complete but not Scott-domain representable. -/
theorem not_martinDevelopableScottDomainIffCechComplete :
    ¬ MartinDevelopableScottDomainIffCechComplete := by
  intro h
  exact not_isScottDomainRepresentable_bennettLutzer
    ((h BennettLutzerMooreSpace.Space isMooreSpace_bennettLutzer).2 isCechComplete_bennettLutzer)

end TopologyByExample.OpenProblems.Solutions.TbeOp2258

end
end _Consolidated_004

-- Source: TbeOp3091/Cover.lean
section _Consolidated_005

/-!
# Locally finite covers with discrete layers and private centers

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3091

open Set Filter Topology TopologicalSpace Function

noncomputable section

variable {X : Type} [MetricSpace X]

private theorem private_subcover {I : Type} (V : I → Set X) (hv : ∀ x, ∃ i, x ∈ V i)
    (hl : LocallyFinite V) : ∃ J : Set I, (∀ x, ∃ i ∈ J, x ∈ V i) ∧
      ∀ i ∈ J, ∃ x ∈ V i, ∀ j ∈ J, x ∈ V j → j = i := by
  classical
  let S := {J : Set I | ∀ x, ∃ i ∈ J, x ∈ V i}
  have chainCover : ∀ c ⊆ S, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ lb ∈ S, ∀ s ∈ c, lb ⊆ s := by
    intro c hc chain hne
    refine ⟨⋂₀ c, ?_, fun _ h ↦ sInter_subset_of_mem h⟩
    intro x
    let T := {i | x ∈ V i}
    have hT : T.Finite := hl.point_finite x
    let f (A : Set I) := A ∩ T
    have hf : (f '' c).Finite := hT.powerset.subset (by
      rintro _ ⟨A, -, rfl⟩
      exact inter_subset_right)
    obtain ⟨K, hK⟩ := hf.exists_minimal (hne.image f)
    obtain ⟨A, hA, rfl⟩ := hK.prop
    obtain ⟨i, hi, hx⟩ := hc hA x
    refine ⟨i, mem_sInter.mpr fun D hD ↦ ?_, hx⟩
    rcases chain.total hA hD with h | h
    · exact h hi
    · exact (hK.le_of_le (mem_image_of_mem f hD) (inter_subset_inter_left _ h) ⟨hi, hx⟩).1
  obtain ⟨J, -, hJ⟩ := zorn_superset_nonempty S chainCover
    univ (fun x ↦ (hv x).imp fun i hi ↦ ⟨trivial, hi⟩)
  · refine ⟨J, hJ.prop, fun i hi ↦ ?_⟩
    by_contra! h
    have cov : J \ {i} ∈ S := by
      intro x
      obtain ⟨j, hj, hx⟩ := hJ.prop x
      by_cases he : j = i
      · subst j
        obtain ⟨k, hk, hxk, hki⟩ := h x hx
        exact ⟨k, ⟨hk, hki⟩, hxk⟩
      · exact ⟨j, ⟨hj, he⟩, hx⟩
    exact (hJ.le_of_le cov sdiff_subset hi).2 rfl

/-- A locally finite open cover divided into discrete layers, with a private point per member. -/
structure ColoredCover (X : Type) [MetricSpace X] where
  /-- Index set for the open sets. -/
  I : Type
  /-- Members of the cover. -/
  U : I → Set X
  /-- An open neighborhood from the cover around each point. -/
  covers : ∀ x, ∃ i, x ∈ U i
  /-- All members are open. -/
  opened : ∀ i, IsOpen (U i)
  /-- The entire family is locally finite. -/
  finiteNear : LocallyFinite U
  /-- Discrete layer of a member. -/
  color : I → ℕ
  /-- A neighborhood can intersect at most one member of a given layer. -/
  discrete : ∀ n x, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ ∀ i j,
    color i = n → color j = n → (W ∩ U i).Nonempty → (W ∩ U j).Nonempty → i = j
  /-- Chosen center of each member. -/
  center : I → X
  /-- Each center belongs to its member. -/
  center_mem : ∀ i, center i ∈ U i
  /-- It belongs to no other member. -/
  sole : ∀ i j, center i ∈ U j → j = i

/-- Neighborhoods satisfying a hereditary smallness condition have a colored cover refinement. -/
theorem colored_cover_exists (small : Set X → Prop)
    (down : ∀ {A B : Set X}, A ⊆ B → small B → small A)
    (localSmall : ∀ x : X, ∃ W ∈ 𝓝 x, small W) :
    ∃ C : ColoredCover X, ∀ i, small (C.U i) := by
  classical
  let : SigmaDiscreteBase X := sigmaDiscreteBase_of_metrizableSpace
  obtain ⟨B, base, disc⟩ := SigmaDiscreteBase.exists_basis (X := X)
  let I := {U : Set X // (U ∈ ⋃ n, B n) ∧ small U}
  have co (x : X) : ∃ i : I, x ∈ i.val := by
    obtain ⟨W, hw, hs⟩ := localSmall x
    obtain ⟨U, hu, hx, hsub⟩ := base.mem_nhds_iff.mp hw
    exact ⟨⟨U, hu, down hsub hs⟩, hx⟩
  obtain ⟨V, vo, vc, vl, vs⟩ := precise_refinement (fun i : I ↦ i.val)
    (fun i ↦ base.isOpen i.property.1) (iUnion_eq_univ_iff.mpr co)
  obtain ⟨J, hJ, priv⟩ := private_subcover V (iUnion_eq_univ_iff.mp vc) vl
  choose ctr hctr hsole using fun i : ↥J ↦ priv i.val i.property
  choose col hcol using fun i : I ↦ mem_iUnion.mp i.property.1
  refine ⟨⟨↥J, fun i ↦ V i.val, ?_, fun i ↦ vo i.val, vl.comp_injective Subtype.val_injective,
    fun i ↦ col i.val, ?_, ctr, hctr, fun i j h ↦ Subtype.ext (hsole i j.val j.property h)⟩,
    fun i ↦ down (vs i.val) i.val.property.2⟩
  · intro x
    obtain ⟨i, hi, hv⟩ := hJ x
    exact ⟨⟨i, hi⟩, hv⟩
  · intro n x
    obtain ⟨W, hw, hx, hdis⟩ := disc n x
    refine ⟨W, hw, hx, fun i j hi hj ⟨a, ha, hai⟩ ⟨b, hb, hbj⟩ ↦ ?_⟩
    let i' : ↥(B n) := ⟨i.val.val, hi ▸ hcol i.val⟩
    let j' : ↥(B n) := ⟨j.val.val, hj ▸ hcol j.val⟩
    have he := hdis i' j' ⟨a, ha, vs i.val hai⟩ ⟨b, hb, vs j.val hbj⟩
    have eqset : i.val.val = j.val.val := congrArg (fun v : ↥(B n) ↦ v.val) he
    exact Subtype.ext (Subtype.ext eqset)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3091

end
end _Consolidated_005

-- Source: TbeOp3191.lean
section _Consolidated_006

/-!
# Resolution of TBE-OP-3191

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3191

open Set Filter Function Topology
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.RecentProgress2

variable {X : Type}

lemma cp_tendsto_iff [TopologicalSpace X] {α : Type} {l : Filter α} (f : α → CpSpace X)
    (x : CpSpace X) :
    Tendsto f l (𝓝 x) ↔ ∀ p : X, Tendsto (fun a => (f a).val p) l (𝓝 (x.val p)) := by
  have h1 : Tendsto f l (𝓝 x) ↔ Tendsto (fun a => (f a).val) l (𝓝 x.val) :=
    tendsto_subtype_rng (p := fun g : X → ℝ => Continuous g)
  rw [h1, tendsto_pi_nhds]

/-- The filter of pairs `n < m` in `I` beyond `k`. -/
def pairFilter (I : Set ℕ) : Filter (ℕ × ℕ) :=
  ⨅ k : ℕ, 𝓟 {q : ℕ × ℕ | q.1 ∈ I ∧ q.2 ∈ I ∧ k < q.1 ∧ q.1 < q.2}

lemma pairFilter_basis (I : Set ℕ) :
    (pairFilter I).HasBasis (fun _ : ℕ => True)
      (fun k => {q : ℕ × ℕ | q.1 ∈ I ∧ q.2 ∈ I ∧ k < q.1 ∧ q.1 < q.2}) := by
  apply hasBasis_iInf_principal
  intro a b
  refine ⟨max a b, ?_, ?_⟩
  · rintro q ⟨h1, h2, h3, h4⟩
    exact ⟨h1, h2, lt_of_le_of_lt (le_max_left _ _) h3, h4⟩
  · rintro q ⟨h1, h2, h3, h4⟩
    exact ⟨h1, h2, lt_of_le_of_lt (le_max_right _ _) h3, h4⟩

lemma pair_iff_tendsto {Y : Type} [TopologicalSpace Y] (s : ℕ → ℕ → Y) (x : Y) (I : Set ℕ) :
    (∀ U ∈ 𝓝 x, ∃ k : ℕ, ∀ n ∈ I, ∀ m ∈ I, k < n → n < m → s n m ∈ U) ↔
      Tendsto (fun q : ℕ × ℕ => s q.1 q.2) (pairFilter I) (𝓝 x) := by
  rw [(pairFilter_basis I).tendsto_left_iff]
  constructor
  · intro h U hU
    obtain ⟨k, hk⟩ := h U hU
    exact ⟨k, trivial, fun q ⟨h1, h2, h3, h4⟩ => hk _ h1 _ h2 h3 h4⟩
  · intro h U hU
    obtain ⟨k, -, hk⟩ := h U hU
    exact ⟨k, fun n hn m hm h3 h4 => @hk (n, m) ⟨hn, hm, h3, h4⟩⟩

lemma pair_iff [TopologicalSpace X] (s : ℕ → ℕ → CpSpace X) (x : CpSpace X) (I : Set ℕ) :
    (∀ U ∈ 𝓝 x, ∃ k : ℕ, ∀ n ∈ I, ∀ m ∈ I, k < n → n < m → s n m ∈ U) ↔
      ∀ p : X, ∀ ε > 0, ∃ k : ℕ, ∀ n ∈ I, ∀ m ∈ I, k < n → n < m →
        |(s n m).val p - x.val p| < ε := by
  rw [pair_iff_tendsto, cp_tendsto_iff]
  refine forall_congr' fun p => ?_
  rw [(pairFilter_basis I).tendsto_iff Metric.nhds_basis_ball]
  constructor
  · intro h ε hε
    obtain ⟨k, -, hk⟩ := h ε hε
    refine ⟨k, fun n hn m hm h3 h4 => ?_⟩
    have := hk (n, m) ⟨hn, hm, h3, h4⟩
    rwa [Metric.mem_ball, Real.dist_eq] at this
  · intro h ε hε
    obtain ⟨k, hk⟩ := h ε hε
    refine ⟨k, trivial, fun q ⟨h1, h2, h3, h4⟩ => ?_⟩
    rw [Metric.mem_ball, Real.dist_eq]
    exact hk _ h1 _ h2 h3 h4

/-- Lemma A: distinct points taken from a convergent sequence converge to its limit. -/
lemma tendsto_of_injective_mem_range {Y : Type} [TopologicalSpace Y] {s : ℕ → Y} {x : Y}
    (hs : Tendsto s atTop (𝓝 x)) {a : ℕ → Y} (ha : Injective a) (hr : ∀ j, a j ∈ range s) :
    Tendsto a atTop (𝓝 x) := by
  rw [← Nat.cofinite_eq_atTop]
  intro U hU
  obtain ⟨M, hM⟩ := mem_atTop_sets.1 (hs hU)
  rw [mem_map, mem_cofinite]
  refine (((finite_Iio M).image s).preimage ha.injOn).subset ?_
  intro j hj
  obtain ⟨m, hm⟩ := hr j
  refine ⟨m, ?_, hm⟩
  by_contra hmM
  exact hj (show a j ∈ U from hm ▸ hM m (not_lt.1 hmM))

/-- `H k m = x + ∑_{j ≤ k} |g j m - y j| + δ m`. -/
def H [TopologicalSpace X] (x : CpSpace X) (g : ℕ → ℕ → CpSpace X) (y : ℕ → CpSpace X)
    (δ : ℕ → ℝ) (k m : ℕ) : CpSpace X :=
  ⟨fun p => x.val p + (∑ j ∈ Finset.range (k + 1), |(g j m).val p - (y j).val p|) + δ m,
    (x.property.add
      (continuous_finsetSum _ fun j _ => ((g j m).property.sub (y j).property).abs)).add
      continuous_const⟩

lemma H_bound [TopologicalSpace X] (x : CpSpace X) (g : ℕ → ℕ → CpSpace X) (y : ℕ → CpSpace X)
    (δ : ℕ → ℝ) {a k : ℕ} (hak : a ≤ k) (m : ℕ) (p : X) :
    |(g a m).val p - (y a).val p| ≤ (H x g y δ k m).val p - x.val p - δ m := by
  have : (H x g y δ k m).val p - x.val p - δ m =
      ∑ j ∈ Finset.range (k + 1), |(g j m).val p - (y j).val p| := by
    simp only [H]; ring
  rw [this]
  exact Finset.single_le_sum (f := fun j => |(g j m).val p - (y j).val p|)
    (fun j _ => abs_nonneg _) (Finset.mem_range.2 (Nat.lt_succ_of_le hak))

lemma H_tendsto [TopologicalSpace X] (x : CpSpace X) (g : ℕ → ℕ → CpSpace X)
    (y : ℕ → CpSpace X) (δ : ℕ → ℝ) (hg : ∀ j, Tendsto (g j) atTop (𝓝 (y j)))
    (hδ : Tendsto δ atTop (𝓝 0)) (k : ℕ) : Tendsto (H x g y δ k) atTop (𝓝 x) := by
  rw [cp_tendsto_iff]
  intro p
  have hgp : ∀ j, Tendsto (fun m => (g j m).val p) atTop (𝓝 ((y j).val p)) :=
    fun j => (cp_tendsto_iff _ _).1 (hg j) p
  have : Tendsto
      (fun m => x.val p + (∑ j ∈ Finset.range (k + 1), |(g j m).val p - (y j).val p|) + δ m)
      atTop (𝓝 (x.val p + (∑ j ∈ Finset.range (k + 1), |(y j).val p - (y j).val p|) + 0)) :=
    (tendsto_const_nhds.add (tendsto_finsetSum _ fun j _ =>
      ((hgp j).sub tendsto_const_nhds).abs)).add hδ
  simpa only [H, sub_self, abs_zero, Finset.sum_const_zero, add_zero] using this

/-- Ramsey implies `α₂` in `C_p(X)`. -/
theorem ramsey_imp_alpha2 [TopologicalSpace X] (hR : HasRamseyProperty (CpSpace X)) :
    IsAlpha2Space (CpSpace X) := by
  intro x s hs
  let f : ℕ → ℕ → CpSpace X := fun n j => ((hs n).2.natEmbedding _ j : CpSpace X)
  have hf_inj : ∀ n, Injective (f n) := fun n =>
    Subtype.val_injective.comp ((hs n).2.natEmbedding _).injective
  have hf_mem : ∀ n j, f n j ∈ range (s n) := fun n j => ((hs n).2.natEmbedding _ j).property
  have hf_tend : ∀ n, Tendsto (f n) atTop (𝓝 x) := fun n =>
    tendsto_of_injective_mem_range (hs n).1 (hf_inj n) (hf_mem n)
  obtain ⟨I, hI, hconv⟩ := hR x (H x f (fun _ => x) 0) (fun _ => x)
    (H_tendsto x f (fun _ => x) 0 hf_tend tendsto_const_nhds) tendsto_const_nhds
  rw [pair_iff] at hconv
  let e : ℕ → ℕ := Nat.nth (· ∈ I)
  have he_mono : StrictMono e := Nat.nth_strictMono hI
  have he_mem : ∀ b, e b ∈ I := fun b => Nat.nth_mem_of_infinite hI b
  have he_ge : ∀ b, b ≤ e b := fun b => he_mono.id_le b
  let t : ℕ → CpSpace X := fun q =>
    if (Nat.unpair q).1 ≤ (Nat.unpair q).2 then f (Nat.unpair q).1 (e ((Nat.unpair q).2 + 1))
    else x
  refine ⟨t, ?_, ?_⟩
  · rw [cp_tendsto_iff]
    intro p
    rw [Metric.tendsto_nhds, ← Nat.cofinite_eq_atTop]
    intro ε hε
    obtain ⟨k, hk⟩ := hconv p ε hε
    rw [eventually_cofinite]
    refine (((finite_Iic k).prod (finite_Iic k)).preimage
      Nat.pairEquiv.symm.injective.injOn).subset ?_
    intro q hq
    simp only [mem_ofPred_eq] at hq
    simp only [mem_preimage, Nat.pairEquiv_symm_apply, mem_prod, mem_Iic]
    by_cases hab : (Nat.unpair q).1 ≤ (Nat.unpair q).2
    · by_contra hbad
      apply hq
      have hbk : k < (Nat.unpair q).2 := by
        by_contra h'
        exact hbad ⟨hab.trans (not_lt.1 h'), not_lt.1 h'⟩
      simp only [t, hab, ↓reduceIte, Real.dist_eq]
      set a := (Nat.unpair q).1
      set b := (Nat.unpair q).2
      have h1 := H_bound x f (fun _ => x) 0 (hab.trans (he_ge b)) (e (b + 1)) p
      have h2 := hk (e b) (he_mem b) (e (b + 1)) (he_mem (b + 1))
        (lt_of_lt_of_le hbk (he_ge b)) (he_mono (Nat.lt_succ_self b))
      simp only [Pi.zero_apply, sub_zero] at h1
      exact lt_of_le_of_lt h1 (lt_of_le_of_lt (le_abs_self _) h2)
    · exfalso
      apply hq
      simp only [t, hab, ↓reduceIte, dist_self]
      exact hε
  · intro n
    let φ : ℕ → CpSpace X := fun b => f n (e (b + n + 1))
    have hφ : Injective φ := fun b1 b2 h => by
      have := he_mono.injective (hf_inj n h)
      omega
    refine (infinite_range_of_injective hφ).mono ?_
    rintro _ ⟨b, rfl⟩
    refine ⟨hf_mem n _, Nat.pair n (b + n), ?_⟩
    simp only [t, Nat.unpair_pair, φ]
    simp only [show n ≤ b + n by omega, ↓reduceIte]

/-- `α₂` implies Ramsey in `C_p(X)`. -/
theorem alpha2_imp_ramsey [TopologicalSpace X] (hA : IsAlpha2Space (CpSpace X)) :
    HasRamseyProperty (CpSpace X) := by
  intro x s y hs hy
  by_cases hX : Nonempty X
  swap
  · refine ⟨univ, infinite_univ, fun U hU => ⟨0, fun n _ m _ _ _ => ?_⟩⟩
    have : s n m = x := Subtype.ext (funext fun p => (hX ⟨p⟩).elim)
    rw [this]
    exact mem_of_mem_nhds hU
  obtain ⟨p0⟩ := hX
  let δ : ℕ → ℝ := fun m => 1 / ((m : ℝ) + 1)
  have hδpos : ∀ m, 0 < δ m := fun m => by positivity
  have hδ : Tendsto δ atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  let h : ℕ → ℕ → CpSpace X := H x s y δ
  have hrow : ∀ k, Tendsto (h k) atTop (𝓝 x) := H_tendsto x s y δ hs hδ
  have hinf : ∀ k, (range (h k)).Infinite := by
    intro k hfin
    let v : ℕ → ℝ := fun m => (h k m).val p0 - x.val p0
    have hvpos : ∀ m, 0 < v m := by
      intro m
      have h1 := H_bound x s y δ (le_refl k) m p0
      have h2 := abs_nonneg ((s k m).val p0 - (y k).val p0)
      have h3 := hδpos m
      simp only [v, h]
      linarith
    have hvfin : (range v).Finite := by
      have : range v = (fun g : CpSpace X => g.val p0 - x.val p0) '' range (h k) := by
        rw [← range_comp]; rfl
      rw [this]; exact hfin.image _
    obtain ⟨μ, ⟨m0, rfl⟩, hμ⟩ := exists_min_image (range v) id hvfin ⟨_, mem_range_self 0⟩
    have hvt : Tendsto v atTop (𝓝 0) := by
      have := ((cp_tendsto_iff _ _).1 (hrow k) p0).sub_const (x.val p0)
      simpa only [sub_self] using this
    obtain ⟨N, hN⟩ := (Metric.tendsto_atTop.1 hvt) (v m0) (hvpos m0)
    have := hN N le_rfl
    rw [Real.dist_eq, sub_zero, abs_of_pos (hvpos N)] at this
    exact absurd (hμ _ (mem_range_self N)) (not_le.2 this)
  obtain ⟨t, ht, hint⟩ := hA x h fun k => ⟨hrow k, hinf k⟩
  have step : ∀ k M J : ℕ, ∃ m' : ℕ, M < m' ∧ ∃ j' : ℕ, J < j' ∧ h k m' = t j' := by
    intro k M J
    have hA' : ((h k '' Iic M) ∪ (t '' Iic J)).Finite :=
      ((finite_Iic M).image _).union ((finite_Iic J).image _)
    obtain ⟨v, ⟨⟨m', rfl⟩, ⟨j', hj'⟩⟩, hvA⟩ := ((hint k).sdiff hA').nonempty
    refine ⟨m', ?_, j', ?_, hj'.symm⟩
    · by_contra hc
      exact hvA (Or.inl ⟨m', not_lt.1 hc, rfl⟩)
    · by_contra hc
      exact hvA (Or.inr ⟨j', not_lt.1 hc, hj'⟩)
  choose mF hmF jF hjF hEq using step
  let P : ℕ → ℕ × ℕ := fun n =>
    Nat.rec (0, 0) (fun _ q => (mF q.1 q.1 q.2, jF q.1 q.1 q.2)) n
  let m : ℕ → ℕ := fun n => (P n).1
  let j : ℕ → ℕ := fun n => (P n).2
  have hm_succ : ∀ n, m (n + 1) = mF (m n) (m n) (j n) := fun n => rfl
  have hj_succ : ∀ n, j (n + 1) = jF (m n) (m n) (j n) := fun n => rfl
  have hm : StrictMono m := strictMono_nat_of_lt_succ fun n => by
    rw [hm_succ]; exact hmF _ _ _
  have hj : StrictMono j := strictMono_nat_of_lt_succ fun n => by
    rw [hj_succ]; exact hjF _ _ _
  have hkey : ∀ n, h (m n) (m (n + 1)) = t (j (n + 1)) := fun n => by
    rw [hm_succ, hj_succ]; exact hEq _ _ _
  refine ⟨range m, infinite_range_of_injective hm.injective, ?_⟩
  rw [pair_iff]
  intro p ε hε
  have htj : Tendsto (fun n => (t (j n)).val p) atTop (𝓝 (x.val p)) :=
    (cp_tendsto_iff _ _).1 (ht.comp hj.tendsto_atTop) p
  have hyp : Tendsto (fun n => (y n).val p) atTop (𝓝 (x.val p)) := (cp_tendsto_iff _ _).1 hy p
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 htj (ε / 2) (by positivity)
  obtain ⟨K, hK⟩ := Metric.tendsto_atTop.1 hyp (ε / 2) (by positivity)
  refine ⟨max K (m N), ?_⟩
  rintro a ⟨i, rfl⟩ b ⟨i', rfl⟩ hka hab
  have hii' : i < i' := hm.lt_iff_lt.1 hab
  obtain ⟨n, rfl⟩ : ∃ n, i' = n + 1 := ⟨i' - 1, by omega⟩
  have hin : i ≤ n := by omega
  have hNi : N < i := hm.lt_iff_lt.1 (lt_of_le_of_lt (le_max_right _ _) hka)
  have h1 := H_bound x s y δ (hm.monotone hin) (m (n + 1)) p
  have h2 := hN (n + 1) (by omega)
  have h3 := hK (m i) (le_trans (le_max_left _ _) hka.le)
  rw [Real.dist_eq] at h2 h3
  have hkey' : (h (m n) (m (n + 1))).val p = (t (j (n + 1))).val p := by rw [hkey n]
  have h4 := hδpos (m (n + 1))
  have h5 : (h (m n) (m (n + 1))).val p - x.val p < ε / 2 := by
    rw [hkey']; exact lt_of_le_of_lt (le_abs_self _) h2
  calc |(s (m i) (m (n + 1))).val p - x.val p|
      = |((s (m i) (m (n + 1))).val p - (y (m i)).val p) +
          ((y (m i)).val p - x.val p)| := by ring_nf
    _ ≤ |(s (m i) (m (n + 1))).val p - (y (m i)).val p| +
          |(y (m i)).val p - x.val p| := abs_add_le _ _
    _ < ε / 2 + ε / 2 := by
        apply add_lt_add_of_le_of_lt _ h3
        simp only [h] at h5
        linarith
    _ = ε := by ring

/-- Verified resolution of TBE-OP-3191. -/
public theorem proved : ShakhmatovCpRamseyEquivAlpha2 :=
  fun _ _ _ => ⟨ramsey_imp_alpha2, alpha2_imp_ramsey⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3191

end _Consolidated_006

-- Source: TbeOp3286/Pspace.lean
section _Consolidated_007

/-!
# The order topology of the hyperreal field is a P-space

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3286

/-- The hyperreal field carries its order topology. -/
instance instTopologicalSpaceHyperreal : TopologicalSpace Hyperreal := Preorder.topology _
/-- Intervals generate the chosen topology. -/
instance instOrderTopologyHyperreal : OrderTopology Hyperreal := ⟨rfl⟩

private theorem upper (x : ℕ → Hyperreal) : ∃ b : Hyperreal, ∀ n, x n < b := by
  choose f hf using fun n ↦ Hyperreal.ofSeq_surjective (x n)
  let b (j : ℕ) := (∑ k ∈ Finset.range (j + 1), |f k j|) + 1
  refine ⟨Hyperreal.ofSeq b, fun n ↦ ?_⟩
  rw [← hf n]
  apply Hyperreal.ofSeq_lt_ofSeq.mpr
  apply Filter.Eventually.filter_mono Nat.hyperfilter_le_atTop
  filter_upwards [eventually_ge_atTop n] with j hj
  have h := Finset.single_le_sum (f := fun k ↦ |f k j|)
    (fun k _ ↦ abs_nonneg (f k j)) (Finset.mem_range.mpr (by omega : n < j + 1))
  exact (le_abs_self (f n j)).trans h |>.trans_lt (lt_add_one _)

/-- A countable family of positive hyperreals has a strictly positive common lower bound. -/
theorem common_radius (r : ℕ → Hyperreal) (hr : ∀ n, 0 < r n) :
    ∃ δ : Hyperreal, 0 < δ ∧ ∀ n, δ < r n := by
  obtain ⟨b, hb⟩ := upper (fun n ↦ (r n)⁻¹)
  have bp := (inv_pos.mpr (hr 0)).trans (hb 0)
  exact ⟨b⁻¹, inv_pos.mpr bp, fun n ↦ (inv_lt_comm₀ bp (hr n)).mpr (hb n)⟩

/-- The hyperreal field with its order topology is a P-space. -/
theorem hyperreal_p : IsPSpace Hyperreal := by
  intro U hU
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  choose r hr hsub using fun n ↦ (nhds_basis_abs_sub_lt x).mem_iff.mp
    ((hU n).mem_nhds (mem_iInter.mp hx n))
  obtain ⟨δ, hδ, small⟩ := common_radius r hr
  apply (nhds_basis_abs_sub_lt x).mem_iff.mpr
  exact ⟨δ, hδ, fun y hy ↦ mem_iInter.mpr fun n ↦ hsub n (lt_trans hy (small n))⟩

/-- The P-space property passes to subspaces. -/
theorem induced_p {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsInducing f) (hp : IsPSpace Y) : IsPSpace X := by
  intro U hU
  choose V ho he using fun n ↦ hf.isOpen_iff.mp (hU n)
  rw [show (⋂ n, U n) = f ⁻¹' (⋂ n, V n) by simp only [preimage_iInter, he]]
  exact (hp V ho).preimage hf.continuous

/-- A product of two P-spaces is a P-space. -/
theorem prod_p {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsPSpace X) (hY : IsPSpace Y) : IsPSpace (X × Y) := by
  intro U hU
  apply isOpen_prod_iff.mpr
  intro x y h
  choose A B ha hb hx hy hs using fun n ↦
    isOpen_prod_iff.mp (hU n) x y (mem_iInter.mp h n)
  refine ⟨⋂ n, A n, ⋂ n, B n, hX A ha, hY B hb, mem_iInter.mpr hx, mem_iInter.mpr hy, ?_⟩
  exact fun z hz ↦ mem_iInter.mpr fun n ↦ hs n ⟨mem_iInter.mp hz.1 n, mem_iInter.mp hz.2 n⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3286

end
end _Consolidated_007

-- Source: TbeOp3290.lean
section _Consolidated_008

/-!
# TBE-OP-3290: equivalence of `α_{1.5}` and `α₁` in all Hausdorff topological groups

Formalizes the theorem of B. Tsaban and L. Zdomskyy (*Arhangel'skii sheaf amalgamations in
topological groups*, Fundamenta Mathematicae 232 (2016), no. 3, 281–293, Theorem 1.2) that every
`α_{1.5}` topological group is an `α₁`-space, resolving Shakhmatov's question (in Hušek and
van Mill, *Recent Progress in General Topology II*, Ch. 17, after Theorem 3.7, p. 468).

The implication `α₁ → α_{1.5}` is immediate. For `α_{1.5} → α₁`, translate a countable sheaf of
convergent sequences to the identity `1`. If no sequence with infinite range converges to `1`, then
in a Hausdorff group every sequence converging to `1` is eventually constant, so the constant
sequence witnesses `α₁`. Otherwise, pick an injective sequence `r → 1`, perturb an enumeration of
all terms of all given sequences by a strictly increasing subsequence of `r` so that the products
`u_k = r_{p_k} · a_{n_k, m_k}` are pairwise distinct, group them into pairwise disjoint convergent
sequences `S'_j → 1` whose `j`-th row covers all `a_{i, m}` for `i ≤ j`, apply `α_{1.5}` to obtain
`t' → 1`, and multiply back by `r_{p_k}⁻¹` on the infinite index set pulled back from `range t'`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3290

open Set Filter Function Topology
open TopologyByExample.OpenProblems.RecentProgress2

/-- Explicit bijection `(ℕ × ℕ × ℕ) → ℕ` via `Nat.pair`. -/
private def code (n m j : ℕ) : ℕ := Nat.pair (Nat.pair n m) j

private def decodeN (k : ℕ) : ℕ := (Nat.unpair (Nat.unpair k).1).1
private def decodeM (k : ℕ) : ℕ := (Nat.unpair (Nat.unpair k).1).2
private def decodeJ (k : ℕ) : ℕ := (Nat.unpair k).2

@[simp] private lemma decodeN_code (n m j : ℕ) : decodeN (code n m j) = n := by
  simp only [decodeN, code, Nat.unpair_pair]

@[simp] private lemma decodeM_code (n m j : ℕ) : decodeM (code n m j) = m := by
  simp only [decodeM, code, Nat.unpair_pair]

@[simp] private lemma decodeJ_code (n m j : ℕ) : decodeJ (code n m j) = j := by
  simp only [decodeJ, code, Nat.unpair_pair]

/-- Any injective sequence whose terms all lie in the range of a convergent sequence `t' → x`
also converges to `x`. -/
private lemma tendsto_of_injective_mem_range {X : Type*} [TopologicalSpace X] {x : X}
    {t' v : ℕ → X} (ht' : Tendsto t' atTop (𝓝 x)) (hv : Injective v)
    (hmem : ∀ l, v l ∈ range t') : Tendsto v atTop (𝓝 x) := by
  rw [tendsto_atTop']
  intro U hU
  obtain ⟨N, hN⟩ := (tendsto_atTop'.mp ht') U hU
  have hfin : {l : ℕ | v l ∉ U}.Finite := by
    refine (((Set.finite_Iio N).image t').preimage hv.injOn).subset ?_
    intro l hl
    obtain ⟨d, hd⟩ := hmem l
    refine ⟨d, ?_, hd⟩
    by_contra hlt
    exact hl (hd ▸ hN d (le_of_not_gt hlt))
  obtain ⟨L, hL⟩ := hfin.bddAbove
  refine ⟨L + 1, fun l hl => ?_⟩
  by_contra hnot
  exact absurd (hL hnot) (by omega)

/-- Any convergent sequence with infinite range admits an injective subsequence converging to the
same limit. -/
private lemma exists_injective_tendsto_of_infinite_range {X : Type*} [TopologicalSpace X] {x : X}
    {r₀ : ℕ → X} (hr₀ : Tendsto r₀ atTop (𝓝 x)) (hinf : (range r₀).Infinite) :
    ∃ r : ℕ → X, Injective r ∧ Tendsto r atTop (𝓝 x) := by
  classical
  have hstep : ∀ (bound : ℕ) (S : Finset X), ∃ i, bound < i ∧ r₀ i ∉ S := by
    intro bound S
    have hinf_tail : (r₀ '' Set.Ioi bound).Infinite := by
      by_contra hfin
      rw [Set.not_infinite] at hfin
      have hsub : range r₀ ⊆ r₀ '' Set.Iic bound ∪ r₀ '' Set.Ioi bound := by
        rintro _ ⟨i, rfl⟩
        rcases le_or_gt i bound with h | h
        · exact Or.inl ⟨i, h, rfl⟩
        · exact Or.inr ⟨i, h, rfl⟩
      exact hinf ((((Set.finite_Iic bound).image r₀).union hfin).subset hsub)
    obtain ⟨_, ⟨i, hi, rfl⟩, hyS⟩ := (hinf_tail.sdiff S.finite_toSet).nonempty
    exact ⟨i, hi, hyS⟩
  let state : ℕ → ℕ × Finset X := Nat.rec (0, {r₀ 0}) fun _ p =>
    let i := (hstep p.1 p.2).choose
    (i, insert (r₀ i) p.2)
  let f : ℕ → ℕ := fun k => (state k).1
  have hf_lt : ∀ k, f k < f (k + 1) := fun k => (hstep (state k).1 (state k).2).choose_spec.1
  have hf_mono : StrictMono f := strictMono_nat_of_lt_succ hf_lt
  have hmem : ∀ k j, j ≤ k → r₀ (f j) ∈ (state k).2 := by
    intro k
    induction k with
    | zero =>
      intro j hj
      obtain rfl : j = 0 := Nat.eq_zero_of_le_zero hj
      simp only [Nat.rec_zero, Finset.mem_singleton, state, f]
    | succ k ih =>
      intro j hj
      rcases eq_or_lt_of_le hj with rfl | hlt
      · exact Finset.mem_insert_self _ _
      · exact Finset.mem_insert_of_mem (ih j (Nat.lt_succ_iff.mp hlt))
  have hnotmem : ∀ k, r₀ (f (k + 1)) ∉ (state k).2 :=
    fun k => (hstep (state k).1 (state k).2).choose_spec.2
  refine ⟨r₀ ∘ f, ?_, hr₀.comp hf_mono.tendsto_atTop⟩
  intro j k hjk
  dsimp only [comp_apply] at hjk
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have h1 : r₀ (f j) ∈ (state (k - 1)).2 := hmem (k - 1) j (by omega)
    have h2 : r₀ (f k) ∉ (state (k - 1)).2 := by
      have hk : k - 1 + 1 = k := by omega
      simpa only [hk] using hnotmem (k - 1)
    rw [hjk] at h1
    exact h2 h1
  · have h1 : r₀ (f k) ∈ (state (j - 1)).2 := hmem (j - 1) k (by omega)
    have h2 : r₀ (f j) ∉ (state (j - 1)).2 := by
      have hj : j - 1 + 1 = j := by omega
      simpa only [hj] using hnotmem (j - 1)
    rw [← hjk] at h1
    exact h2 h1

/-- Given an injective sequence `r` in a group `G` and any sequence `b : ℕ → G`, there is a
strictly increasing `p : ℕ → ℕ` making `k ↦ r (p k) * b k` injective. -/
private lemma exists_strictMono_mul_injective {G : Type*} [Group G]
    {r : ℕ → G} (hr : Injective r) (b : ℕ → G) :
    ∃ p : ℕ → ℕ, StrictMono p ∧ Injective (fun k => r (p k) * b k) := by
  classical
  have hstep : ∀ (bound : ℕ) (S : Finset G) (g : G), ∃ i, bound < i ∧ r i * g ∉ S := by
    intro bound S g
    have hinj : Injective (fun i => r i * g) := fun _ _ h => hr (mul_right_cancel h)
    have hinf : ((fun i => r i * g) '' Set.Ioi bound).Infinite :=
      (Set.Ioi_infinite bound).image hinj.injOn
    obtain ⟨_, ⟨i, hi, rfl⟩, hyS⟩ := (hinf.sdiff S.finite_toSet).nonempty
    exact ⟨i, hi, hyS⟩
  let state : ℕ → ℕ × Finset G := Nat.rec (0, {r 0 * b 0}) fun k p =>
    let i := (hstep p.1 p.2 (b (k + 1))).choose
    (i, insert (r i * b (k + 1)) p.2)
  let p : ℕ → ℕ := fun k => (state k).1
  have hp_lt : ∀ k, p k < p (k + 1) :=
    fun k => (hstep (state k).1 (state k).2 (b (k + 1))).choose_spec.1
  have hp_mono : StrictMono p := strictMono_nat_of_lt_succ hp_lt
  have hmem : ∀ k j, j ≤ k → r (p j) * b j ∈ (state k).2 := by
    intro k
    induction k with
    | zero =>
      intro j hj
      obtain rfl : j = 0 := Nat.eq_zero_of_le_zero hj
      simp only [Nat.rec_zero, Finset.mem_singleton, state, p]
    | succ k ih =>
      intro j hj
      rcases eq_or_lt_of_le hj with rfl | hlt
      · exact Finset.mem_insert_self _ _
      · exact Finset.mem_insert_of_mem (ih j (Nat.lt_succ_iff.mp hlt))
  have hnotmem : ∀ k, r (p (k + 1)) * b (k + 1) ∉ (state k).2 :=
    fun k => (hstep (state k).1 (state k).2 (b (k + 1))).choose_spec.2
  refine ⟨p, hp_mono, fun j k hjk => ?_⟩
  dsimp only at hjk
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have h1 := hmem (k - 1) j (by omega)
    have h2 : r (p k) * b k ∉ (state (k - 1)).2 := by
      have hk : k - 1 + 1 = k := by omega
      simpa only [hk] using hnotmem (k - 1)
    rw [hjk] at h1
    exact h2 h1
  · have h1 := hmem (j - 1) k (by omega)
    have h2 : r (p j) * b j ∉ (state (j - 1)).2 := by
      have hj : j - 1 + 1 = j := by omega
      simpa only [hj] using hnotmem (j - 1)
    rw [← hjk] at h1
    exact h2 h1

/-- Any injective function `ℕ → ℕ` tends to `atTop`. -/
private lemma tendsto_atTop_of_injective {f : ℕ → ℕ} (hf : Injective f) :
    Tendsto f atTop atTop := by
  rw [tendsto_atTop_atTop]
  intro B
  have hfin : (f ⁻¹' Set.Iio B).Finite := (Set.finite_Iio B).preimage hf.injOn
  obtain ⟨N, hN⟩ := hfin.bddAbove
  refine ⟨N + 1, fun q hq => ?_⟩
  by_contra hlt
  exact absurd (hN (show q ∈ f ⁻¹' Set.Iio B from not_le.mp hlt)) (by omega)

/-- Every `α₁`-space is an `α_{1.5}`-space. -/
private lemma isAlphaThreeHalvesSpace_of_isAlpha1Space {X : Type*} [TopologicalSpace X]
    (h1 : IsAlpha1Space X) : IsAlphaThreeHalvesSpace X := by
  intro x s hs _
  obtain ⟨t, ht_lim, ht_cov⟩ := h1 x s (fun n => (hs n).1)
  refine ⟨t, ht_lim, ?_⟩
  have huniv : {n : ℕ | ∃ N : ℕ, ∀ k ≥ N, s n k ∈ range t} = univ :=
    eq_univ_of_forall ht_cov
  rw [huniv]
  exact Set.infinite_univ

/-- Every Hausdorff `α_{1.5}` topological group is an `α₁`-space
(Tsaban--Zdomskyy 2016, Theorem 1.2). -/
private lemma isAlpha1Space_of_isAlphaThreeHalvesSpace {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] (h32 : IsAlphaThreeHalvesSpace G) :
    IsAlpha1Space G := by
  classical
  intro x s hs
  let a : ℕ → ℕ → G := fun n k => x⁻¹ * s n k
  have ha : ∀ n, Tendsto (a n) atTop (𝓝 (1 : G)) := fun n => by
    simpa only [inv_mul_cancel, a] using (tendsto_const_nhds (x := x⁻¹)).mul (hs n)
  by_cases h_ex : ∃ r₀ : ℕ → G, Tendsto r₀ atTop (𝓝 (1 : G)) ∧ (range r₀).Infinite
  · obtain ⟨r₀, hr₀_lim, hr₀_inf⟩ := h_ex
    obtain ⟨r, hr_inj, hr_lim⟩ := exists_injective_tendsto_of_infinite_range hr₀_lim hr₀_inf
    let b : ℕ → G := fun k => a (decodeN k) (decodeM k)
    obtain ⟨p, hp_mono, hu_inj⟩ := exists_strictMono_mul_injective hr_inj b
    let t : ℕ → G := fun k => r (p k)
    have ht_lim : Tendsto t atTop (𝓝 (1 : G)) := hr_lim.comp hp_mono.tendsto_atTop
    let u : ℕ → G := fun k => t k * b k
    let idx : ℕ → ℕ → ℕ := fun j q => code (q % (j + 1)) (q / (j + 1)) j
    have hidx_inj : ∀ j, Injective (idx j) := by
      intro j q₁ q₂ hEq
      have hmod : q₁ % (j + 1) = q₂ % (j + 1) := by
        simpa [idx] using congrArg decodeN hEq
      have hdiv : q₁ / (j + 1) = q₂ / (j + 1) := by
        simpa [idx] using congrArg decodeM hEq
      rw [← Nat.div_add_mod q₁ (j + 1), ← Nat.div_add_mod q₂ (j + 1), hmod, hdiv]
    let S' : ℕ → ℕ → G := fun j q => u (idx j q)
    have hS'_lim : ∀ j, Tendsto (S' j) atTop (𝓝 (1 : G)) := by
      intro j
      have ht_idx : Tendsto (fun q => t (idx j q)) atTop (𝓝 (1 : G)) :=
        ht_lim.comp (tendsto_atTop_of_injective (hidx_inj j))
      have ha_idx : Tendsto (fun q => a (q % (j + 1)) (q / (j + 1))) atTop (𝓝 (1 : G)) := by
        rw [tendsto_atTop']
        intro U hU
        have hM : ∀ i : Fin (j + 1), ∃ M : ℕ, ∀ m ≥ M, a i.val m ∈ U :=
          fun i => (tendsto_atTop'.mp (ha i.val)) U hU
        choose M hM using hM
        let M₀ : ℕ := Finset.univ.sup M
        refine ⟨M₀ * (j + 1), fun q hq => ?_⟩
        have hlt : q % (j + 1) < j + 1 := Nat.mod_lt q (Nat.succ_pos j)
        have hle : M ⟨q % (j + 1), hlt⟩ ≤ M₀ := Finset.le_sup (f := M) (Finset.mem_univ _)
        have hdiv : M₀ ≤ q / (j + 1) := (Nat.le_div_iff_mul_le (Nat.succ_pos j)).mpr hq
        exact hM ⟨q % (j + 1), hlt⟩ (q / (j + 1)) (le_trans hle hdiv)
      have hmul := ht_idx.mul ha_idx
      rw [one_mul] at hmul
      refine hmul.congr fun q => ?_
      simp only [decodeN_code, decodeM_code, idx, S', u, b]
    have hS'_inf : ∀ j, (range (S' j)).Infinite := fun j =>
      Set.infinite_range_of_injective (hu_inj.comp (hidx_inj j))
    have hS'_disj : Pairwise (fun j₁ j₂ => Disjoint (range (S' j₁)) (range (S' j₂))) := by
      intro j₁ j₂ hne
      rw [Set.disjoint_left]
      rintro _ ⟨q₁, rfl⟩ ⟨q₂, hEq⟩
      have hidx_eq : idx j₁ q₁ = idx j₂ q₂ := hu_inj hEq.symm
      have hj : j₁ = j₂ := by simpa [idx] using congrArg decodeJ hidx_eq
      exact hne hj
    obtain ⟨t', ht'_lim, hI_inf⟩ := h32 1 S' (fun j => ⟨hS'_lim j, hS'_inf j⟩) hS'_disj
    let I : Set ℕ := {j : ℕ | ∃ N : ℕ, ∀ q ≥ N, S' j q ∈ range t'}
    let K : Set ℕ := {k : ℕ | u k ∈ range t'}
    have hK_inf : K.Infinite := by
      obtain ⟨j₀, N₀, hN₀⟩ := hI_inf.nonempty
      refine ((Set.Ici_infinite N₀).image (hidx_inj j₀).injOn).mono ?_
      rintro _ ⟨q, hq, rfl⟩
      exact hN₀ q hq
    let e : ℕ → ℕ := Nat.nth (· ∈ K)
    have he_mem : ∀ l, e l ∈ K := fun l => Nat.nth_mem_of_infinite hK_inf l
    have he_mono : StrictMono e := Nat.nth_strictMono hK_inf
    let w : ℕ → G := fun l => b (e l)
    have hw_lim : Tendsto w atTop (𝓝 (1 : G)) := by
      have hinv : Tendsto (fun l => (t (e l))⁻¹) atTop (𝓝 (1 : G)) := by
        simpa only [comp_apply, inv_one] using (ht_lim.comp he_mono.tendsto_atTop).inv
      have hu_lim : Tendsto (fun l => u (e l)) atTop (𝓝 (1 : G)) :=
        tendsto_of_injective_mem_range ht'_lim (hu_inj.comp he_mono.injective) he_mem
      have hmul := hinv.mul hu_lim
      rw [one_mul] at hmul
      refine hmul.congr fun l => ?_
      simp only [inv_mul_cancel_left, u, w]
    refine ⟨fun l => x * w l, ?_, ?_⟩
    · simpa only [mul_one] using (tendsto_const_nhds (x := x)).mul hw_lim
    · intro i
      obtain ⟨j, hjI, hij⟩ := hI_inf.exists_gt i
      obtain ⟨N, hN⟩ := hjI
      refine ⟨N, fun m hm => ?_⟩
      let q : ℕ := (j + 1) * m + i
      have hqN : N ≤ q := le_trans hm (le_trans (Nat.le_mul_of_pos_left m (Nat.succ_pos j))
        (Nat.le_add_right _ _))
      have hq_mod : q % (j + 1) = i := by
        rw [Nat.mul_add_mod, Nat.mod_eq_of_lt (by omega)]
      have hq_div : q / (j + 1) = m := by
        rw [Nat.mul_add_div (Nat.succ_pos j), Nat.div_eq_of_lt (by omega), add_zero]
      have hidx_eq : idx j q = code i m j := by
        simp [idx, hq_mod, hq_div]
      have hmemK : code i m j ∈ K := by
        have hSq := hN q hqN
        simpa [K, S', hidx_eq] using hSq
      let l : ℕ := Nat.count (· ∈ K) (code i m j)
      have hel : e l = code i m j := Nat.nth_count hmemK
      refine ⟨l, ?_⟩
      have hwl : w l = a i m := by
        simp only [hel, decodeN_code, decodeM_code, w, b]
      simp only [hwl, mul_inv_cancel_left, a]
  · refine ⟨fun _ => x, tendsto_const_nhds, fun n => ?_⟩
    have hfin : (range (a n)).Finite := by
      by_contra hinf
      exact h_ex ⟨a n, ha n, hinf⟩
    have hopen : IsOpen ((range (a n) \ {1})ᶜ) :=
      (hfin.sdiff (t := {1})).isClosed.isOpen_compl
    have h1mem : (1 : G) ∈ (range (a n) \ {1})ᶜ := fun h => h.2 rfl
    obtain ⟨N, hN⟩ := (tendsto_atTop'.mp (ha n)) _ (hopen.mem_nhds h1mem)
    refine ⟨N, fun k hk => ?_⟩
    have hak : a n k = 1 := by
      by_contra hne
      exact hN k hk ⟨⟨k, rfl⟩, hne⟩
    refine ⟨0, ?_⟩
    have hs_eq : s n k = x := by
      have := congrArg (x * ·) hak
      simpa [a] using this
    exact hs_eq.symm

/-- Verified resolution of TBE-OP-3290: in every Hausdorff topological group, `α_{1.5}` and `α₁`
are equivalent (Tsaban--Zdomskyy 2016, Theorem 1.2). -/
public theorem proved : ShakhmatovAlphaThreeHalvesEquivAlphaOneForAllGroups := by
  intro G _ _ hG hT2
  have := hG
  have := hT2
  exact ⟨isAlpha1Space_of_isAlphaThreeHalvesSpace, isAlphaThreeHalvesSpace_of_isAlpha1Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3290

end _Consolidated_008

-- Source: TbeOp3295.lean
section _Consolidated_009

/-!
# Products of two strictly `o`-bounded groups

We prove that the product of two strictly `o`-bounded Hausdorff topological groups is strictly
`o`-bounded, answering Tkachenko's question in the affirmative.

The argument follows L. Zdomskyy, "o-Boundedness of free objects over a Tychonoff space",
Matematychni Studii 25 (2006), 10–28, Lemma 22 and Corollaries 23–24 (Corollary 24: the product
of finitely many strictly `o`-bounded topological groups is strictly `o`-bounded). First a winning
strategy `σ` is strengthened to a strategy `τ` which, against any legal play, wins at all but
finitely many moves: `τ` answers a history of length `n + 1` with the union of the answers of `σ`
to all histories formed from at most `n + 1` of the sets played so far (with repetitions and any
order allowed, which only enlarges a finite union). If `τ` missed a point at infinitely many
moves, the play restricted to those moves would be a legal play defeating `σ`. Second, every open
neighbourhood `W` of the identity of the product contains a box `U(W) ×ˢ V(W)`, and the product
strategy plays the products of the strengthened strategies on the two coordinate plays. The
reference and the adaptation of these steps to the game as formalized here were proposed by an
AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the
agents and by Lean; the coarser choice of index lists in `τ` is the agents' own. Not claimed as
new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3295

variable {G : Type} [Group G] [TopologicalSpace G]

/-- The strategy `σ` wins the strict `o`-boundedness game on `G`. -/
def Wins (σ : List (Set G) → Finset G) : Prop :=
  ∀ U : ℕ → Set G, (∀ n, IsOpen (U n) ∧ (1 : G) ∈ U n) →
    ∀ g : G, ∃ n : ℕ, ∃ f ∈ σ (List.ofFn (fun i : Fin (n + 1) => U i.val)),
      ∃ u ∈ U n, g = f * u

open scoped Classical in
/-- The union of the answers of `σ` to every history built from at most `n + 1` entries of `L`
with indices at most `n`. -/
noncomputable def strengthenAt (σ : List (Set G) → Finset G) (L : List (Set G)) (n : ℕ) :
    Finset G :=
  Finset.univ.biUnion fun p : Σ j : Fin (n + 1), (Fin (j.val + 1) → Fin (n + 1)) =>
    σ (List.ofFn fun i => L.getD (p.2 i).val ∅)

/-- The strengthened strategy: `strengthenAt` at the last index of the history. -/
noncomputable def strengthen (σ : List (Set G) → Finset G) (L : List (Set G)) : Finset G :=
  strengthenAt σ L (L.length - 1)

omit [Group G] [TopologicalSpace G] in
/-- Reading an entry of a history of a play back from the list. -/
lemma getD_ofFn (U : ℕ → Set G) {n m : ℕ} (hm : m < n) :
    (List.ofFn fun i : Fin n => U i.val).getD m ∅ = U m := by
  simp only [List.getD_eq_getElem?_getD, List.length_ofFn, hm, getElem?_pos, List.getElem_ofFn,
      Option.getD_some]

/-- Against a legal play, the strengthened strategy covers a given point at every sufficiently
late move. -/
theorem eventually_covers {σ : List (Set G) → Finset G} (hσ : Wins σ) (U : ℕ → Set G)
    (hU : ∀ n, IsOpen (U n) ∧ (1 : G) ∈ U n) (g : G) :
    ∃ N, ∀ n ≥ N, ∃ f ∈ strengthen σ (List.ofFn (fun i : Fin (n + 1) => U i.val)),
      ∃ u ∈ U n, g = f * u := by
  classical
  by_contra h
  push Not at h
  set S : Set ℕ := {n | ∀ f ∈ strengthen σ (List.ofFn (fun i : Fin (n + 1) => U i.val)),
    ∀ u ∈ U n, g ≠ f * u} with hS
  have hinf : S.Infinite := by
    refine Set.infinite_of_forall_exists_gt fun a => ?_
    obtain ⟨n, hn, hmiss⟩ := h (a + 1)
    exact ⟨n, hmiss, by omega⟩
  set e := Nat.nth (· ∈ S) with he
  have hmono : StrictMono e := Nat.nth_strictMono hinf
  have hmem : ∀ k, e k ∈ S := Nat.nth_mem_of_infinite hinf
  obtain ⟨k, f, hf, u, hu, hg⟩ := hσ (fun k => U (e k)) (fun k => hU (e k)) g
  have hmk : ∀ f ∈ strengthen σ (List.ofFn (fun i : Fin (e k + 1) => U i.val)),
      ∀ u ∈ U (e k), g ≠ f * u := hmem k
  refine hmk f ?_ u hu hg
  have hk : k < e k + 1 := Nat.lt_succ_of_le (hmono.id_le k)
  have hle : ∀ i : Fin (k + 1), e i.val < e k + 1 := fun i =>
    Nat.lt_succ_of_le (hmono.monotone (Nat.le_of_lt_succ i.isLt))
  unfold strengthen
  rw [List.length_ofFn, Nat.add_sub_cancel]
  unfold strengthenAt
  refine Finset.mem_biUnion.2 ⟨(⟨⟨k, hk⟩, fun i => ⟨e i.val, hle i⟩⟩ :
    Σ j : Fin (e k + 1), (Fin (j.val + 1) → Fin (e k + 1))), Finset.mem_univ _, ?_⟩
  convert hf using 3
  funext i
  exact getD_ofFn U (hle i)

end TopologyByExample.OpenProblems.Solutions.TbeOp3295

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3295

open TopologyByExample.OpenProblems.RecentProgress2

variable {G H : Type} [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H]

open scoped Classical in
/-- A box of open identity neighbourhoods inside `W`, when `W` contains one, and the whole
space otherwise. -/
noncomputable def box (W : Set (G × H)) : Set G × Set H :=
  if h : ∃ u : Set G, ∃ v : Set H, IsOpen u ∧ IsOpen v ∧ (1 : G) ∈ u ∧ (1 : H) ∈ v ∧ u ×ˢ v ⊆ W
  then (h.choose, h.choose_spec.choose) else (univ, univ)

/-- The first side of `box W` is an open neighbourhood of the identity. -/
lemma box_fst (W : Set (G × H)) : IsOpen (box W).1 ∧ (1 : G) ∈ (box W).1 := by
  unfold box
  split_ifs with h
  · exact ⟨h.choose_spec.choose_spec.1, h.choose_spec.choose_spec.2.2.1⟩
  · exact ⟨isOpen_univ, mem_univ _⟩

/-- The second side of `box W` is an open neighbourhood of the identity. -/
lemma box_snd (W : Set (G × H)) : IsOpen (box W).2 ∧ (1 : H) ∈ (box W).2 := by
  unfold box
  split_ifs with h
  · exact ⟨h.choose_spec.choose_spec.2.1, h.choose_spec.choose_spec.2.2.2.1⟩
  · exact ⟨isOpen_univ, mem_univ _⟩

/-- For an open neighbourhood `W` of the identity, `box W` spans a box inside `W`. -/
lemma box_subset {W : Set (G × H)} (hW : IsOpen W) (h1 : (1 : G × H) ∈ W) :
    (box W).1 ×ˢ (box W).2 ⊆ W := by
  have h : ∃ u : Set G, ∃ v : Set H,
      IsOpen u ∧ IsOpen v ∧ (1 : G) ∈ u ∧ (1 : H) ∈ v ∧ u ×ˢ v ⊆ W :=
    isOpen_prod_iff.1 hW 1 1 h1
  unfold box
  split_ifs
  exact h.choose_spec.choose_spec.2.2.2.2

/-- The product of two strictly `o`-bounded Hausdorff topological groups is strictly
`o`-bounded. -/
theorem proved : TkachenkoProductTwoStrictlyOBoundedGroupsStrictlyOBounded := by
  intro G H _ _ _ _ ⟨hGt, hG2, σ, hσ⟩ ⟨hHt, hH2, σ', hσ'⟩
  refine ⟨inferInstance, inferInstance, fun L =>
    strengthen σ (L.map fun W => (box W).1) ×ˢ strengthen σ' (L.map fun W => (box W).2), ?_⟩
  intro W hW x
  obtain ⟨N, hN⟩ := eventually_covers hσ (fun n => (box (W n)).1) (fun n => box_fst _) x.1
  obtain ⟨N', hN'⟩ := eventually_covers hσ' (fun n => (box (W n)).2) (fun n => box_snd _) x.2
  obtain ⟨f, hf, u, hu, hx⟩ := hN (max N N') (le_max_left _ _)
  obtain ⟨f', hf', v, hv, hx'⟩ := hN' (max N N') (le_max_right _ _)
  refine ⟨max N N', (f, f'), ?_, (u, v), box_subset (hW _).1 (hW _).2 ⟨hu, hv⟩, ?_⟩
  · simp only [List.map_ofFn]
    exact Finset.mk_mem_product hf hf'
  · exact Prod.ext hx hx'

end TopologyByExample.OpenProblems.Solutions.TbeOp3295

end
end _Consolidated_009

-- Source: TbeOp3854/Defs.lean
section _Consolidated_010

/-!
# Order-theoretic vocabulary for TBE-OP-3854

Named versions of the notions that the statement
`RecentProgress2.MartinReedScottDomainGDeltaMaximalNoMeasurement` introduces through local `let`
bindings: directed sets, suprema, compact elements, the Scott topology, maximal elements and
measurements (in Martin's sense: a Scott-continuous map to `[0, ∞)` with the reverse order which
vanishes exactly on the maximal elements and measures them). The lemma `of_structured` reduces the
statement to these named notions.

The directed sets, suprema and Scott topology agree with Mathlib's `DirectedOn`, `IsLUB` and
`Topology.scott D univ` (`isDir_iff`, `hasSup_iff_isLUB`, `scottTop_eq_scott`). Mathlib's
`CompleteLattice.IsCompactElement` is the same notion of compact element for complete lattices,
which the domain used here is not. The same `let`-bound notions occur in
`RecentProgress2.IsScottDomainRepresentable`; the library's topological treatment of dcpos
(through the specialization order) is in `TopologyByExample.Theorems.DomainTheoryLandmarks`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3854

variable {D : Type*} [PartialOrder D]

/-- A directed set: nonempty, and any two members have an upper bound in the set. -/
def IsDir (S : Set D) : Prop :=
  S.Nonempty ∧ ∀ a ∈ S, ∀ b ∈ S, ∃ c ∈ S, a ≤ c ∧ b ≤ c

/-- `s` is the least upper bound of `S`. -/
def HasSup (S : Set D) (s : D) : Prop :=
  (∀ a ∈ S, a ≤ s) ∧ ∀ u : D, (∀ a ∈ S, a ≤ u) → s ≤ u

/-- A compact (finite) element: whenever it lies below the supremum of a directed set, it lies
below a member of the set. -/
def IsCompactEl (k : D) : Prop :=
  ∀ S : Set D, ∀ s : D, IsDir S → HasSup S s → k ≤ s → ∃ a ∈ S, k ≤ a

/-- Scott-open sets: upper sets that are inaccessible by suprema of directed sets. -/
def IsScottOpen (U : Set D) : Prop :=
  (∀ a ∈ U, ∀ b : D, a ≤ b → b ∈ U) ∧
    ∀ S : Set D, ∀ s : D, IsDir S → HasSup S s → s ∈ U → (S ∩ U).Nonempty

variable (D) in
/-- The Scott topology, with the same open sets as the one in the statement. -/
@[instance_reducible]
def scottTop : TopologicalSpace D where
  IsOpen := IsScottOpen
  isOpen_univ := ⟨fun _ _ _ _ => trivial, fun _ _ hS _ _ =>
    let ⟨a, ha⟩ := hS.1; ⟨a, ha, trivial⟩⟩
  isOpen_inter := fun _ _ hU hV =>
    ⟨fun a ha b hab => ⟨hU.1 a ha.1 b hab, hV.1 a ha.2 b hab⟩,
     fun S s hS hs hUV =>
      let ⟨a, haS, haU⟩ := hU.2 S s hS hs hUV.1
      let ⟨b, hbS, hbV⟩ := hV.2 S s hS hs hUV.2
      let ⟨c, hcS, hac, hbc⟩ := hS.2 a haS b hbS
      ⟨c, hcS, hU.1 a haU c hac, hV.1 b hbV c hbc⟩⟩
  isOpen_sUnion := fun _ h𝒮 =>
    ⟨fun a ⟨U, hU, haU⟩ b hab => ⟨U, hU, (h𝒮 U hU).1 a haU b hab⟩,
     fun S s hS hs ⟨U, hU, hsU⟩ =>
      let ⟨a, haS, haU⟩ := (h𝒮 U hU).2 S s hS hs hsU
      ⟨a, haS, U, hU, haU⟩⟩

variable (D) in
/-- The maximal elements. -/
def maxD : Set D := {d : D | ∀ e : D, d ≤ e → e = d}

/-- Martin's measurements whose kernel is the set of maximal elements, as in the statement. -/
def IsMaxMeasurement (μ : D → ℝ) : Prop :=
  (∀ d : D, 0 ≤ μ d) ∧
    (∀ a b : D, a ≤ b → μ b ≤ μ a) ∧
    (∀ (S : Set D) (s : D), IsDir S → HasSup S s →
      ∀ ε : ℝ, 0 < ε → ∃ a ∈ S, μ a < μ s + ε) ∧
    (∀ d : D, μ d = 0 ↔ d ∈ maxD D) ∧
    (∀ d ∈ maxD D, ∀ U : Set D, IsScottOpen U → d ∈ U →
      ∃ ε : ℝ, 0 < ε ∧ ∀ a : D, a ≤ d → μ a < ε → a ∈ U)

/-! ### Comparison with Mathlib's order-theoretic notions -/

/-- Directed sets are Mathlib's nonempty `DirectedOn (· ≤ ·)` sets. -/
theorem isDir_iff {S : Set D} : IsDir S ↔ S.Nonempty ∧ DirectedOn (· ≤ ·) S := by
  refine and_congr_right fun _ => ?_
  exact ⟨fun h a ha b hb => by obtain ⟨c, hc, hac, hbc⟩ := h a ha b hb; exact ⟨c, hc, hac, hbc⟩,
    fun h a ha b hb => by obtain ⟨c, hc, hac, hbc⟩ := h a ha b hb; exact ⟨c, hc, hac, hbc⟩⟩

/-- Suprema are Mathlib's least upper bounds. -/
theorem hasSup_iff_isLUB {S : Set D} {s : D} : HasSup S s ↔ IsLUB S s :=
  ⟨fun h => ⟨h.1, fun _ hu => h.2 _ hu⟩, fun h => ⟨h.1, fun _ hu => h.2 hu⟩⟩

/-- Scott-open sets are the open sets of Mathlib's Scott topology `Topology.scott D univ`. -/
theorem isScottOpen_iff_isOpen_scott {U : Set D} :
    IsScottOpen U ↔ @IsOpen D (Topology.scott D univ) U := by
  let := Topology.scott D univ
  have : Topology.IsScott D univ := ⟨rfl⟩
  rw [Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ)]
  refine and_congr ⟨fun h a b hab ha => h a ha b hab, fun h a ha b hab => h hab ha⟩ ?_
  refine ⟨fun h d _ hne hd s hs hsU => h d s (isDir_iff.2 ⟨hne, hd⟩) (hasSup_iff_isLUB.2 hs) hsU,
    fun h S s hS hs hsU => ?_⟩
  exact h (mem_univ S) (isDir_iff.1 hS).1 (isDir_iff.1 hS).2 (hasSup_iff_isLUB.1 hs) hsU

variable (D) in
/-- The Scott topology of the statement is Mathlib's Scott topology `Topology.scott D univ`. -/
theorem scottTop_eq_scott : scottTop D = Topology.scott D univ :=
  TopologicalSpace.ext <| funext fun _ => propext isScottOpen_iff_isOpen_scott

/-- The statement of TBE-OP-3854, from a witness described with the named notions. -/
theorem of_structured (D : Type) [PartialOrder D]
    (h1 : ∀ S : Set D, IsDir S → ∃ s, HasSup S s)
    (h2 : ∀ S : Set D, (∃ u : D, ∀ a ∈ S, a ≤ u) → ∃ s, HasSup S s)
    (h3 : ∀ d : D, IsDir {k : D | IsCompactEl k ∧ k ≤ d} ∧
      HasSup {k : D | IsCompactEl k ∧ k ≤ d} d)
    (h4 : @IsGδ D (scottTop D) (maxD D))
    (h5 : ¬ ∃ μ : D → ℝ, IsMaxMeasurement μ) :
    OpenProblems.RecentProgress2.MartinReedScottDomainGDeltaMaximalNoMeasurement :=
  ⟨D, inferInstance, h1, h2, h3, h4, h5⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3854

end
end _Consolidated_010

-- Source: TbeOp4128.lean
section _Consolidated_011

/-!
# TBE-OP-4128: No LOTS extension of the Sorgenfrey line has a continuous separating family

This file formalizes a negative resolution of Bennett--Lutzer Question 5.21 (*Recent Progress in
General Topology II*, Ch. 3, p. 102): the Sorgenfrey line does not admit a dense embedding into a
linearly ordered topological space (LOTS) having a continuous separating family.

The negative answer was originally established by W.-X. Shi and Y.-Z. Gao (*Topology Appl.* 142
(2004), 89--94), and simplified by J.-S. Chen and W.-X. Shi (*Bull. Austral. Math. Soc.* 80
(2009), 472--475), who showed that every separable space with a continuous separating family has a
countable point-separating family of continuous real-valued functions.

## Proof outline

Suppose `(Y, ≤)` is a LOTS admitting a dense embedding `e : SorgenfreyLine → Y` and a continuous
separating family `f : Y → Y → Y → ℝ`.

1. **Separability of `Y`:** The image `d q = e q` (`q : ℚ`) of the rationals in the Sorgenfrey line
   is a countable dense subset `D = range d` of `Y`.
2. **Countable separating family:** By uniform continuity of `(x, y) ↦ f x y` off the diagonal, the
   countable family `{f (d q₁) (d q₂) | q₁, q₂ : ℚ}` of continuous functions `Y → ℝ` already
   separates all distinct points of `Y`.
3. **At most countably many jumps:** Let `J = {(a, b) ∈ Y × Y | a < b ∧ Ioo a b = ∅}` be the set of
   order jumps of `Y`. Jumps with an endpoint in `D` are countable because each endpoint uniquely
   determines its partner. For a jump `(a, b)` with `a, b ∉ D`, neither `{a}` nor `{b}` is open, so
   a separating function `g idx` and a rational `r` strictly between `g idx a` and `g idx b` yield
   points `d q₁ < a` and `b < d q₂` whose intervals `[d q₁, a]` and `[b, d q₂]` lie in the disjoint
   open sets `{y | g idx y < r}` and `{y | r < g idx y}` (or reversed). The tuple
   `(idx, decide (g idx a < g idx b), r, q₁, q₂)` uniquely determines `(a, b)`, so `J` is countable.
4. **Second countability and contradiction:** Adding the endpoints of all jumps to `D` gives a
   countable set `E ⊆ Y` such that `univ`, the rays `Ioi u`, `Iio v`, and the open intervals
   `Ioo u v` with `u, v ∈ E` form a countable topological basis for `Y`. Since second countability
   is hereditary along embeddings, `SorgenfreyLine` would be second countable, contradicting
   `SorgenfreyLine.not_secondCountableTopology`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4128

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems.RecentProgress2

section Helpers

variable {Y : Type*} [TopologicalSpace Y]

/-- A dense range into a space with a continuous separating family yields a countable
point-separating family of continuous real-valued functions indexed by `ℚ × ℚ`. -/
private theorem exists_countable_separating_of_denseRange
    {d : ℚ → Y} (hd : DenseRange d) (hcsf : HasContinuousSeparatingFamily Y) :
    ∃ g : ℚ × ℚ → Y → ℝ, (∀ p, Continuous (g p)) ∧
      ∀ x y : Y, x ≠ y → ∃ p : ℚ × ℚ, g p x ≠ g p y := by
  obtain ⟨f, hf_cont, hf_sep, hf_unif⟩ := hcsf
  refine ⟨fun p => f (d p.1) (d p.2), fun p => (hf_cont (d p.1) (d p.2)).1, fun x y hxy => ?_⟩
  have hne : f x y x ≠ f x y y := hf_sep x y hxy
  have hdist : 0 < |f x y x - f x y y| := abs_pos.mpr (sub_ne_zero.mpr hne)
  have hδ : 0 < |f x y x - f x y y| / 3 := by linarith
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hclose⟩ := hf_unif x y hxy _ hδ
  obtain ⟨q₁, hq₁⟩ := hd.exists_mem_open hUo ⟨x, hxU⟩
  obtain ⟨q₂, hq₂⟩ := hd.exists_mem_open hVo ⟨y, hyV⟩
  refine ⟨(q₁, q₂), fun heq => ?_⟩
  dsimp only at heq
  have hx := hclose (d q₁) hq₁ (d q₂) hq₂ x
  have hy := hclose (d q₁) hq₁ (d q₂) hq₂ y
  have htri : |f x y x - f x y y| ≤
      |f x y x - f (d q₁) (d q₂) x| + |f (d q₁) (d q₂) y - f x y y| := by
    calc
      |f x y x - f x y y|
          = |(f x y x - f (d q₁) (d q₂) x) + (f (d q₁) (d q₂) y - f x y y)| := by
            rw [heq]; ring_nf
      _ ≤ |f x y x - f (d q₁) (d q₂) x| + |f (d q₁) (d q₂) y - f x y y| := abs_add_le _ _
  rw [abs_sub_comm (f x y x) (f (d q₁) (d q₂) x)] at htri
  linarith

variable [LinearOrder Y] [OrderTopology Y]

/-- At the lower endpoint `a` of an order jump `(a, b)` outside a dense set `range d`, every open
neighbourhood of `a` contains a closed interval `[d q, a]` with `d q < a`. -/
private theorem exists_rat_Icc_subset_left
    {d : ℚ → Y} (hd : DenseRange d) {a b : Y} (hab : a < b) (hjump : Ioo a b = ∅)
    (haD : a ∉ range d) {U : Set Y} (hUo : IsOpen U) (haU : a ∈ U) :
    ∃ q : ℚ, d q < a ∧ Icc (d q) a ⊆ U := by
  have hnot_open : ¬ IsOpen ({a} : Set Y) := by
    intro ho
    obtain ⟨q, hq⟩ := hd.exists_mem_open ho ⟨a, rfl⟩
    exact haD ⟨q, hq⟩
  have hbelow : ∃ c : Y, c < a := by
    by_contra hno
    push Not at hno
    have hIio : Iio b = {a} := by
      ext x
      simp only [mem_Iio, mem_singleton_iff]
      constructor
      · intro hxb
        rcases lt_or_eq_of_le (hno x) with hax | hax
        · have hxab : x ∈ Ioo a b := ⟨hax, hxb⟩
          rw [hjump] at hxab
          exact hxab.elim
        · exact hax.symm
      · rintro rfl; exact hab
    exact hnot_open (hIio ▸ isOpen_Iio)
  obtain ⟨c, e, ⟨hca, hae⟩, hceU⟩ :=
    (mem_nhds_iff_exists_Ioo_subset' hbelow ⟨b, hab⟩).mp (hUo.mem_nhds haU)
  have hne : (Ioo c a).Nonempty := by
    rw [← ne_empty_iff_nonempty]
    intro hemp
    have hIoo : Ioo c b = {a} := by
      ext x
      simp only [mem_Ioo, mem_singleton_iff]
      constructor
      · rintro ⟨hcx, hxb⟩
        rcases lt_trichotomy x a with hxa | rfl | hax
        · have hxca : x ∈ Ioo c a := ⟨hcx, hxa⟩
          rw [hemp] at hxca
          exact hxca.elim
        · rfl
        · have hxab : x ∈ Ioo a b := ⟨hax, hxb⟩
          rw [hjump] at hxab
          exact hxab.elim
      · rintro rfl; exact ⟨hca, hab⟩
    exact hnot_open (hIoo ▸ isOpen_Ioo)
  obtain ⟨q, hqc, hqa⟩ := hd.exists_mem_open isOpen_Ioo hne
  refine ⟨q, hqa, fun x hx => hceU ⟨lt_of_lt_of_le hqc hx.1, lt_of_le_of_lt hx.2 hae⟩⟩

/-- At the upper endpoint `b` of an order jump `(a, b)` outside a dense set `range d`, every open
neighbourhood of `b` contains a closed interval `[b, d q]` with `b < d q`. -/
private theorem exists_rat_Icc_subset_right
    {d : ℚ → Y} (hd : DenseRange d) {a b : Y} (hab : a < b) (hjump : Ioo a b = ∅)
    (hbD : b ∉ range d) {V : Set Y} (hVo : IsOpen V) (hbV : b ∈ V) :
    ∃ q : ℚ, b < d q ∧ Icc b (d q) ⊆ V := by
  have hnot_open : ¬ IsOpen ({b} : Set Y) := by
    intro ho
    obtain ⟨q, hq⟩ := hd.exists_mem_open ho ⟨b, rfl⟩
    exact hbD ⟨q, hq⟩
  have habove : ∃ e : Y, b < e := by
    by_contra hno
    push Not at hno
    have hIoi : Ioi a = {b} := by
      ext x
      simp only [mem_Ioi, mem_singleton_iff]
      constructor
      · intro hax
        rcases lt_or_eq_of_le (hno x) with hxb | hxb
        · have hxab : x ∈ Ioo a b := ⟨hax, hxb⟩
          rw [hjump] at hxab
          exact hxab.elim
        · exact hxb
      · rintro rfl; exact hab
    exact hnot_open (hIoi ▸ isOpen_Ioi)
  obtain ⟨c, e, ⟨hcb, hbe⟩, hceV⟩ :=
    (mem_nhds_iff_exists_Ioo_subset' ⟨a, hab⟩ habove).mp (hVo.mem_nhds hbV)
  have hne : (Ioo b e).Nonempty := by
    rw [← ne_empty_iff_nonempty]
    intro hemp
    have hIoo : Ioo a e = {b} := by
      ext x
      simp only [mem_Ioo, mem_singleton_iff]
      constructor
      · rintro ⟨hax, hxe⟩
        rcases lt_trichotomy x b with hxb | rfl | hbx
        · have hxab : x ∈ Ioo a b := ⟨hax, hxb⟩
          rw [hjump] at hxab
          exact hxab.elim
        · rfl
        · have hxbe : x ∈ Ioo b e := ⟨hbx, hxe⟩
          rw [hemp] at hxbe
          exact hxbe.elim
      · rintro rfl; exact ⟨hab, hbe⟩
    exact hnot_open (hIoo ▸ isOpen_Ioo)
  obtain ⟨q, hbq, hqe⟩ := hd.exists_mem_open isOpen_Ioo hne
  refine ⟨q, hbq, fun x hx => hceV ⟨lt_of_lt_of_le hcb hx.1, lt_of_le_of_lt hx.2 hqe⟩⟩

/-- In a separable LOTS with a countable point-separating family of continuous real-valued
functions, the set of order jumps is countable. -/
private theorem countable_jumps_of_countable_separating
    {d : ℚ → Y} (hd : DenseRange d)
    {g : ℚ × ℚ → Y → ℝ} (hg_cont : ∀ p, Continuous (g p))
    (hg_sep : ∀ x y : Y, x ≠ y → ∃ p : ℚ × ℚ, g p x ≠ g p y) :
    {p : Y × Y | p.1 < p.2 ∧ Ioo p.1 p.2 = ∅}.Countable := by
  set J : Set (Y × Y) := {p | p.1 < p.2 ∧ Ioo p.1 p.2 = ∅}
  set D : Set Y := range d
  have hD : D.Countable := countable_range d
  have huniq_snd : ∀ {a b₁ b₂ : Y}, (a, b₁) ∈ J → (a, b₂) ∈ J → b₁ = b₂ := by
    rintro a b₁ b₂ ⟨h1, he1⟩ ⟨h2, he2⟩
    rcases lt_trichotomy b₁ b₂ with h | rfl | h
    · have hm : b₁ ∈ Ioo a b₂ := ⟨h1, h⟩
      rw [he2] at hm
      exact hm.elim
    · rfl
    · have hm : b₂ ∈ Ioo a b₁ := ⟨h2, h⟩
      rw [he1] at hm
      exact hm.elim
  have huniq_fst : ∀ {a₁ a₂ b : Y}, (a₁, b) ∈ J → (a₂, b) ∈ J → a₁ = a₂ := by
    rintro a₁ a₂ b ⟨h1, he1⟩ ⟨h2, he2⟩
    rcases lt_trichotomy a₁ a₂ with h | rfl | h
    · have hm : a₂ ∈ Ioo a₁ b := ⟨h, h2⟩
      rw [he1] at hm
      exact hm.elim
    · rfl
    · have hm : a₁ ∈ Ioo a₂ b := ⟨h, h1⟩
      rw [he2] at hm
      exact hm.elim
  set J₁ : Set (Y × Y) := {p ∈ J | p.1 ∈ D}
  set J₂ : Set (Y × Y) := {p ∈ J | p.2 ∈ D}
  set J₃ : Set (Y × Y) := {p ∈ J | p.1 ∉ D ∧ p.2 ∉ D}
  have hJ₁ : J₁.Countable := by
    refine MapsTo.countable_of_injOn (f := Prod.fst) (fun _ hp => hp.2) ?_ hD
    rintro ⟨a, b⟩ hp ⟨a', b'⟩ hq (h : a = a')
    subst h
    exact Prod.ext rfl (huniq_snd hp.1 hq.1)
  have hJ₂ : J₂.Countable := by
    refine MapsTo.countable_of_injOn (f := Prod.snd) (fun _ hp => hp.2) ?_ hD
    rintro ⟨a, b⟩ hp ⟨a', b'⟩ hq (h : b = b')
    subst h
    exact Prod.ext (huniq_fst hp.1 hq.1) rfl
  have hJ₃ : J₃.Countable := by
    let U : (ℚ × ℚ) × Bool × ℚ → Set Y := fun c =>
      if c.2.1 then {y | g c.1 y < (c.2.2 : ℝ)} else {y | (c.2.2 : ℝ) < g c.1 y}
    let V : (ℚ × ℚ) × Bool × ℚ → Set Y := fun c =>
      if c.2.1 then {y | (c.2.2 : ℝ) < g c.1 y} else {y | g c.1 y < (c.2.2 : ℝ)}
    have hUV_disj : ∀ c, Disjoint (U c) (V c) := by
      rintro ⟨idx, s, r⟩
      rw [Set.disjoint_left]
      intro y hyU hyV
      cases s <;> simp only [U, V, Bool.false_eq_true, ↓reduceIte, mem_ofPred_eq] at hyU hyV <;>
        exact lt_asymm hyU hyV
    have hcode : ∀ p : J₃, ∃ c : ((ℚ × ℚ) × Bool × ℚ) × ℚ × ℚ,
        d c.2.1 < p.val.1 ∧ Icc (d c.2.1) p.val.1 ⊆ U c.1 ∧
        p.val.2 < d c.2.2 ∧ Icc p.val.2 (d c.2.2) ⊆ V c.1 := by
      rintro ⟨⟨a, b⟩, ⟨⟨hab, hjump⟩, haD, hbD⟩⟩
      obtain ⟨idx, hne⟩ := hg_sep a b hab.ne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · obtain ⟨r, har, hrb⟩ := exists_rat_btwn hlt
        have hUo : IsOpen (U (idx, true, r)) := isOpen_lt (hg_cont idx) continuous_const
        have hVo : IsOpen (V (idx, true, r)) := isOpen_lt continuous_const (hg_cont idx)
        obtain ⟨q₁, hq₁a, hq₁U⟩ :=
          exists_rat_Icc_subset_left hd hab hjump haD hUo (by simpa [U] using har)
        obtain ⟨q₂, hbq₂, hq₂V⟩ :=
          exists_rat_Icc_subset_right hd hab hjump hbD hVo (by simpa [V] using hrb)
        exact ⟨((idx, true, r), (q₁, q₂)), hq₁a, hq₁U, hbq₂, hq₂V⟩
      · obtain ⟨r, hbr, hra⟩ := exists_rat_btwn hgt
        have hUo : IsOpen (U (idx, false, r)) := isOpen_lt continuous_const (hg_cont idx)
        have hVo : IsOpen (V (idx, false, r)) := isOpen_lt (hg_cont idx) continuous_const
        obtain ⟨q₁, hq₁a, hq₁U⟩ :=
          exists_rat_Icc_subset_left hd hab hjump haD hUo (by simpa [U] using hra)
        obtain ⟨q₂, hbq₂, hq₂V⟩ :=
          exists_rat_Icc_subset_right hd hab hjump hbD hVo (by simpa [V] using hbr)
        exact ⟨((idx, false, r), (q₁, q₂)), hq₁a, hq₁U, hbq₂, hq₂V⟩
    choose φ hφ using hcode
    have hφ_inj : Injective φ := by
      intro p₁ p₂ heq
      have h1 := hφ p₁
      have h2 := hφ p₂
      rw [heq] at h1
      have hnot_lt : ∀ {a b a' b' : Y}, (a, b) ∈ J → (a', b') ∈ J →
          d (φ p₂).2.1 < a → Icc (d (φ p₂).2.1) a ⊆ U (φ p₂).1 →
          d (φ p₂).2.1 < a' → b' < d (φ p₂).2.2 → Icc b' (d (φ p₂).2.2) ⊆ V (φ p₂).1 →
          ¬ a' < a := by
        intro a b a' b' _ ⟨ha'b', hjump'⟩ _ hU hq₁a' hb'q₂ hV ha'a
        have hb'a : b' ≤ a := by
          by_contra h
          push Not at h
          have hma : a ∈ Ioo a' b' := ⟨ha'a, h⟩
          rw [hjump'] at hma
          exact hma.elim
        have hb'U : b' ∈ U (φ p₂).1 := hU ⟨(hq₁a'.trans ha'b').le, hb'a⟩
        have hb'V : b' ∈ V (φ p₂).1 := hV ⟨le_rfl, hb'q₂.le⟩
        exact Set.disjoint_left.mp (hUV_disj (φ p₂).1) hb'U hb'V
      have hle₁ : p₁.val.1 ≤ p₂.val.1 :=
        not_lt.mp (hnot_lt p₁.property.1 p₂.property.1 h1.1 h1.2.1 h2.1 h2.2.2.1 h2.2.2.2)
      have hle₂ : p₂.val.1 ≤ p₁.val.1 :=
        not_lt.mp (hnot_lt p₂.property.1 p₁.property.1 h2.1 h2.2.1 h1.1 h1.2.2.1 h1.2.2.2)
      have hfst : p₁.val.1 = p₂.val.1 := le_antisymm hle₁ hle₂
      apply Subtype.ext
      refine Prod.ext hfst ?_
      have hp₁J : (p₁.val.1, p₁.val.2) ∈ J := p₁.property.1
      have hp₂J : (p₁.val.1, p₂.val.2) ∈ J := hfst ▸ p₂.property.1
      exact huniq_snd hp₁J hp₂J
    exact hφ_inj.countable
  refine ((hJ₁.union hJ₂).union hJ₃).mono ?_
  intro p hp
  by_cases h1 : p.1 ∈ D
  · exact Or.inl (Or.inl ⟨hp, h1⟩)
  · by_cases h2 : p.2 ∈ D
    · exact Or.inl (Or.inr ⟨hp, h2⟩)
    · exact Or.inr ⟨hp, h1, h2⟩

/-- A separable LOTS with at most countably many order jumps is second countable. -/
private theorem secondCountableTopology_of_denseRange_countable_jumps
    {d : ℚ → Y} (hd : DenseRange d)
    (hJ : {p : Y × Y | p.1 < p.2 ∧ Ioo p.1 p.2 = ∅}.Countable) :
    SecondCountableTopology Y := by
  set J : Set (Y × Y) := {p | p.1 < p.2 ∧ Ioo p.1 p.2 = ∅}
  set E : Set Y := range d ∪ (Prod.fst '' J) ∪ (Prod.snd '' J)
  have hE : E.Countable :=
    ((countable_range d).union (hJ.image Prod.fst)).union (hJ.image Prod.snd)
  have happrox_left : ∀ {a x : Y}, a < x → ∃ u ∈ E, a ≤ u ∧ u < x := by
    intro a x hax
    rcases (Ioo a x).eq_empty_or_nonempty with hemp | hne
    · exact ⟨a, Or.inl (Or.inr ⟨(a, x), ⟨hax, hemp⟩, rfl⟩), le_rfl, hax⟩
    · obtain ⟨q, haq, hqx⟩ := hd.exists_mem_open isOpen_Ioo hne
      exact ⟨d q, Or.inl (Or.inl ⟨q, rfl⟩), haq.le, hqx⟩
  have happrox_right : ∀ {x b : Y}, x < b → ∃ v ∈ E, x < v ∧ v ≤ b := by
    intro x b hxb
    rcases (Ioo x b).eq_empty_or_nonempty with hemp | hne
    · exact ⟨b, Or.inr ⟨(x, b), ⟨hxb, hemp⟩, rfl⟩, hxb, le_rfl⟩
    · obtain ⟨q, hxq, hqb⟩ := hd.exists_mem_open isOpen_Ioo hne
      exact ⟨d q, Or.inl (Or.inl ⟨q, rfl⟩), hxq, hqb.le⟩
  set B : Set (Set Y) :=
    {univ} ∪ (Ioi '' E) ∪ (Iio '' E) ∪ ((fun p : Y × Y => Ioo p.1 p.2) '' (E ×ˢ E))
  have hB_count : B.Countable :=
    (((countable_singleton univ).union (hE.image Ioi)).union (hE.image Iio)).union
      ((hE.prod hE).image _)
  have hB_open : ∀ s ∈ B, IsOpen s := by
    rintro s (((rfl | ⟨u, -, rfl⟩) | ⟨v, -, rfl⟩) | ⟨⟨u, v⟩, -, rfl⟩)
    · exact isOpen_univ
    · exact isOpen_Ioi
    · exact isOpen_Iio
    · exact isOpen_Ioo
  have hB_basis : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds hB_open fun x W hxW hWo => ?_
    have hmem : W ∈ 𝓝 x := hWo.mem_nhds hxW
    rw [nhds_eq_order] at hmem
    obtain ⟨s₁, hs₁, s₂, hs₂, rfl⟩ := mem_inf_iff.mp hmem
    have hleft : (∃ u ∈ E, u < x ∧ Ioi u ⊆ s₁) ∨ s₁ = univ := by
      rcases isEmpty_or_nonempty (Iio x) with hempty | hne
      · right
        rw [iInf_subtype', iInf_of_empty, Filter.mem_top] at hs₁
        exact hs₁
      · left
        rw [iInf_subtype', mem_iInf_of_directed] at hs₁
        · obtain ⟨⟨a, hax⟩, ha⟩ := hs₁
          obtain ⟨u, huE, hau, hux⟩ := happrox_left hax
          exact ⟨u, huE, hux, (Ioi_subset_Ioi hau).trans ha⟩
        · intro ⟨a₁, ha₁⟩ ⟨a₂, ha₂⟩
          exact ⟨⟨max a₁ a₂, max_lt ha₁ ha₂⟩,
            principal_mono.2 (Ioi_subset_Ioi (le_max_left _ _)),
            principal_mono.2 (Ioi_subset_Ioi (le_max_right _ _))⟩
    have hright : (∃ v ∈ E, x < v ∧ Iio v ⊆ s₂) ∨ s₂ = univ := by
      rcases isEmpty_or_nonempty (Ioi x) with hempty | hne
      · right
        rw [iInf_subtype', iInf_of_empty, Filter.mem_top] at hs₂
        exact hs₂
      · left
        rw [iInf_subtype', mem_iInf_of_directed] at hs₂
        · obtain ⟨⟨b, hxb⟩, hb⟩ := hs₂
          obtain ⟨v, hvE, hxv, hvb⟩ := happrox_right hxb
          exact ⟨v, hvE, hxv, (Iio_subset_Iio hvb).trans hb⟩
        · intro ⟨b₁, hb₁⟩ ⟨b₂, hb₂⟩
          exact ⟨⟨min b₁ b₂, lt_min hb₁ hb₂⟩,
            principal_mono.2 (Iio_subset_Iio (min_le_left _ _)),
            principal_mono.2 (Iio_subset_Iio (min_le_right _ _))⟩
    rcases hleft with ⟨u, huE, hux, hu₁⟩ | rfl
    · rcases hright with ⟨v, hvE, hxv, hv₂⟩ | rfl
      · refine ⟨Ioo u v, Or.inr ⟨(u, v), ⟨huE, hvE⟩, rfl⟩, ⟨hux, hxv⟩, ?_⟩
        exact fun y hy => ⟨hu₁ hy.1, hv₂ hy.2⟩
      · refine ⟨Ioi u, Or.inl (Or.inl (Or.inr ⟨u, huE, rfl⟩)), hux, ?_⟩
        exact fun y hy => ⟨hu₁ hy, trivial⟩
    · rcases hright with ⟨v, hvE, hxv, hv₂⟩ | rfl
      · refine ⟨Iio v, Or.inl (Or.inr ⟨v, hvE, rfl⟩), hxv, ?_⟩
        exact fun y hy => ⟨trivial, hv₂ hy⟩
      · exact ⟨univ, Or.inl (Or.inl (Or.inl rfl)), trivial, fun _ _ => ⟨trivial, trivial⟩⟩
  exact ⟨⟨B, hB_count, hB_basis.eq_generateFrom⟩⟩

end Helpers

/-- **TBE-OP-4128** (Bennett--Lutzer Question 5.21): the Sorgenfrey line does not admit a LOTS
extension having a continuous separating family. -/
public theorem disproved : ¬ BennettLutzerSorgenfreyLotsExtensionContinuousSeparatingFamily := by
  rintro ⟨Y, tY, ⟨⟨lo, hOrd⟩, e, he, hdense⟩, hcsf⟩
  let : TopologicalSpace Y := tY
  let : LinearOrder Y := lo
  have : OrderTopology Y := hOrd
  have hd : DenseRange (fun q : ℚ => e (q : SorgenfreyLine)) := by
    refine dense_iff_inter_open.mpr fun U hUo hUne => ?_
    obtain ⟨y, hyU, x, rfl⟩ := hdense.inter_open_nonempty U hUo hUne
    obtain ⟨q, hq⟩ := SorgenfreyLine.denseRange_ratCast.exists_mem_open
      (hUo.preimage he.continuous) ⟨x, hyU⟩
    exact ⟨e (q : SorgenfreyLine), hq, ⟨q, rfl⟩⟩
  obtain ⟨g, hg_cont, hg_sep⟩ := exists_countable_separating_of_denseRange hd hcsf
  have hJ := countable_jumps_of_countable_separating hd hg_cont hg_sep
  have : SecondCountableTopology Y :=
    secondCountableTopology_of_denseRange_countable_jumps hd hJ
  have : SecondCountableTopology SorgenfreyLine := he.isInducing.secondCountableTopology
  exact SorgenfreyLine.not_secondCountableTopology inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp4128

end _Consolidated_011

-- Source: TbeOp2423.lean
section _Consolidated_012

/-!
# TBE-OP-2423: regular first-countable paratopological groups are submetrizable

We prove `RecentProgress2.ArhangelskiiFirstCountableParatopologicalSubmetrizable`
(Arhangel'skiĭ, *Recent Progress in General Topology II*, Problem 3.11(a)): every regular `T₁`
first-countable paratopological group admits a coarser metrizable topology. A regular `T₁` space
is Hausdorff, and every first-countable Hausdorff paratopological group is submetrizable: the
quasi-Roelcke uniformity is separated, countably generated and coarser than the topology (see
`TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable`). This is a result of
T. Banakh and A. Ravsky (Topology Proc. 47 (2016), Theorem 6.4; Proc. Amer. Math. Soc. 145
(2017), Corollary 8).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2423

open TopologyByExample.OpenProblems

/-- **TBE-OP-2423** holds: every regular first-countable paratopological group is
submetrizable. -/
theorem proved :
    RecentProgress2.ArhangelskiiFirstCountableParatopologicalSubmetrizable := by
  intro G _ _ hG _ _ _
  exact ParatopologicalSubmetrizable.submetrizableSpace hG

end TopologyByExample.OpenProblems.Solutions.TbeOp2423

end
end _Consolidated_012

-- Source: TbeOp1000/AlphaToQN.lean
section _Consolidated_013

/-!
# If `C_p(X)` is an `α₁`-space then `X` is a `QN`-space

Let continuous `f n` tend to `0` pointwise. The rows `r i n = (i + 1) f n` tend to the zero
function in `C_p(X)`, so the `α₁` property gives one sequence `t → 0` containing a tail of each
row. Choose `N i` so that, for `n ≥ N i`, the term `r i n` is a term of `t` and differs from
every nonzero term among `t 0, …, t i` (possible since `C_p(X)` is Hausdorff). Let `g n` be the
largest `i ≤ n` with `N i' ≤ n` for all `i' ≤ i`; then `g n → ∞`, and the control sequence is
`1 / (g n + 1)`. At a point `x`, once `|t j x| ≤ 1` for `j ≥ J` and `g n ≥ J`, the term
`r (g n) n` is either the zero function or a term `t j` with `j > g n ≥ J`; in both cases
`|f n x| ≤ 1 / (g n + 1)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1000

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.RecentProgress2

variable {X : Type} [TopologicalSpace X]

attribute [local instance] t2Space_cp

/-- If `C_p(X)` is an `α₁`-space, then `X` is a `QN`-space. -/
theorem qn_of_alpha1 (hA : IsAlpha1Space (CpSpace X)) : IsQNSpace X := by
  classical
  intro f hf hlim
  let r : ℕ → ℕ → CpSpace X := fun i n =>
    ⟨fun x => ((i : ℝ) + 1) * f n x, continuous_const.mul (hf n)⟩
  let z : CpSpace X := ⟨fun _ => 0, continuous_const⟩
  have hr : ∀ i, Tendsto (r i) atTop (𝓝 z) := fun i => tendsto_cp_iff.2 fun x => by
    simpa only [mul_zero, z, r] using (hlim x).const_mul ((i : ℝ) + 1)
  obtain ⟨t, ht, hrange⟩ := hA z r hr
  have hgood : ∀ i, ∀ᶠ n in atTop, r i n ∈ range t ∧ ∀ j ≤ i, t j ≠ z → r i n ≠ t j := by
    intro i
    refine (eventually_atTop.2 (hrange i)).and (eventually_forall_le i fun j => ?_)
    by_cases hj : t j = z
    · exact Eventually.of_forall fun _ h => absurd hj h
    · exact ((hr i).eventually (eventually_ne_nhds (Ne.symm hj))).mono fun _ hn _ => hn
  choose N hN using fun i => eventually_atTop.1 (hgood i)
  let g : ℕ → ℕ := fun n => Nat.findGreatest (fun i => ∀ i' ≤ i, N i' ≤ n) n
  have hgtop : Tendsto g atTop atTop := by
    refine tendsto_atTop.2 fun J => ?_
    filter_upwards [eventually_ge_atTop J,
      eventually_forall_le J fun i' => eventually_ge_atTop (N i')] with n hn hP
    exact Nat.le_findGreatest hn hP
  refine ⟨fun n => 1 / ((g n : ℝ) + 1), fun n => by positivity,
    tendsto_one_div_add_atTop_nhds_zero_nat.comp hgtop, fun x => ?_⟩
  have htx : Tendsto (fun j => (t j).val x) atTop (𝓝 0) := tendsto_cp_iff.1 ht x
  obtain ⟨J, hJ⟩ := eventually_atTop.1 ((Metric.tendsto_nhds.1 htx) 1 one_pos)
  obtain ⟨K, hK⟩ := eventually_atTop.1
    ((hgtop.eventually_ge_atTop J).and (eventually_ge_atTop (N 0)))
  refine ⟨K, fun n hn => ?_⟩
  obtain ⟨hgJ, hN0⟩ := hK n hn
  set i := g n with hi
  have hP : ∀ i' ≤ i, N i' ≤ n :=
    Nat.findGreatest_spec (P := fun i => ∀ i' ≤ i, N i' ≤ n) (m := 0) (Nat.zero_le n)
      fun i' hi' => by rw [Nat.le_zero.1 hi']; exact hN0
  obtain ⟨⟨j, hj⟩, hne⟩ := hN i n (hP i le_rfl)
  have hval : (t j).val x = ((i : ℝ) + 1) * f n x := by rw [hj]
  have hpos : (0 : ℝ) < (i : ℝ) + 1 := by positivity
  by_cases hz : t j = z
  · have h0 : ((i : ℝ) + 1) * f n x = 0 := by rw [← hval, hz]
    rw [(mul_eq_zero.1 h0).resolve_left hpos.ne', abs_zero]
    positivity
  · have hji : i < j := by
      by_contra hle
      exact hne j (not_lt.1 hle) hz hj.symm
    have h1 := hJ j (by omega)
    rw [Real.dist_eq, sub_zero, hval, abs_mul, abs_of_pos hpos] at h1
    rw [le_div_iff₀ hpos, mul_comm]
    exact h1.le

end TopologyByExample.OpenProblems.Solutions.TbeOp1000

end
end _Consolidated_013

-- Source: TbeOp1000/QNtoAlpha.lean
section _Consolidated_014

/-!
# If `X` is a `QN`-space then `C_p(X)` is an `α₁`-space

Let rows `s i` converge to `f` in `C_p(X)`. Index all terms by `k = ⟨i, m⟩` (the pairing
function) and put `h k = min (1 / (i + 1)) |s i m - f|`. These continuous functions tend to
`0` pointwise, so the `QN` property gives a control sequence `d k → 0` with `h k x ≤ d k` for
all large `k`, at every `x`. The single sequence takes the value `s i m` at index `k` when
`d k < 1 / (i + 1)`, and the value `f` otherwise. Each row is eventually used, because
`d ⟨i, m⟩ → 0` as `m` grows; and at each point the distance of the `k`-th term to `f` is at
most `d k` for all large `k`, because whenever `s i m` is used the minimum defining `h k` is
the second term.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1000

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.RecentProgress2

variable {X : Type} [TopologicalSpace X]

/-- If `X` is a `QN`-space, then `C_p(X)` is an `α₁`-space. -/
theorem alpha1_of_qn (hX : IsQNSpace X) : IsAlpha1Space (CpSpace X) := by
  intro f s hs
  have hs' : ∀ i x, Tendsto (fun m => (s i m).val x) atTop (𝓝 (f.val x)) :=
    fun i => tendsto_cp_iff.1 (hs i)
  set e : ℕ → ℝ := fun i => 1 / ((i : ℝ) + 1) with he
  have he0 : ∀ i, 0 < e i := fun i => by positivity
  set h : ℕ → X → ℝ := fun k x =>
    min (e (Nat.unpair k).1) |(s (Nat.unpair k).1 (Nat.unpair k).2).val x - f.val x| with hh
  have hcont : ∀ k, Continuous (h k) := fun k =>
    continuous_const.min (((s _ _).property.sub f.property).abs)
  have hnn : ∀ k x, 0 ≤ h k x := fun k x => le_min (he0 _).le (abs_nonneg _)
  have hlim : ∀ x, Tendsto (fun k => h k x) atTop (𝓝 0) := by
    intro x
    rw [Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨I, hI⟩ := eventually_atTop.1
      ((tendsto_one_div_add_atTop_nhds_zero_nat).eventually (gt_mem_nhds hε))
    have hrow : ∀ i, ∀ᶠ m in atTop, |(s i m).val x - f.val x| < ε := fun i => by
      simpa only [Real.dist_eq] using (Metric.tendsto_nhds.1 (hs' i x)) ε hε
    obtain ⟨M, hM⟩ := eventually_atTop.1 (eventually_forall_le I hrow)
    filter_upwards [eventually_unpair_ge I M] with k hk
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (hnn k x)]
    by_cases hi : I ≤ (Nat.unpair k).1
    · exact (min_le_left _ _).trans_lt (hI _ hi)
    · have hm : M ≤ (Nat.unpair k).2 := hk.resolve_left hi
      exact (min_le_right _ _).trans_lt (hM _ hm _ (by omega))
  obtain ⟨d, hd0, hd, hN⟩ := hX h hcont hlim
  let t : ℕ → CpSpace X := fun k =>
    if d k < e (Nat.unpair k).1 then s (Nat.unpair k).1 (Nat.unpair k).2 else f
  refine ⟨t, ?_, ?_⟩
  · refine tendsto_cp_iff.2 fun x => ?_
    obtain ⟨N, hNx⟩ := hN x
    rw [tendsto_iff_norm_sub_tendsto_zero]
    refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ hd
    filter_upwards [eventually_ge_atTop N] with k hk
    rw [Real.norm_eq_abs]
    by_cases hc : d k < e (Nat.unpair k).1
    · simp only [t, hc, ↓reduceIte]
      have hb := hNx k hk
      rw [abs_of_nonneg (hnn k x)] at hb
      rcases min_le_iff.1 hb with h1 | h1
      · exact absurd h1 (not_le.2 hc)
      · exact h1
    · simp only [t, hc, ↓reduceIte, sub_self, abs_zero]
      exact (hd0 k).le
  · intro i
    have hdi : Tendsto (fun m => d (Nat.pair i m)) atTop (𝓝 0) :=
      hd.comp (tendsto_atTop_mono (Nat.right_le_pair i) tendsto_id)
    obtain ⟨N, hN'⟩ := eventually_atTop.1 (hdi.eventually (gt_mem_nhds (he0 i)))
    refine ⟨N, fun m hm => ⟨Nat.pair i m, ?_⟩⟩
    have hc : d (Nat.pair i m) < e i := hN' m hm
    simp only [t, Nat.unpair_pair, hc, ↓reduceIte]

end TopologyByExample.OpenProblems.Solutions.TbeOp1000

end
end _Consolidated_014

-- Source: TbeOp3091/Peaks.lean
section _Consolidated_015

/-!
# Continuous peaks that detect exact open sets by distance

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3091

open Set Filter Topology TopologicalSpace Function

noncomputable section

open Metric

variable {X : Type} [MetricSpace X]

private theorem peak_exists {U : Set X} (ho : IsOpen U) {c : X} (hc : c ∈ U) :
    ∃ f : X → ℝ, Continuous f ∧ (∀ x, 0 ≤ f x ∧ f x ≤ 1) ∧
      (∀ x, 0 < f x ↔ x ∈ U) ∧ ∀ x, f x = 1 ↔ x = c := by
  classical
  let a (x : X) : ℝ := if U = univ then 1 else infDist x Uᶜ
  have ac : Continuous a := by
    by_cases h : U = univ
    · simpa [a, h] using (continuous_const : Continuous (fun _ : X ↦ (1 : ℝ)))
    · simpa [a, h] using continuous_infDist_pt Uᶜ
  have an (x : X) : 0 ≤ a x := by
    dsimp only [a]
    split
    · norm_num
    · exact infDist_nonneg
  have ap (x : X) : 0 < a x ↔ x ∈ U := by
    by_cases h : U = univ
    · simp only [h, ↓reduceIte, zero_lt_one, mem_univ, a]
    · simpa [a, h] using (ho.isClosed_compl.notMem_iff_infDist_pos (Set.nonempty_compl.mpr h)
        (x := x)).symm
  have dp (x : X) : 0 < a x + dist x c := by
    by_cases h : x = c
    · simpa only [h, dist_self, add_zero] using (ap c).mpr hc
    · exact add_pos_of_nonneg_of_pos (an x) (dist_pos.mpr h)
  refine ⟨fun x ↦ a x / (a x + dist x c),
    ac.div (ac.add (continuous_id.dist continuous_const)) (fun x ↦ (dp x).ne'), ?_, ?_, ?_⟩
  · intro x
    exact ⟨div_nonneg (an x) (dp x).le, (div_le_one (dp x)).mpr
      (by linarith [dist_nonneg (x := x) (y := c)])⟩
  · intro x
    rw [lt_div_iff₀ (dp x), zero_mul, ap]
  · intro x
    rw [div_eq_one_iff_eq (dp x).ne', eq_comm (a := a x), add_eq_left, dist_eq_zero]

/-- The continuous peak for an open set in a colored cover. -/
def peak (C : ColoredCover X) (i : C.I) : X → ℝ :=
  (peak_exists (C.opened i) (C.center_mem i)).choose

private theorem peak_spec (C : ColoredCover X) (i : C.I) : Continuous (peak C i) ∧
    (∀ x, 0 ≤ peak C i x ∧ peak C i x ≤ 1) ∧ (∀ x, 0 < peak C i x ↔ x ∈ C.U i) ∧
    ∀ x, peak C i x = 1 ↔ x = C.center i :=
  (peak_exists (C.opened i) (C.center_mem i)).choose_spec

private theorem vanishes (C : ColoredCover X) (i : C.I) {x : X} (h : x ∉ C.U i) :
    peak C i x = 0 := le_antisymm (le_of_not_gt (fun hp ↦ h ((peak_spec C i).2.2.1 x |>.mp hp)))
  ((peak_spec C i).2.1 x).1

private theorem at_center (C : ColoredCover X) (i : C.I) : peak C i (C.center i) = 1 :=
  ((peak_spec C i).2.2.2 _).mpr rfl

/-- Supremum of the coordinate distances of a finite-at-each-point family of peaks. -/
def gauge (C : ColoredCover X) (x y : X) : ℝ := ⨆ i, dist (peak C i x) (peak C i y)

private theorem peak_dist_le (C : ColoredCover X) (i : C.I) (x y : X) :
    dist (peak C i x) (peak C i y) ≤ 1 := by
  obtain ⟨hx, hx'⟩ := (peak_spec C i).2.1 x
  obtain ⟨hy, hy'⟩ := (peak_spec C i).2.1 y
  rw [Real.dist_eq, abs_le]
  constructor <;> linarith

private theorem attained (C : ColoredCover X) (x y : X) :
    ∃ i, gauge C x y = dist (peak C i x) (peak C i y) := by
  classical
  let f (i : C.I) := dist (peak C i x) (peak C i y)
  let T := {i | x ∈ C.U i} ∪ {i | y ∈ C.U i}
  have ht : T.Finite := (C.finiteNear.point_finite x).union (C.finiteNear.point_finite y)
  have hr : (range f).Finite := ((ht.image f).insert 0).subset (by
    rintro _ ⟨i, rfl⟩
    by_cases h : i ∈ T
    · exact Or.inr (mem_image_of_mem f h)
    · exact Or.inl (by
        simp only [T, mem_union, mem_ofPred_eq, not_or] at h
        simp only [vanishes C i h.1, vanishes C i h.2, dist_self, f]))
  obtain ⟨i₀, -⟩ := C.covers x
  obtain ⟨z, hz, hmax⟩ := hr.exists_maximal ⟨f i₀, mem_range_self _⟩
  obtain ⟨i, rfl⟩ := hz
  refine ⟨i, (show sSup (range f) = f i from IsGreatest.csSup_eq ⟨mem_range_self i, ?_⟩)⟩
  intro a ha
  exact le_of_not_gt fun h ↦ h.not_ge (hmax ha h.le)

private theorem coord_le (C : ColoredCover X) (i : C.I) (x y : X) :
    dist (peak C i x) (peak C i y) ≤ gauge C x y :=
  le_ciSup (f := fun j ↦ dist (peak C j x) (peak C j y))
    ⟨1, by rintro _ ⟨j, rfl⟩; exact peak_dist_le C j x y⟩ i

/-- The gauge is a bounded pseudometric and its balls are neighborhoods of their centers. -/
theorem gauge_spec (C : ColoredCover X) :
    (∀ x y, 0 ≤ gauge C x y ∧ gauge C x y ≤ 1) ∧
    (∀ x, gauge C x x = 0) ∧ (∀ x y, gauge C x y = gauge C y x) ∧
    (∀ x y z, gauge C x z ≤ gauge C x y + gauge C y z) ∧
    ∀ x (ε : ℝ), 0 < ε → ∀ᶠ y in 𝓝 x, gauge C x y < ε := by
  refine ⟨fun x y ↦ ?_, fun x ↦ ?_, fun x y ↦ ?_, fun x y z ↦ ?_, fun x ε he ↦ ?_⟩
  · obtain ⟨i, hi⟩ := attained C x y
    exact hi ▸ ⟨dist_nonneg, peak_dist_le C i x y⟩
  · obtain ⟨i, hi⟩ := attained C x x
    simpa only [dist_self] using hi
  · simp only [gauge, dist_comm]
  · obtain ⟨i, hi⟩ := attained C x z
    rw [hi]
    exact (dist_triangle _ (peak C i y) _).trans (add_le_add (coord_le C i x y) (coord_le C i y z))
  · obtain ⟨T, hT, ht⟩ := C.finiteNear x
    have hx := mem_of_mem_nhds hT
    have ev (i : C.I) : ∀ᶠ y in 𝓝 x, dist (peak C i x) (peak C i y) < ε :=
      (isOpen_lt (continuous_const.dist (peak_spec C i).1) continuous_const).mem_nhds (by simpa)
    filter_upwards [hT, ht.eventually_all.mpr (fun i _ ↦ ev i)] with y hy hy'
    obtain ⟨i, hi⟩ := attained C x y
    rw [hi]
    by_cases h : (C.U i ∩ T).Nonempty
    · exact hy' i h
    · simpa [vanishes C i (fun a ↦ h ⟨x, a, hx⟩), vanishes C i (fun a ↦ h ⟨y, a, hy⟩)] using he

/-- The open unit ball of the gauge at the private center is exactly the cover member. -/
theorem gauge_ball (C : ColoredCover X) (i : C.I) (x : X) :
    gauge C (C.center i) x < 1 ↔ x ∈ C.U i := by
  constructor
  · intro h
    have hl := (coord_le C i (C.center i) x).trans_lt h
    rw [at_center, Real.dist_eq, abs_lt] at hl
    exact ((peak_spec C i).2.2.1 x).mp (by linarith [hl.2])
  · intro hx
    obtain ⟨j, hj⟩ := attained C (C.center i) x
    rw [hj]
    by_cases h : j = i
    · subst j
      rw [at_center, Real.dist_eq, abs_lt]
      have hp := ((peak_spec C i).2.2.1 x).mpr hx
      constructor <;> linarith [((peak_spec C i).2.1 x).2]
    · rw [vanishes C j (fun h' ↦ h (C.sole i j h')), Real.dist_eq, zero_sub, abs_neg,
        abs_of_nonneg ((peak_spec C j).2.1 x).1]
      apply lt_of_le_of_ne ((peak_spec C j).2.1 x).2
      intro he
      have eqc := ((peak_spec C j).2.2.2 x).mp he
      exact h (C.sole j i (eqc ▸ hx)).symm

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3091

end
end _Consolidated_015

-- Source: TbeOp3854/Domain.lean
section _Consolidated_016

/-!
# The domain of compact subsets

The domain of nonempty sets that are compact or the whole space, ordered by reverse inclusion,
over a Hausdorff space. Directed suprema and bounded suprema are intersections, so the domain is a
bounded-complete dcpo; the maximal elements are the singletons; open elements are compact elements,
and, under a separation hypothesis on compact sets, compact elements are open and the domain is
algebraic.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3854

variable (X : Type*) [TopologicalSpace X]

/-- Nonempty subsets that are compact or the whole space, ordered by reverse inclusion. -/
def Dom : Type _ := {K : Set X // K.Nonempty ∧ (IsCompact K ∨ K = univ)}

variable {X}

instance : PartialOrder (Dom X) where
  le a b := b.val ⊆ a.val
  le_refl _ := subset_rfl
  le_trans _ _ _ h₁ h₂ := h₂.trans h₁
  le_antisymm _ _ h₁ h₂ := Subtype.ext (h₂.antisymm h₁)

/-- The order is reverse inclusion. -/
theorem le_iff {a b : Dom X} : a ≤ b ↔ b.val ⊆ a.val := Iff.rfl

/-- The singleton `{x}` as an element of the domain. -/
def single (x : X) : Dom X := ⟨{x}, singleton_nonempty x, Or.inl isCompact_singleton⟩

/-- A nonempty compact set as an element of the domain. -/
def ofCompact (K : Set X) (hne : K.Nonempty) (hK : IsCompact K) : Dom X := ⟨K, hne, Or.inl hK⟩


/-- The intersection of the members of a family of elements of the domain. -/
def inter (S : Set (Dom X)) : Set X := ⋂ a ∈ S, a.val

/-- Membership in the intersection of a family. -/
theorem mem_inter {S : Set (Dom X)} {x : X} : x ∈ inter S ↔ ∀ a ∈ S, x ∈ a.val := mem_iInter₂

/-- If the intersection of `S` is the underlying set of `s`, then `s` is the supremum of `S`. -/
theorem hasSup_of_val_eq {S : Set (Dom X)} {s : Dom X} (h : s.val = inter S) : HasSup S s :=
  ⟨fun a ha _ hx => mem_inter.1 (h ▸ hx) a ha,
   fun _ hu _ hx => h ▸ mem_inter.2 fun a ha => hu a ha hx⟩

/-- Suprema are unique. -/
theorem HasSup.unique {S : Set (Dom X)} {s t : Dom X} (hs : HasSup S s) (ht : HasSup S t) :
    s = t :=
  le_antisymm (hs.2 t ht.1) (ht.2 s hs.1)

/-- The maximal elements are the subsingletons, that is, the singletons. -/
theorem mem_maxD_iff {d : Dom X} : d ∈ maxD (Dom X) ↔ d.val.Subsingleton := by
  constructor
  · intro h x hx y hy
    have hx' : single x = d := h (single x) (singleton_subset_iff.2 hx)
    have : y ∈ (single x).val := hx' ▸ hy
    exact (mem_singleton_iff.1 this).symm
  · intro h e (he : e.val ⊆ d.val)
    obtain ⟨x, hx⟩ := e.property.1
    exact Subtype.ext (Subset.antisymm he fun y hy => h hy (he hx) ▸ hx)

/-- Singletons are maximal. -/
theorem single_mem_maxD (x : X) : single x ∈ maxD (Dom X) :=
  mem_maxD_iff.2 subsingleton_singleton

/-- The principal filter of a compact element is Scott open. -/
theorem isScottOpen_Ici {k : Dom X} (hk : IsCompactEl k) :
    IsScottOpen {d : Dom X | k ≤ d} :=
  ⟨fun _ ha _ hab => le_trans ha hab, fun S s hS hs hks =>
    let ⟨a, haS, hka⟩ := hk S s hS hs hks; ⟨a, haS, hka⟩⟩

variable [T2Space X]

/-- Every element of the domain is a closed set. -/
theorem isClosed_val (a : Dom X) : IsClosed a.val := by
  rcases a.property.2 with h | h
  · exact h.isClosed
  · rw [h]; exact isClosed_univ

/-- The members of a family cut down to a fixed compact member `a₀`. -/
def cut (S : Set (Dom X)) (a₀ : Dom X) (a : S) : Set X := a.val.val ∩ a₀.val

/-- The cut-down family of a directed family is a directed family of nonempty compact closed
sets with the same intersection. -/
theorem cut_props {S : Set (Dom X)} (hS : IsDir S) {a₀ : Dom X} (ha₀ : a₀ ∈ S)
    (hc : IsCompact a₀.val) :
    Directed (· ⊇ ·) (cut S a₀) ∧ (∀ i, (cut S a₀ i).Nonempty) ∧ (∀ i, IsCompact (cut S a₀ i)) ∧
      (∀ i, IsClosed (cut S a₀ i)) ∧ ⋂ i, cut S a₀ i = inter S := by
  refine ⟨fun a b => ?_, fun a => ?_, fun a => hc.inter_left (isClosed_val _),
    fun a => (isClosed_val _).inter (isClosed_val _), ?_⟩
  · obtain ⟨c, hcS, hac, hbc⟩ := hS.2 a.val a.property b.val b.property
    exact ⟨⟨c, hcS⟩, inter_subset_inter_left _ hac, inter_subset_inter_left _ hbc⟩
  · obtain ⟨c, hcS, hac, hbc⟩ := hS.2 a.val a.property a₀ ha₀
    exact c.property.1.mono (subset_inter hac hbc)
  · ext x
    simp only [mem_iInter, cut, mem_inter, Subtype.forall]
    exact ⟨fun h a ha => (h a ha).1, fun h a ha => ⟨h a ha, h a₀ ha₀⟩⟩

/-- The intersection of a directed family is again an element of the domain. -/
theorem inter_mem {S : Set (Dom X)} (hS : IsDir S) :
    (inter S).Nonempty ∧ (IsCompact (inter S) ∨ inter S = univ) := by
  by_cases hall : ∀ a ∈ S, a.val = univ
  · have hu : inter S = univ := eq_univ_of_forall fun x =>
      mem_inter.2 fun a ha => by rw [hall a ha]; trivial
    obtain ⟨a, ha⟩ := hS.1
    refine ⟨hu ▸ ?_, Or.inr hu⟩
    obtain ⟨x, -⟩ := a.property.1
    exact ⟨x, trivial⟩
  · push Not at hall
    obtain ⟨a₀, ha₀, hne⟩ := hall
    have hc : IsCompact a₀.val := a₀.property.2.resolve_right hne
    obtain ⟨hd, hn, hcpt, hcl, heq⟩ := cut_props hS ha₀ hc
    have : Nonempty S := ⟨⟨a₀, ha₀⟩⟩
    refine ⟨heq ▸ IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ hd hn hcpt
      hcl, Or.inl ?_⟩
    rw [← heq]
    exact hc.of_isClosed_subset (isClosed_iInter hcl)
      (iInter_subset_of_subset ⟨a₀, ha₀⟩ inter_subset_right)

/-- The supremum of a directed family, its intersection. -/
def sSupDir {S : Set (Dom X)} (hS : IsDir S) : Dom X := ⟨inter S, inter_mem hS⟩

/-- The intersection of a directed family is its supremum. -/
theorem hasSup_sSupDir {S : Set (Dom X)} (hS : IsDir S) : HasSup S (sSupDir hS) :=
  hasSup_of_val_eq rfl

/-- The supremum of a directed family is its intersection. -/
theorem val_eq_inter_of_hasSup {S : Set (Dom X)} {s : Dom X} (hS : IsDir S) (hs : HasSup S s) :
    s.val = inter S := by
  rw [hs.unique (hasSup_sSupDir hS)]; rfl

/-- The domain is directed complete. -/
theorem dcpo : ∀ S : Set (Dom X), IsDir S → ∃ s, HasSup S s :=
  fun _ hS => ⟨_, hasSup_sSupDir hS⟩

/-- The domain is bounded complete: every bounded family has a supremum. -/
theorem boundedComplete [Nonempty X] :
    ∀ S : Set (Dom X), (∃ u : Dom X, ∀ a ∈ S, a ≤ u) → ∃ s, HasSup S s := by
  rintro S ⟨u, hu⟩
  have hne : (inter S).Nonempty := by
    by_cases hS : S = ∅
    · obtain ⟨x⟩ := ‹Nonempty X›
      exact ⟨x, mem_inter.2 fun a ha => absurd ha (hS ▸ notMem_empty a)⟩
    · obtain ⟨x, hx⟩ := u.property.1
      exact ⟨x, mem_inter.2 fun a ha => hu a ha hx⟩
  by_cases hc : ∃ a ∈ S, IsCompact a.val
  · obtain ⟨a, ha, hac⟩ := hc
    exact ⟨⟨inter S, hne, Or.inl (hac.of_isClosed_subset
      (isClosed_biInter fun b _ => isClosed_val b) (biInter_subset_of_mem ha))⟩,
      hasSup_of_val_eq rfl⟩
  · push Not at hc
    have hu : inter S = univ := eq_univ_of_forall fun x => mem_inter.2 fun a ha =>
      by rw [a.property.2.resolve_left (hc a ha)]; trivial
    exact ⟨⟨inter S, hne, Or.inr hu⟩, hasSup_of_val_eq rfl⟩

/-- An open element is compact. -/
theorem isCompactEl_of_isOpen {k : Dom X} (hk : IsOpen k.val) : IsCompactEl k := by
  intro S s hS hs (hks : s.val ⊆ k.val)
  rw [val_eq_inter_of_hasSup hS hs] at hks
  by_cases hall : ∀ a ∈ S, a.val = univ
  · obtain ⟨a, ha⟩ := hS.1
    refine ⟨a, ha, fun x _ => hks (mem_inter.2 fun b hb => ?_)⟩
    rw [hall b hb]; trivial
  · push Not at hall
    obtain ⟨a₀, ha₀, hne⟩ := hall
    have hc : IsCompact a₀.val := a₀.property.2.resolve_right hne
    obtain ⟨hd, -, hcpt, hcl, heq⟩ := cut_props hS ha₀ hc
    have : Nonempty S := ⟨⟨a₀, ha₀⟩⟩
    obtain ⟨⟨a, ha⟩, hak⟩ := exists_subset_nhds_of_isCompact' hd hcpt hcl
      (hk.mem_nhdsSet.2 (heq ▸ hks))
    obtain ⟨c, hcS, hac, hbc⟩ := hS.2 a ha a₀ ha₀
    exact ⟨c, hcS, (subset_inter hac hbc).trans hak⟩

/-- The intersection of two elements of the domain, when it is nonempty. -/
def inf2 (a b : Dom X) (h : (a.val ∩ b.val).Nonempty) : Dom X :=
  ⟨a.val ∩ b.val, h, by
    rcases a.property.2 with ha | ha
    · exact Or.inl (ha.inter_right (isClosed_val b))
    rcases b.property.2 with hb | hb
    · exact Or.inl (hb.inter_left (isClosed_val a))
    · exact Or.inr (by rw [ha, hb, univ_inter])⟩

/-- The open elements below `d` form a directed set. -/
theorem isDir_basic (d : Dom X) : IsDir {b : Dom X | IsOpen b.val ∧ b ≤ d} := by
  refine ⟨?_, fun a ha b hb => ?_⟩
  · obtain ⟨x, -⟩ := d.property.1
    exact ⟨⟨univ, ⟨x, trivial⟩, Or.inr rfl⟩, isOpen_univ, subset_univ _⟩
  · have hsub : d.val ⊆ a.val ∩ b.val := subset_inter ha.2 hb.2
    refine ⟨inf2 a b (d.property.1.mono hsub), ⟨ha.1.inter hb.1, hsub⟩,
      inter_subset_left, inter_subset_right⟩

section Sep

variable (hsep : ∀ K : Set X, IsCompact K → ∀ x ∉ K,
  ∃ V : Set X, IsCompact V ∧ IsOpen V ∧ K ⊆ V ∧ x ∉ V)
include hsep

omit [T2Space X] in
/-- Each element of the domain is the supremum of the open elements below it. -/
theorem hasSup_basic (d : Dom X) : HasSup {b : Dom X | IsOpen b.val ∧ b ≤ d} d := by
  refine ⟨fun b hb => hb.2, fun u hu x hx => ?_⟩
  by_contra hxd
  have hc : IsCompact d.val := d.property.2.resolve_right fun h => hxd (by rw [h]; trivial)
  obtain ⟨V, hVc, hVo, hdV, hxV⟩ := hsep d.val hc x hxd
  exact hxV (hu ⟨V, d.property.1.mono hdV, Or.inl hVc⟩ ⟨hVo, hdV⟩ hx)

/-- Under the separation hypothesis, a compact element is open. -/
theorem isOpen_of_isCompactEl {k : Dom X} (hk : IsCompactEl k) : IsOpen k.val := by
  obtain ⟨b, ⟨hbo, hbk⟩, hkb⟩ := hk _ k (isDir_basic k) (hasSup_basic hsep k) le_rfl
  rwa [le_antisymm hkb hbk]

/-- Under the separation hypothesis, the domain is algebraic: the compact elements below `d`
form a directed set with supremum `d`. -/
theorem algebraic (d : Dom X) : IsDir {k : Dom X | IsCompactEl k ∧ k ≤ d} ∧
    HasSup {k : Dom X | IsCompactEl k ∧ k ≤ d} d := by
  have heq : {k : Dom X | IsCompactEl k ∧ k ≤ d} = {b : Dom X | IsOpen b.val ∧ b ≤ d} :=
    ext fun k => ⟨fun h => ⟨isOpen_of_isCompactEl hsep h.1, h.2⟩,
      fun h => ⟨isCompactEl_of_isOpen h.1, h.2⟩⟩
  rw [heq]
  exact ⟨isDir_basic d, hasSup_basic hsep d⟩

end Sep

end TopologyByExample.OpenProblems.Solutions.TbeOp3854

end
end _Consolidated_016

-- Source: TbeOp3284.lean
section _Consolidated_017

/-!
# Two pseudocompact quasitopological groups with a non-pseudocompact product

Problem TBE-OP-3284 (Arhangel'skii–Hušek) asks whether the product of two pseudocompact
Tychonoff quasitopological groups is pseudocompact. The answer is no, in ZFC: this is Example 8 of

C. Hernández, M. Tkachenko, *Three examples of pseudocompact quasitopological groups*,
Topology Appl. 153 (2006) 3615–3620, doi:10.1016/j.topol.2006.03.023,

which answers in the negative Question 8 of A. V. Arhangel'skii, M. Hušek, *Extensions of
topological and semitopological groups and the product operation*, Comment. Math. Univ. Carolin.
42 (2001) 173–186. That question asks whether products of pseudocompact semitopological groups
are pseudocompact (all spaces Tychonoff); two quasitopological factors answer it.

## The construction

Take subspaces `X`, `Y` of `βℕ` containing `ℕ`, meeting only in `ℕ`, with `X^ℕ` and `Y^ℕ`
countably compact; take a Boolean group `G` and Korovin mappings `f_X : G → X`, `f_Y : G → Y`.
The two Korovin groups (`G` with the topologies induced by the orbit maps) are pseudocompact
Tychonoff quasitopological groups, and their product maps continuously onto `X × Y`, which is
not pseudocompact. This is the plan of Example 8.

## What follows the paper and what does not

* The overall plan and the final step (`KorovinOrbits/Product.lean`) follow Example 8.
* The pair `X`, `Y` (`KorovinOrbits/BetaAvoid.lean`, `KorovinOrbits/BetaPair.lean`) is built by
  an ultrafilter-limit variant of the paper's Lemma 4 and a single recursion of length `2 ^ 𝔠`
  in place of its Lemma 5; this arrangement is our own, not the paper's.
* Existence of Korovin mappings (`KorovinOrbits/KorovinExists.lean`) is Korovin's theorem, cited
  as Theorem 2 of the paper from A. V. Korovin, Comment. Math. Univ. Carolin. 33 (1992) 335–343.
  Korovin's paper was not read; the proof here is a reconstruction by transfinite recursion, for
  a group of cardinality `2 ^ 𝔠` instead of `𝔠`.
* Pseudocompactness of the Korovin groups (`KorovinOrbits/Feeble.lean`,
  `KorovinOrbits/Korovin.lean`) is proved directly through feeble compactness. The paper instead
  uses a Gleason-type factorization theorem (its Theorem 1, proved in M. G. Tkachenko, Comment.
  Math. Univ. Carolin. 22 (1981) 819–841, which was not read).

Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Cardinal Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3284

open TopologyByExample.OpenProblems.Solutions.KorovinOrbits TopologyByExample.OpenProblems

/-- The free Boolean group used for both factors. -/
abbrev Grp : Type := FreeBoolean (2 ^ 𝔠 : Cardinal.{0}).ord.ToType

/-- A Korovin group over a subspace of `βℕ` that contains `ℕ` and has a countably compact
countable power is a pseudocompact Tychonoff quasitopological group, and evaluation at the
identity maps it continuously onto the subspace. -/
theorem korovin_factor {Z : Set (Ultrafilter ℕ)} (hZ : range pure ⊆ Z)
    (hc : CountablyCompactSpace (ℕ → Z)) :
    ∃ f : Grp → Z, IsQuasitopologicalGroup (KorovinGroup f) ∧ T35Space (KorovinGroup f) ∧
      PseudocompactSpace (KorovinGroup f) ∧
      Continuous (fun a : KorovinGroup f ↦ f (KorovinGroup.toGroup f a)) ∧
      Function.Surjective f := by
  have : Nonempty Z := ⟨⟨pure 0, hZ ⟨0, rfl⟩⟩⟩
  have hcard : #Z ≤ 2 ^ 𝔠 := by
    calc #Z ≤ #(Ultrafilter ℕ) := mk_subtype_le _
      _ = 2 ^ 𝔠 := by rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]
  obtain ⟨f, hf⟩ := exists_isKorovin_freeBoolean hcard
  have hne : (⟨pure 0, hZ ⟨0, rfl⟩⟩ : Z) ≠ ⟨pure 1, hZ ⟨1, rfl⟩⟩ := fun h ↦
    absurd (Ultrafilter.pure_injective (congrArg Subtype.val h)) (by decide)
  have : T35Space (Grp → Z) :=
    (IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal).t35Space
  exact ⟨f, KorovinGroup.isQuasitopologicalGroup f FreeBoolean.mul_self,
    KorovinGroup.t35Space hf hne, KorovinGroup.pseudocompactSpace hf hc,
    KorovinGroup.continuous_eval f, KorovinGroup.surjective_of_isKorovin hf⟩

/-- **TBE-OP-3284 is answered negatively** (Hernández–Tkachenko, Example 8): there are two
pseudocompact Tychonoff quasitopological groups whose product is not pseudocompact. -/
theorem disproved :
    ¬ RecentProgress2.ArhangelskiiHusekProductPseudocompactQuasitopologicalGroups := by
  intro hP
  obtain ⟨X, Y, hX, hY, hXY, hcX, hcY⟩ := exists_pair_of_avoid exists_mapClusterPt_avoiding
  obtain ⟨fX, hqX, htX, hpX, hevX, hsX⟩ := korovin_factor hX hcX
  obtain ⟨fY, hqY, htY, hpY, hevY, hsY⟩ := korovin_factor hY hcY
  have hprod := hP (KorovinGroup fX) (KorovinGroup fY) hqX htX hpX hqY htY hpY
  refine not_pseudocompactSpace_prod hX hY hXY ?_
  exact PseudocompactSpace.of_surjective
    (f := fun z : KorovinGroup fX × KorovinGroup fY ↦
      (fX (KorovinGroup.toGroup fX z.1), fY (KorovinGroup.toGroup fY z.2)))
    ((hevX.comp continuous_fst).prodMk (hevY.comp continuous_snd))
    (fun w ↦ by
      obtain ⟨a, ha⟩ := hsX w.1
      obtain ⟨b, hb⟩ := hsY w.2
      exact ⟨((KorovinGroup.toGroup fX).symm a, (KorovinGroup.toGroup fY).symm b),
        Prod.ext (by simpa using ha) (by simpa using hb)⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp3284

end
end _Consolidated_017

-- Source: TbeOp0793.lean
section _Consolidated_018

/-!
# A separately continuous function on Baire × compact with no point of joint continuity

Problem TBE-OP-0793 (G. Godefroy, Problem 3.4 in M. Hušek and J. van Mill (eds.), *Recent
Progress in General Topology II*, 2002; originally M. Talagrand, 1985, Problème 3) asks whether
there are a nonempty Baire space `B`, a nonempty compact Hausdorff space `K` and a separately
continuous `f : B × K → ℝ` with no point of joint continuity. Talagrand asked whether every
separately continuous real function on the product of a Baire space and a compact space has a
point of joint continuity; an example as above is a negative answer to his question.

V. Mykhaylyuk and R. Pol (*On a problem of Talagrand concerning separately continuous
functions*, arXiv:1809.05799, v2 2019; published in J. Inst. Math. Jussieu 20 (2021)
1719–1728) construct such an example in ZFC (Theorem 1.2 and the remark after it), and this file
assembles a formalization of their example:

* the Kunen–van Mill–Mills space of nondecreasing maps `ω₂ → ω₁ + 1` is compact Hausdorff and
  covered by closed nowhere dense P-sets (`exists_compact_pSet_cover`);
* a Gleason cover of it, inside the Stone–Čech compactification of the underlying discrete set,
  is compact, Hausdorff, extremally disconnected (so totally disconnected, with the clopen
  separation property `HasFSep`), and is again covered by closed nowhere dense P-sets
  (`exists_fsep_cover`);
* on such a space `K`, the evaluation map on `C(K, {0, 1})`, topologized by agreement on closed
  nowhere dense P-sets, is separately continuous and has no point of joint continuity, and the
  function space is a Baire space (`godefroy_of_fsep`).

The Baire space of the example is moreover Hausdorff and zero-dimensional, hence completely
regular (`EvalSpace.t35Space`), so the example meets the standing convention of the source that
all spaces are completely regular, which the statement here does not impose on `B`.

The arXiv version (v2) of Mykhaylyuk–Pol was read in full. It proves more (no restriction of the
evaluation map to a non-meagre Borel set is continuous), which is not formalized; the absence of
points of joint continuity is proved here directly. The papers of Kunen, van Mill and Mills and
of Gleason were not read: the facts Mykhaylyuk and Pol cite from them are proved here by the
agents' own arguments, using Mathlib's projectivity of Stone–Čech compactifications and its
version of Gleason's minimal-subset lemma (see the imported files). Not claimed as new; not
checked by a human.

## Main results

* `godefroy_of_fsep`: a space `K` as above gives an example.
* `proved`: the statement of the problem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0793

open TopologyByExample.SpecialPoints TopologyByExample.OpenProblems.RecentProgress2 EvalSpace

/-- A nonempty compact Hausdorff totally disconnected space with `HasFSep` in which every point
lies in a closed nowhere dense P-set gives a nonempty Baire space, a nonempty compact Hausdorff
space and a separately continuous real function on their product with no point of joint
continuity. -/
theorem godefroy_of_fsep (K : Type) [TopologicalSpace K] [CompactSpace K] [T2Space K]
    [TotallyDisconnectedSpace K] [Nonempty K] (hsep : HasFSep K)
    (hK : ∀ x : K, ∃ A : Set K, IsClosed A ∧ IsNowhereDense A ∧ IsPSet A ∧ x ∈ A) :
    GodefroyBaireTimesCompactSeparatelyContinuousNoJointContinuity := by
  have hK' : ∀ x : K, ∃ A ∈ NDPSets K, x ∈ A := fun x => by
    obtain ⟨A, h1, h2, h3, h4⟩ := hK x
    exact ⟨A, ⟨h1, h2, h3⟩, h4⟩
  exact ⟨EvalSpace K, K, inferInstance, inferInstance, evalFun,
    ⟨ofMap (ContinuousMap.const K false)⟩, inferInstance, baireSpace hsep, inferInstance,
    inferInstance, continuous_evalFun_left, continuous_evalFun_right hK',
    not_continuousAt_evalFun⟩

/-- **TBE-OP-0793** holds: there are a nonempty Baire space, a nonempty compact Hausdorff space
and a separately continuous real function on their product with no point of joint continuity
(Mykhaylyuk–Pol), a negative answer to Talagrand's question. -/
theorem proved : GodefroyBaireTimesCompactSeparatelyContinuousNoJointContinuity := by
  obtain ⟨X, _, _, _, _, hX⟩ := exists_compact_pSet_cover
  obtain ⟨K, _, _, _, _, _, hsep, hK⟩ := exists_fsep_cover hX
  exact godefroy_of_fsep K hsep hK

end TopologyByExample.OpenProblems.Solutions.TbeOp0793

end
end _Consolidated_018

-- Source: TbeOp1000.lean
section _Consolidated_019

/-!
# TBE-OP-1000: `X` is a `QN`-space if and only if `C_p(X)` is an `α₁`-space

We prove `RecentProgress2.ScheepersQNSpaceImpliesCpAlpha1`: for every Tychonoff space `X`, the
space `X` is a `QN`-space (every sequence of continuous real functions converging pointwise to
`0` converges quasi-normally) if and only if `C_p(X)` is an `α₁`-space. The question is
recorded by D. Shakhmatov in *Recent Progress in General Topology II* (2002), Question 5.7.
The Tychonoff hypothesis is not used: the equivalence holds for every topological space.

*Source.* The result is Theorem 11 of L. Bukovský and J. Haleš, *QN-spaces, wQN-spaces and covering
properties*, Topology and its Applications 154 (2007), 848–858 (pp. 853–854), which proves it for
every topological space; the implication from `α₁` to `QN` is attributed there also to Scheepers.
The proofs formalized here are direct variants that differ in detail from that paper's: the
reference and the argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for
help on this problem, and checked by the agents and by Lean. In the formalization the agents
simplified both constructions: for `QN ⇒ α₁` the combined sequence is indexed directly by the
pairing function, taking the limit function itself at the unused indices, and for `α₁ ⇒ QN` the
control sequence is defined by a greatest-index function rather than by explicit blocks. Not claimed
as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1000

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.RecentProgress2

/-- For every Tychonoff space `X`, `X` is a `QN`-space iff `C_p(X)` is an `α₁`-space. -/
theorem proved : ScheepersQNSpaceImpliesCpAlpha1 := fun _ _ _ =>
  ⟨alpha1_of_qn, qn_of_alpha1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1000

end
end _Consolidated_019

-- Source: TbeOp1443.lean
section _Consolidated_020

/-!
# TBE-OP-1443: `C_k(ℚ)` is not stratifiable

Gruenhage asked whether the space `C_k(ℚ)` of continuous real functions on the rationals, with
the compact-open topology, is stratifiable (G. Gruenhage, *Metrizable spaces and generalizations*,
in *Recent Progress in General Topology II*, 2002, Section 5). The answer is no: P. J. Nyikos,
*Non-stratifiability of `C_k(X)` for a class of separable metrizable `X`*, Topology Appl. 154
(2007) 1489–1492, proves that `C_k(X)` is not stratifiable for every non-scattered
zero-dimensional separable metrizable `X` whose compact subsets are countable, and gives a direct
argument for `X = ℚ`. This file formalizes the case `X = ℚ`.

Nyikos's proof rests on a characterization of Gartside and Reznichenko (*Near metric properties of
function spaces*, Fund. Math. 164 (2000) 97–114, Lemma 29): for zero-dimensional separable
metrizable `X`, `C_k(X)` is stratifiable iff one can assign to each nonempty clopen `W` a compact
`F W ⊆ W` and to each nonempty compact `K` a compact `φ K` so that `F W` meets `φ K` whenever `W`
meets `K`. The formalization departs from the published arguments as follows.

* Only a weaker form of the forward direction is proved, directly from the stratification
  (`TbeOp1443.Reduction`): the assignment `F` carries an extra index `n : ℕ`, chosen per compact
  set `K`. The extra index is absorbed by a pigeonhole step, since the notion of a large family
  used below is preserved by countable partitions.
* A family of sets is *thin* (`IsThin`) when one countable ordinal kills all its members under
  the iterated derived sets of Cantor–Bendixson (`iteratedDerivedSet`); "large" in Nyikos's sense
  corresponds to "not thin". The existence of compact subsets of `ℚ` of every countable height is
  proved by induction (a point with a sequence of smaller sets accumulating at it), and the fact
  that a family of subsets of a countable compact set is thin by a Baire-category argument
  (`TbeOp1443.Rank`).
* In the direct construction for `ℚ` (`TbeOp1443.Construction`), each clopen set `B_n` is the set
  of rationals near an irrational point in the real closure of the union of the current family,
  minus the neighbourhoods `V_i` of the rationals chosen so far; such a point exists because
  otherwise the family would consist of subsets of a countable compact set. The neighbourhoods
  `V_i` are balls of irrational radius, so they are clopen. All sets live in the unit ball of `ℚ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1443

/-- The space `C(ℚ, ℝ)` of continuous real functions on the rationals, with the compact-open
topology, is not stratifiable (Nyikos). -/
theorem not_isStratifiableSpace : ¬ IsStratifiableSpace C(ℚ, ℝ) := by
  intro h
  classical
  obtain ⟨F, hF, hK⟩ := exists_assignment_of_isStratifiable h
  choose! n L hL hKL using hK
  set 𝒦₀ := {K : Set ℚ | IsCompact K ∧ K ⊆ Metric.ball 0 ((1 : ℚ) : ℝ)} with h𝒦₀
  obtain ⟨m, hm⟩ : ∃ m, ¬ IsThin {K ∈ 𝒦₀ | n K = m} := by
    by_contra! hall
    exact not_isThin_compacts_ball 0 1 one_pos
      ((isThin_iUnion hall).mono fun K hK ↦ mem_iUnion.2 ⟨n K, show K ∈ {K ∈ 𝒦₀ | n K = n K}
        from ⟨hK, rfl⟩⟩)
  obtain ⟨K, hK, W, hW, hWK, hdisj⟩ := not_hitting (F m) (fun W ↦ hF m W)
    (fun K ↦ if IsCompact K then L K else ∅)
    (fun K ↦ by split_ifs with h; exacts [hL K h, isCompact_empty]) _ hm
    (fun K hK ↦ by simpa only [Rat.cast_one] using hK.1.2)
  simp only [hK.1.1, ↓reduceIte] at hdisj
  exact hKL K hK.1.1 W hW hWK (hK.2 ▸ hdisj)

/-- Resolution of TBE-OP-1443: Gruenhage's question whether `C_k(ℚ)` is stratifiable has a
negative answer. -/
theorem disproved : ¬ RecentProgress2.GruenhageCkRationalsStratifiable :=
  not_isStratifiableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp1443

end
end _Consolidated_020

-- Source: TbeOp3091/Stages.lean
section _Consolidated_021

/-!
# Successive compatible distances with prescribed balls

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3091

open Set Filter Topology TopologicalSpace Function

noncomputable section

open Metric

variable {X : Type} [MetricSpace X]

/-- A pseudodistance continuous at the diagonal for the original neighborhoods. -/
structure Distance (X : Type) [TopologicalSpace X] where
  /-- Distance between two points. -/
  d : X → X → ℝ
  /-- The diagonal has distance zero. -/
  self : ∀ x, d x x = 0
  /-- Symmetry. -/
  symm : ∀ x y, d x y = d y x
  /-- Triangle inequality. -/
  triangle : ∀ x y z, d x z ≤ d x y + d y z
  /-- Small balls around a point are neighborhoods in the given topology. -/
  near : ∀ x ε, 0 < ε → ∀ᶠ y in 𝓝 x, d x y < ε

private def original (X : Type) [MetricSpace X] : Distance X where
  d := dist
  self := dist_self
  symm := dist_comm
  triangle := dist_triangle
  near x ε h := by
    filter_upwards [ball_mem_nhds x h] with y hy
    exact (dist_comm x y) ▸ mem_ball.mp hy

private theorem small_cover (D : Distance X) {r : ℝ} (hr : 0 < r) :
    ∃ C : ColoredCover X, ∀ i, ∀ x ∈ C.U i, ∀ y ∈ C.U i, D.d x y < r := by
  apply colored_cover_exists (fun U ↦ ∀ x ∈ U, ∀ y ∈ U, D.d x y < r)
    (fun sub h x hx y hy ↦ h x (sub hx) y (sub hy))
  intro z
  refine ⟨{x | D.d z x < r / 2}, D.near z _ (half_pos hr), ?_⟩
  intro x hx y hy
  change D.d z x < r / 2 at hx
  change D.d z y < r / 2 at hy
  have h := D.triangle x z y
  rw [D.symm x z] at h
  linarith

/-- Radius imposed at the indicated stage. -/
@[expose] def radius (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

/-- All stage radii are positive. -/
theorem radius_pos (n : ℕ) : 0 < radius n := by unfold radius; positivity

/-- Later corrections have strictly smaller amplitude. -/
theorem radius_succ (n : ℕ) : radius (n + 1) < radius n := by
  unfold radius
  apply one_div_lt_one_div_of_lt (by positivity)
  push_cast
  linarith

/-- The cover selected for a prescribed distance and stage. -/
def nextCover (D : Distance X) (n : ℕ) : ColoredCover X := (small_cover D (radius_pos n)).choose

private def augment (D : Distance X) (n : ℕ) : Distance X where
  d x y := max (D.d x y) (radius n * gauge (nextCover D n) x y)
  self x := by simp only [D.self, (gauge_spec _).2.1, mul_zero, max_self]
  symm x y := by rw [D.symm x y, (gauge_spec _).2.2.1 x y]
  triangle x y z := by
    let C := nextCover D n
    let r := radius n
    change max (D.d x z) (r * gauge C x z) ≤
      max (D.d x y) (r * gauge C x y) + max (D.d y z) (r * gauge C y z)
    refine max_le ((D.triangle x y z).trans (add_le_add (le_max_left ..) (le_max_left ..))) ?_
    have h := mul_le_mul_of_nonneg_left ((gauge_spec C).2.2.2.1 x y z) (radius_pos n).le
    rw [mul_add] at h
    exact h.trans (add_le_add (le_max_right ..) (le_max_right ..))
  near x ε he := by
    have hr := radius_pos n
    filter_upwards [D.near x ε he, (gauge_spec (nextCover D n)).2.2.2.2 x _ (div_pos he hr)]
      with y hy hg
    exact max_lt hy ((lt_div_iff₀' hr).mp hg)

/-- Finite-stage distances, starting with the original metric. -/
def stage (X : Type) [MetricSpace X] : ℕ → Distance X
  | 0 => original X
  | n + 1 => augment (stage X n) n

/-- The stage-zero distance is the original metric. -/
theorem zero_distance (x y : X) : (stage X 0).d x y = dist x y := by
  simp only [stage, original]

/-- A step superimposes a bounded family of distance coordinates by taking a maximum. -/
theorem succ_distance (n : ℕ) (x y : X) : (stage X (n + 1)).d x y =
    max ((stage X n).d x y) (radius n * gauge (nextCover (stage X n) n) x y) := by
  simp only [stage, augment]

/-- The new distance is strictly below the stage radius throughout its chosen open set. -/
theorem stage_ball (n : ℕ) (i : (nextCover (stage X n) n).I) (x : X) :
    (stage X (n + 1)).d ((nextCover (stage X n) n).center i) x < radius n ↔
      x ∈ (nextCover (stage X n) n).U i := by
  let C := nextCover (stage X n) n
  rw [succ_distance, max_lt_iff]
  have hh : radius n * gauge C (C.center i) x < radius n ↔ x ∈ C.U i := by
    convert (mul_lt_mul_iff_right₀ (radius_pos n)).trans (gauge_ball C i x) using 1
    simp only [mul_one]
  exact ⟨fun h ↦ hh.mp h.2, fun hx ↦ ⟨(small_cover (stage X n) (radius_pos n)).choose_spec
    i _ (C.center_mem i) x hx, hh.mpr hx⟩⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3091

end
end _Consolidated_021

-- Source: TbeOp3854.lean
section _Consolidated_022

/-!
# TBE-OP-3854

The domain `Dom Burke` of nonempty compact subsets (and the whole space) of the variant of Burke's
space, ordered by reverse inclusion, is a Scott domain whose maximal elements (the singletons)
form a `G_δ` set in the Scott topology, but which carries no measurement with kernel the maximal
elements. This answers the question of Martin, Mislove and Reed, with measurements in Martin's
sense (see the last section).

The `G_δ` property: the maximal elements are the intersection over `n` of the Scott open sets of
elements contained in some `{inr r}` or some basic neighbourhood `bnbd A (1 / (n + 1))`.

No measurement: from a measurement `μ`, each `inr r` gets a radius `ε r > 0` such that elements
containing `inr r` of measure below `ε r` are `{inr r}`. Some infinite bounded set of reals has
radii bounded below by `1 / (n + 1)`; it contains an admissible set, which meets some member `A`
of the family infinitely. A compact element containing `inl A` of measure below `1 / (n + 1)`
is open, hence contains some such `inr r`, and must then be `{inr r}`: a contradiction.

## Source and provenance

The answer, and the idea of the example, are those of H. Bennett and D. Lutzer, *Measurements
and `G_δ`-subsets of domains*, Canad. Math. Bull. 54 (2011), 193–206,
doi:10.4153/CMB-2010-104-3, Example 4.2 (pp. 199–200), which uses a space of D. K. Burke and the
domain of its nonempty compact subsets; the paper was read in full. The question is the one of
Martin, Mislove and Reed as quoted on p. 194 of that paper (the chapter of *Recent Progress in
General Topology II* where it was posed, Burke's paper and Martin's papers were not consulted).
Departures, which are the agents' own: the space is a variant (admissible sets of reals
converging to an outside point, instead of subsets of the Cantor set with a unique cluster
point); the least element of the domain is the whole space, so the domain is bounded complete as
the statement requires (the paper notes, §2, that a least element may be adjoined without
changing the maximal elements); and the non-existence of a measurement is proved directly here
rather than through the paper's Lemma 4.1 and Burke's proof that his space is not developable,
neither of which is used.

On the notion of measurement. The statement uses K. Martin's definition: a Scott-continuous map
to `[0, ∞)` with the reverse order, vanishing exactly on the maximal elements, such that for each
maximal `d` and each Scott open `U ∋ d` some `ε > 0` has every `a ≤ d` with `μ a < ε` in `U`.
Bennett and Lutzer state a different second clause, which they attribute to the source of the
question: if `μ x = 0` and `(p n)` is a sequence of elements way below `x` with `μ (p n) → 0`,
then the `p n` form a directed set with supremum `x`. The two clauses differ, and neither is
used here as implying the other. Only the statement with Martin's clause is proved here. The
same construction also defeats the other clause: in the argument below, the radius at an
isolated point `inr r` comes from Martin's clause, and it comes equally from the sequence clause,
because every element below the compact element `{inr r}` is way below it; this remark is not
formalized. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3854

/-- The Scott open set `O n` whose intersection over `n` is the set of maximal elements. -/
def scottO (n : ℕ) : Set (Dom Burke) :=
  (⋃ r : ℝ, {d | single (Sum.inr r) ≤ d}) ∪
    ⋃ A : Idx, {d | ofCompact (bnbd A (1 / (n + 1))) ⟨Sum.inl A, mem_insert _ _⟩
      (isCompact_bnbd A _) ≤ d}

/-- Each `scottO n` is Scott open. -/
theorem isScottOpen_scottO (n : ℕ) : @IsOpen (Dom Burke) (scottTop (Dom Burke)) (scottO n) := by
  let := scottTop (Dom Burke)
  refine (isOpen_iUnion fun r => ?_).union (isOpen_iUnion fun A => ?_)
  · refine isScottOpen_Ici (isCompactEl_of_isOpen ?_)
    exact isOpen_iff.2 fun A hA => absurd hA (by simp [single])
  · exact isScottOpen_Ici (isCompactEl_of_isOpen (isOpen_bnbd A Nat.one_div_pos_of_nat))

/-- If an element lies in every basic neighbourhood `bnbd A (1 / (n + 1))` for some `A`
depending on `n`, it is a subsingleton. -/
theorem subsingleton_of_forall_bnbd {K : Set Burke}
    (h : ∀ n : ℕ, ∃ A : Idx, K ⊆ bnbd A (1 / (n + 1))) : K.Subsingleton := by
  choose B hB using h
  -- `inl A` and `inr r` cannot both lie in `K`.
  have mixed : ∀ (A : Idx) (r : ℝ), Sum.inl A ∈ K → Sum.inr r ∈ K → False := by
    intro A r hA hr
    have hBA : ∀ n, B n = A := fun n => (inl_mem_bnbd_iff.1 (hB n hA)).symm
    have hrA : r ∈ A.val := by simpa only [hBA 0] using (inr_mem_bnbd (hB 0 hr)).1
    have hr : r = lim A := by
      refine eq_of_forall_dist_le fun ε hε => ?_
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
      have := (inr_mem_bnbd (hB n hr)).2
      rw [hBA n] at this
      linarith
    exact lim_not_mem A (hr ▸ hrA)
  intro x hx y hy
  rcases x with A | r <;> rcases y with A' | r'
  · have h1 := inl_mem_bnbd_iff.1 (hB 0 hx)
    have h2 := inl_mem_bnbd_iff.1 (hB 0 hy)
    rw [h1, h2]
  · exact (mixed A r' hx hy).elim
  · exact (mixed A' r hy hx).elim
  · congr 1
    refine eq_of_forall_dist_le fun ε hε => ?_
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
    have h1 := (inr_mem_bnbd (hB n hx)).2
    have h2 := (inr_mem_bnbd (hB n hy)).2
    have := dist_triangle_right r r' (lim (B n))
    linarith

/-- The maximal elements are the intersection of the sets `scottO n`. -/
theorem maxD_eq_iInter_scottO : maxD (Dom Burke) = ⋂ n, scottO n := by
  ext d
  rw [mem_maxD_iff, mem_iInter]
  constructor
  · intro hd n
    obtain ⟨x, hx⟩ := d.property.1
    have hdx : d.val = {x} := hd.eq_singleton_of_mem hx
    rcases x with A | r
    · refine Or.inr (mem_iUnion.2 ⟨A, ?_⟩)
      change d.val ⊆ bnbd A _
      rw [hdx]
      exact singleton_subset_iff.2 (mem_insert _ _)
    · refine Or.inl (mem_iUnion.2 ⟨r, ?_⟩)
      change d.val ⊆ {Sum.inr r}
      rw [hdx]
  · intro hd
    by_cases hsing : ∃ r : ℝ, d.val ⊆ {Sum.inr r}
    · obtain ⟨r, hr⟩ := hsing
      exact subsingleton_singleton.anti hr
    · push Not at hsing
      refine subsingleton_of_forall_bnbd fun n => ?_
      rcases hd n with h | h
      · obtain ⟨r, hr⟩ := mem_iUnion.1 h
        exact (hsing r hr).elim
      · obtain ⟨A, hA⟩ := mem_iUnion.1 h
        exact ⟨A, hA⟩

/-- The maximal elements of the domain of compact subsets of Burke's space form a `G_δ` set in
the Scott topology. -/
theorem isGδ_maxD : @IsGδ (Dom Burke) (scottTop (Dom Burke)) (maxD (Dom Burke)) := by
  let := scottTop (Dom Burke)
  rw [maxD_eq_iInter_scottO]
  exact IsGδ.iInter_of_isOpen isScottOpen_scottO

/-- There is no measurement on the domain whose kernel is the set of maximal elements. -/
theorem not_exists_maxMeasurement : ¬ ∃ μ : Dom Burke → ℝ, IsMaxMeasurement μ := by
  rintro ⟨μ, -, -, hcont, hker, hmeas⟩
  have hsep : ∀ K : Set Burke, IsCompact K → ∀ x ∉ K,
      ∃ V : Set Burke, IsCompact V ∧ IsOpen V ∧ K ⊆ V ∧ x ∉ V :=
    fun _ hK _ hx => exists_compact_open_sep hK hx
  have hinr : ∀ r : ℝ, IsOpen ({Sum.inr r} : Set Burke) :=
    fun r => isOpen_iff.2 fun A hA => absurd hA (by simp)
  -- (a) small compact elements below each singleton
  have ha : ∀ (x : Burke) (ε : ℝ), 0 < ε →
      ∃ k : Dom Burke, IsCompactEl k ∧ x ∈ k.val ∧ μ k < ε := by
    intro x ε hε
    obtain ⟨hdir, hsup⟩ := algebraic hsep (single x)
    obtain ⟨k, ⟨hk, hkx⟩, hμ⟩ := hcont _ _ hdir hsup ε hε
    rw [(hker _).2 (single_mem_maxD x), zero_add] at hμ
    exact ⟨k, hk, hkx rfl, hμ⟩
  -- (b) the radius at each isolated point
  have hb : ∀ r : ℝ, ∃ ε : ℝ, 0 < ε ∧ ∀ a : Dom Burke, Sum.inr r ∈ a.val → μ a < ε →
      a.val ⊆ {Sum.inr r} := by
    intro r
    obtain ⟨ε, hε, h⟩ := hmeas _ (single_mem_maxD (Sum.inr r)) {d | single (Sum.inr r) ≤ d}
      (isScottOpen_Ici (isCompactEl_of_isOpen (hinr r)))
      (show single (Sum.inr r) ≤ single (Sum.inr r) from le_rfl)
    exact ⟨ε, hε, fun a hra hμ => h a (singleton_subset_iff.2 hra) hμ⟩
  choose ε hε hεU using hb
  -- (c) an infinite bounded set of reals with radii bounded below
  let Z : ℕ × ℕ → Set ℝ := fun p => {r ∈ Icc (-(p.2 : ℝ)) p.2 | 1 / (p.1 + 1 : ℝ) < ε r}
  have hZ : ∃ p, (Z p).Infinite := by
    by_contra! hfin
    refine Cardinal.not_countable_real ((countable_iUnion fun p => (hfin p).countable).mono ?_)
    intro r _
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (hε r)
    obtain ⟨m, hm⟩ := exists_nat_ge |r|
    exact mem_iUnion.2 ⟨(n, m), ⟨abs_le.1 hm, hn⟩⟩
  obtain ⟨⟨n, m⟩, hinf⟩ := hZ
  -- (d) an admissible subset
  obtain ⟨B, hBZ, hB⟩ := exists_admissible_subset hinf
    (isBounded_Icc (-(m : ℝ)) m |>.subset fun _ h => h.1)
  -- (e) the contradiction
  obtain ⟨A, hA, hAB⟩ := fam_maximal B hB
  let A' : Idx := ⟨A, hA⟩
  obtain ⟨k, hk, hAk, hμk⟩ := ha (Sum.inl A') (1 / (n + 1)) Nat.one_div_pos_of_nat
  have hfin := finite_of_isOpen (isOpen_of_isCompactEl hsep hk) hAk
  obtain ⟨r, ⟨hrA, hrB⟩, hrk⟩ := (hAB.sdiff hfin).nonempty
  have hrk' : Sum.inr r ∈ k.val := by
    by_contra h
    exact hrk ⟨hrA, h⟩
  have hsub := hεU r k hrk' (hμk.trans (hBZ hrB).2)
  simpa only [mem_singleton_iff, reduceCtorEq] using hsub hAk

/-- TBE-OP-3854 (Martin–Mislove–Reed): there is a Scott domain whose maximal elements form a
`G_δ` set in the Scott topology but which has no measurement (in Martin's sense) with kernel the
maximal elements. -/
theorem proved : RecentProgress2.MartinReedScottDomainGDeltaMaximalNoMeasurement :=
  of_structured (Dom Burke) dcpo boundedComplete
    (algebraic fun _ hK _ hx => exists_compact_open_sep hK hx) isGδ_maxD
    not_exists_maxMeasurement

end TopologyByExample.OpenProblems.Solutions.TbeOp3854

end
end _Consolidated_022

-- Source: TbeOp1672.lean
section _Consolidated_023

/-!
# An open map from a Peano continuum onto the interval without a section

Problem TBE-OP-1672 (E. V. Shchepin, recorded by D. Repovš and P. V. Semenov in *Recent
Progress in General Topology II*, Ch. 16, Problem 5.12) asks whether every open mapping of a
locally connected continuum onto an arc has a continuous section. The answer is no, already for
Peano continua. The space is a compact subset of the cylinder `[0, 1] × ℝ/ℤ`: the bottom circle
together with, in the `n`-th strip between heights `1/(n + 2)` and `1/(n + 1)`, `n + 1` narrow
closed panels each of which turns through the angle `2/(n + 1)` as the height crosses the strip.
Each seam circle is covered by the ends of the panels, and the panels shrink towards the bottom
circle, so the space is a Peano continuum and the height projection is an open surjection onto
`[0, 1]`. A section would have to follow one panel through each strip, and a lift of its angle
to `ℝ` would then increase by at least `1/(n + 1)` across the `n`-th strip; the harmonic series
diverges, so no continuous section exists.

For the question as printed the answer is elementary. The question is stated among problems
related to the bundle problem; no condition on the fibres appears in the printed wording, and
the fibres here are finite unions of arcs and circles.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1672

/-- The height projection of the winding space refutes Shchepin's section assertion. -/
theorem disproved :
    ¬ RecentProgress2.ShchepinOpenMapLocallyConnectedContinuumOntoArcHasSection := by
  let f (p : spaceSet) : I := p.val.1
  have hf : Continuous f := continuous_fst.comp continuous_subtypeVal
  have : ConnectedSpace spaceSet := isConnected_iff_connectedSpace.mp connected_spaceSet
  have : CompactSpace spaceSet := isCompact_iff_compactSpace.mp compact_spaceSet
  have : LocallyConnectedSpace spaceSet := by
    apply locallyConnectedSpace_iff_connected_subsets.mpr
    intro p U hU
    rcases eq_or_lt_of_le p.val.1.property.1 with h | h
    · exact bottom_nhds p (Subtype.ext h.symm) U hU
    · exact positive_connected_nhds p h U hU
  have h₀ : (0 : I) ∈ range f := ⟨⟨(0, 0), Or.inl rfl⟩, rfl⟩
  obtain ⟨i, z, hz⟩ := seam_coverage 0 0 (Or.inl rfl) 0
  have h₁ : (1 : I) ∈ range f :=
    ⟨⟨point 0 i (0, z), panel_subset 0 i (mem_range_self _)⟩, seam_zero⟩
  have hsurj : Function.Surjective f := fun x ↦
    (isConnected_range hf).isPreconnected.Icc_subset h₀ h₁ ⟨bot_le, le_top⟩
  have : Nontrivial spaceSet := hsurj.nontrivial
  intro hall
  obtain ⟨s, hs, hsec⟩ := hall spaceSet f
    ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩, inferInstance⟩
    hf isOpenMap_height_projection hsurj
  apply no_section (fun t ↦ (s t).val.2) (continuous_snd.comp (continuous_subtypeVal.comp hs))
  intro n v hv hv'
  apply interior_angle hv hv'
  have he : (s (height n v)).val.1 = height n v := hsec _
  have hp : ((s (height n v)).val.1, (s (height n v)).val.2) ∈ spaceSet := (s _).property
  rwa [he] at hp

end TopologyByExample.OpenProblems.Solutions.TbeOp1672

end
end _Consolidated_023

-- Source: TbeOp3091/Limit.lean
section _Consolidated_024

/-!
# Uniformly small later corrections preserve the prescribed open balls

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3091

open Set Filter Topology TopologicalSpace Function

noncomputable section

open Metric

variable {X : Type} [MetricSpace X]

private theorem stage_mono (x y : X) : Monotone fun n ↦ (stage X n).d x y :=
  monotone_nat_of_le_succ fun n ↦ by rw [succ_distance]; exact le_max_left ..

private theorem tail_bound (n m : ℕ) (x y : X) :
    (stage X m).d x y ≤ max ((stage X n).d x y) (radius n) := by
  rcases le_total m n with h | h
  · exact ((stage_mono x y) h).trans (le_max_left ..)
  induction m, h using Nat.le_induction with
  | base => exact le_max_left ..
  | succ j hj ih =>
    rw [succ_distance]
    apply max_le ih
    have hr := (antitone_nat_of_succ_le (fun k ↦ (radius_succ k).le)) hj
    apply le_trans _ (le_max_right ..)
    exact (mul_le_of_le_one_right (radius_pos j).le ((gauge_spec _).1 x y).2).trans hr

/-- The supremum of the finite-stage distances. -/
def finalDist (x y : X) : ℝ := ⨆ n, (stage X n).d x y

private theorem stage_le (n : ℕ) (x y : X) : (stage X n).d x y ≤ finalDist x y :=
  le_ciSup (f := fun m ↦ (stage X m).d x y)
    ⟨_, by rintro _ ⟨j, rfl⟩; exact tail_bound 0 j x y⟩ n

private theorem final_upper (n : ℕ) (x y : X) :
    finalDist x y ≤ max ((stage X n).d x y) (radius n) := ciSup_le (fun m ↦ tail_bound n m x y)

private theorem original_le (x y : X) : dist x y ≤ finalDist x y := by
  simpa only [zero_distance] using stage_le 0 x y

private theorem final_near (x : X) (ε : ℝ) (he : 0 < ε) :
    ∀ᶠ y in 𝓝 x, finalDist x y < ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt he
  filter_upwards [(stage X n).near x ε he] with y hy
  exact (final_upper n x y).trans_lt (max_lt hy hn)

/-- A metric with the original topology obtained by taking the supremum of the stages. -/
@[instance_reducible] def finalMetric (X : Type) [MetricSpace X] : MetricSpace X := by
  refine MetricSpace.ofDistTopology finalDist (fun x ↦ ?_) (fun x y ↦ ?_) (fun x y z ↦ ?_)
    (fun S ↦ ?_) (fun x y he ↦ ?_)
  · simp only [finalDist, (stage X _).self, ciSup_const]
  · simp only [finalDist, (stage X _).symm x y]
  · exact ciSup_le fun n ↦ ((stage X n).triangle x y z).trans
      (add_le_add (stage_le n x y) (stage_le n y z))
  · constructor
    · intro h x hx
      obtain ⟨r, hr, hs⟩ := Metric.isOpen_iff.mp h x hx
      exact ⟨r, hr, fun y hy ↦ hs (mem_ball.mpr
        ((dist_comm y x) ▸ (original_le x y).trans_lt hy))⟩
    · intro h
      apply isOpen_iff_mem_nhds.mpr
      intro x hx
      obtain ⟨r, hr, hs⟩ := h x hx
      exact mem_of_superset (final_near x r hr) fun y hy ↦ hs y hy
  · exact dist_eq_zero.mp (le_antisymm ((original_le x y).trans he.le) dist_nonneg)

/-- The constructed metric retains the topology and has the prescribed distances. -/
theorem final_spec :
    (finalMetric X).toUniformSpace.toTopologicalSpace = (inferInstance : TopologicalSpace X) ∧
    ∀ x y : X, @dist X (finalMetric X).toDist x y = finalDist x y := by
  unfold finalMetric
  exact ⟨rfl, fun _ _ ↦ rfl⟩

/-- The final open ball at the chosen radius agrees with the stage cover member. -/
theorem exact_ball (n : ℕ) (i : (nextCover (stage X n) n).I) (x : X) :
    finalDist ((nextCover (stage X n) n).center i) x < radius n ↔
      x ∈ (nextCover (stage X n) n).U i := by
  constructor
  · intro h
    exact (stage_ball n i x).mp ((stage_le (n + 1) _ _).trans_lt h)
  · intro h
    exact (final_upper (n + 1) _ _).trans_lt (max_lt ((stage_ball n i x).mpr h) (radius_succ n))

/-- Members at arbitrarily fine stages form a neighborhood basis in the original metric. -/
theorem cover_basis {x : X} {U : Set X} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ n, ∃ i : (nextCover (stage X n) n).I, x ∈ (nextCover (stage X n) n).U i ∧
      (nextCover (stage X n) n).U i ⊆ U := by
  obtain ⟨r, hr, hs⟩ := Metric.isOpen_iff.mp ho x hx
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hr)
  let C := nextCover (stage X n) n
  obtain ⟨i, hi⟩ := C.covers x
  refine ⟨n, i, hi, fun y hy ↦ hs (mem_ball.mpr ?_)⟩
  have h (z : X) (hz : z ∈ C.U i) :=
    (original_le (C.center i) z).trans_lt ((exact_ball n i z).mpr hz)
  have hx' := h x hi
  have hy' := h y hy
  rw [dist_comm (C.center i) y] at hy'
  change radius n < r / 2 at hn
  linarith [dist_triangle y (C.center i) x]

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3091

end
end _Consolidated_024

-- Source: TbeOp3190.lean
section _Consolidated_025

/-!
# TBE-OP-3190: a subspace of the line whose `C_p` has no `σ`-compact condensation

We prove `RecentProgress2.MarciszewskiZfcRealSubspaceCpNoSigmaCompactCondensation`: there is
`X ⊆ ℝ` such that `C_p(X)` admits no continuous bijection onto a Hausdorff `σ`-compact space.
This is Theorem 3.1 of M. Krupski, *A note on condensations of function spaces onto `σ`-compact
and analytic spaces*, Proc. Amer. Math. Soc. 143 (2015) (arXiv:1312.6081), which modifies a
construction of W. Marciszewski (Proc. Amer. Math. Soc. 131 (2003)), carried out there under the
assumption `𝔡 = 𝔠`, so that it works in ZFC.

The proof follows Krupski's diagonal construction: a set `K ⊇ ℚ` meeting every compact set of
size continuum, with complement of size continuum, is enlarged by continuum many points chosen by
transfinite recursion, each stage defeating one candidate condensation
(`Construction.lean`, `Stage.lean`); every condensation yields such a candidate
(`Reduction.lean`). The formalization departs from the paper in these respects:

* Candidates are *codes* (`Code.lean`): a sequence `d` of reals, countably
  many open subsets `W k` of `ℝ^ℕ`, and a Borel subset `S` of the Cantor space, with the encoding
  `z ↦ (z ∈ W k)ₖ` playing the role of the paper's Borel maps on analytic subsets of `ℝ^D`.
* The reduction from a condensation to a code does not pass through a coarser second-countable
  target, the paper's Borel injection of a countable union of metrizable compacta onto a
  `σ`-compact metrizable space, or Kuratowski's extension theorem for Borel maps. Instead the
  target is encoded into the Cantor space by a countable separating family of open sets; its
  compact subsets are second countable, so the Lusin–Souslin theorem shows that the image is
  Borel. The factorization through countably many coordinates uses an explicit countable network
  of `C_p(X)`.
* For the case where the new point must create a trace that does not extend, which the paper
  takes from a proposition of Marciszewski, the function `t ↦ 1 / (t - x)` is used.
* The `G_δ` extension of continuous functions uses the zero-oscillation extension lemma
  `TbeOp4000.extend_dense_to_gdelta`.
* Only the Hausdorff `σ`-compact part of the theorem is formalized, not the part about analytic
  Tychonoff targets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3190

/-- Krupski's theorem: there is `X ⊆ ℝ` such that `C_p(X)` admits no continuous bijection onto a
Hausdorff `σ`-compact space. -/
theorem proved : RecentProgress2.MarciszewskiZfcRealSubspaceCpNoSigmaCompactCondensation := by
  obtain ⟨X, hQX, hX⟩ := exists_space
  refine ⟨X, fun Y _ f hT2 hσ hf hb ↦ ?_⟩
  obtain ⟨c, hdX, hQd, hgood⟩ := exists_good_code hQX hf hb
  exact hX c hdX hQd hgood

end TopologyByExample.OpenProblems.Solutions.TbeOp3190

end
end _Consolidated_025

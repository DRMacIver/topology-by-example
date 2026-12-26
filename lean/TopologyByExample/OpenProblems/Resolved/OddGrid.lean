/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Tactic

/-!
# A set of small relative dimension in the cube of dimension five

For a natural number `i` let `skeleton i` be the set of the points of the cube `[0, 1]⁵` with at
least three coordinates which are odd multiples of `2⁻ⁱ`. These sets are closed and pairwise
disjoint. Every finite open cover of the cube has a finite open refinement of order at most three
which covers the complement of the union of these sets; that is, the relative dimension `dim*` of
this complement is at most two. For the refinement one takes `i` large and sorts the points outside
`skeleton i` by the set of the (at most two) coordinates which are closest to odd multiples of
`2⁻ⁱ`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.StarProduct

open QagtPartQ1

/-- A function of period `2⁻ⁱ · 2` which vanishes exactly at the odd multiples of `2⁻ⁱ`. -/
noncomputable def gap (i : ℕ) (s : ℝ) : ℝ := |Real.cos (2 ^ i * s * Real.pi / 2)|

theorem continuous_gap (i : ℕ) : Continuous (gap i) := by
  unfold gap
  fun_prop

theorem gap_nonneg (i : ℕ) (s : ℝ) : 0 ≤ gap i s := abs_nonneg _

theorem gap_eq_zero {i : ℕ} {s : ℝ} : gap i s = 0 ↔ ∃ k : ℤ, 2 ^ i * s = 2 * k + 1 := by
  have hp := Real.pi_pos
  rw [gap, abs_eq_zero, Real.cos_eq_zero_iff]
  refine exists_congr fun k ↦ ⟨fun h ↦ ?_, fun h ↦ by rw [h]⟩
  field_simp at h
  linarith

/-- A number is an odd multiple of `2⁻ⁱ` for at most one `i`. -/
theorem gap_ne_zero_of_lt {i j : ℕ} (hij : i < j) {s : ℝ} (h : gap i s = 0) : gap j s ≠ 0 := by
  intro h'
  obtain ⟨k, hk⟩ := gap_eq_zero.1 h
  obtain ⟨l, hl⟩ := gap_eq_zero.1 h'
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hij
  have h1 : (2 : ℝ) * (2 ^ d * (2 * k + 1)) = 2 * l + 1 := by
    rw [← hk, ← hl]
    ring
  have h2 : (2 : ℤ) * (2 ^ d * (2 * k + 1)) = 2 * l + 1 := by exact_mod_cast h1
  omega

/-- The cube of dimension five. -/
abbrev Cube : Type := Fin 5 → unitInterval

/-- The points of the cube with at least three coordinates which are odd multiples of `2⁻ⁱ`. -/
def skeleton (i : ℕ) : Set Cube :=
  ⋃ K ∈ {K : Finset (Fin 5) | 3 ≤ K.card}, ⋂ k ∈ K, {x | gap i (x k) = 0}

theorem continuous_gap_coord (i : ℕ) (k : Fin 5) : Continuous fun x : Cube ↦ gap i (x k) :=
  (continuous_gap i).comp (continuous_subtypeVal.comp (continuous_apply k))

theorem isClosed_skeleton (i : ℕ) : IsClosed (skeleton i) :=
  (toFinite _).isClosed_biUnion fun _ _ ↦ isClosed_biInter fun k _ ↦
    isClosed_eq (continuous_gap_coord i k) continuous_const

theorem mem_skeleton {i : ℕ} {x : Cube} (K : Finset (Fin 5)) (hK : 3 ≤ K.card)
    (h : ∀ k ∈ K, gap i (x k) = 0) : x ∈ skeleton i :=
  mem_iUnion₂.2 ⟨K, hK, mem_iInter₂.2 h⟩

theorem disjoint_skeleton_of_lt {i j : ℕ} (hij : i < j) : Disjoint (skeleton i) (skeleton j) := by
  refine disjoint_left.2 fun x hi hj ↦ ?_
  obtain ⟨K, hK, hKx⟩ := mem_iUnion₂.1 hi
  obtain ⟨L, hL, hLx⟩ := mem_iUnion₂.1 hj
  have hK' : 3 ≤ K.card := hK
  have hL' : 3 ≤ L.card := hL
  have hKL : ¬ Disjoint K L := fun hd ↦ by
    have := Finset.card_union_of_disjoint hd
    have h5 := Finset.card_le_univ (K ∪ L)
    rw [Fintype.card_fin] at h5
    omega
  obtain ⟨k, hkK, hkL⟩ := Finset.not_disjoint_iff.1 hKL
  exact gap_ne_zero_of_lt hij (mem_iInter₂.1 hKx k hkK) (mem_iInter₂.1 hLx k hkL)

theorem pairwise_disjoint_skeleton : Pairwise (Function.onFun Disjoint skeleton) := by
  intro i j hij
  rcases lt_or_gt_of_ne hij with h | h
  · exact disjoint_skeleton_of_lt h
  · exact (disjoint_skeleton_of_lt h).symm

/-- The complement of the union of the sets `skeleton i`. -/
def thin : Set Cube := (⋃ i, skeleton i)ᶜ

/-- The indices of the refinement: a set of at most two coordinates and a cell for each
coordinate. -/
abbrev Cell (i : ℕ) : Type := {K : Finset (Fin 5) // K.card ≤ 2} × (Fin 5 → Fin (2 ^ i + 1))

/-- The points for which the coordinates in `K` are closer to the odd multiples of `2⁻ⁱ` than the
other ones, and every coordinate lies in the prescribed cell. -/
def patch (i : ℕ) (c : Cell i) : Set Cube :=
  {x | (∀ k ∈ c.1.val, ∀ l ∉ c.1.val, gap i (x k) < gap i (x l)) ∧
    ∀ k, |2 ^ i * (x k : ℝ) - (2 * (c.2 k : ℕ) + if k ∈ c.1.val then 1 else 0)| < 1}

theorem isOpen_patch (i : ℕ) (c : Cell i) : IsOpen (patch i c) := by
  have h1 : IsOpen {x : Cube | ∀ k ∈ c.1.val, ∀ l ∉ c.1.val, gap i (x k) < gap i (x l)} := by
    simp only [ofPred_forall]
    exact isOpen_iInter_of_finite fun k ↦ isOpen_iInter_of_finite fun _ ↦
      isOpen_iInter_of_finite fun l ↦ isOpen_iInter_of_finite fun _ ↦
        isOpen_lt (continuous_gap_coord i k) (continuous_gap_coord i l)
  have h2 : IsOpen {x : Cube | ∀ k,
      |2 ^ i * (x k : ℝ) - (2 * (c.2 k : ℕ) + if k ∈ c.1.val then 1 else 0)| < 1} := by
    simp only [ofPred_forall]
    exact isOpen_iInter_of_finite fun k ↦ isOpen_lt (by fun_prop) continuous_const
  exact h1.inter h2

/-- Two points of one patch are close. -/
theorem abs_sub_lt_of_mem_patch {i : ℕ} {c : Cell i} {x y : Cube} (hx : x ∈ patch i c)
    (hy : y ∈ patch i c) (k : Fin 5) : |(x k : ℝ) - y k| < 2 / 2 ^ i := by
  rw [lt_div_iff₀ (by positivity)]
  have h1 := abs_lt.1 (hx.2 k)
  have h2 := abs_lt.1 (hy.2 k)
  rw [← abs_of_pos (show (0 : ℝ) < 2 ^ i by positivity), ← abs_mul, abs_lt]
  constructor <;> linarith

/-- Outside `skeleton i` the patches cover the cube. -/
theorem exists_mem_patch {i : ℕ} {x : Cube} (hx : x ∉ skeleton i) : ∃ c, x ∈ patch i c := by
  classical
  let K : Finset (Fin 5) := Finset.univ.filter fun k ↦ gap i (x k) = 0
  have hK : ∀ k, k ∈ K ↔ gap i (x k) = 0 := fun k ↦ by simp [K]
  have hKc : K.card ≤ 2 := by
    by_contra! h
    exact hx (mem_skeleton K h fun k hk ↦ (hK k).1 hk)
  have hcell : ∀ k, ∃ m : Fin (2 ^ i + 1),
      |2 ^ i * (x k : ℝ) - (2 * (m : ℕ) + if k ∈ K then 1 else 0)| < 1 := by
    intro k
    have h2 : (0 : ℝ) < 2 ^ i := by positivity
    have h0 : 0 ≤ 2 ^ i * (x k : ℝ) := mul_nonneg h2.le (x k).property.1
    have h1 : 2 ^ i * (x k : ℝ) ≤ 2 ^ i := mul_le_of_le_one_right h2.le (x k).property.2
    by_cases hk : k ∈ K
    · obtain ⟨m, hm⟩ := gap_eq_zero.1 ((hK k).1 hk)
      have hm0 : 0 ≤ m := by
        have : (-1 : ℝ) < 2 * m + 1 + 0 := by linarith
        have : (-1 : ℤ) < 2 * m + 1 + 0 := by exact_mod_cast this
        omega
      lift m to ℕ using hm0
      have hm1 : m < 2 ^ i + 1 := by
        have : (m : ℝ) < 2 ^ i + 1 := by
          push_cast at hm
          have : (0 : ℝ) ≤ m := m.cast_nonneg
          linarith
        exact_mod_cast this
      refine ⟨⟨m, hm1⟩, ?_⟩
      simp only [hk, ite_true]
      rw [hm]
      simp
    · let m : ℕ := ⌊(2 ^ i * (x k : ℝ) + 1) / 2⌋₊
      have hm1 : (m : ℝ) ≤ (2 ^ i * (x k : ℝ) + 1) / 2 := Nat.floor_le (by linarith)
      have hm2 : (2 ^ i * (x k : ℝ) + 1) / 2 < m + 1 := Nat.lt_floor_add_one _
      have hm3 : m < 2 ^ i + 1 := by
        have h3 : (1 : ℝ) ≤ 2 ^ i := one_le_pow₀ (by norm_num)
        have : (m : ℝ) < 2 ^ i + 1 := by linarith
        exact_mod_cast this
      have hne : 2 ^ i * (x k : ℝ) ≠ 2 * m - 1 := fun h ↦ hk <| (hK k).2 <|
        gap_eq_zero.2 ⟨m - 1, by rw [h]; push_cast; ring⟩
      refine ⟨⟨m, hm3⟩, ?_⟩
      simp only [hk, ite_false]
      have : 2 * (m : ℝ) - 1 < 2 ^ i * (x k : ℝ) := lt_of_le_of_ne (by linarith) hne.symm
      exact abs_lt.2 ⟨by linarith, by linarith⟩
  choose m hm using hcell
  refine ⟨(⟨K, hKc⟩, m), fun k hk l hl ↦ ?_, hm⟩
  rw [(hK k).1 hk]
  exact lt_of_le_of_ne (gap_nonneg _ _) fun h ↦ hl ((hK l).2 h.symm)

/-- Distinct patches with the same number of chosen coordinates are disjoint. -/
theorem eq_of_mem_patch {i : ℕ} {c d : Cell i} {x : Cube} (hc : x ∈ patch i c)
    (hd : x ∈ patch i d) (h : c.1.val.card = d.1.val.card) : c = d := by
  have hK : c.1 = d.1 := by
    refine Subtype.ext (Finset.eq_of_subset_of_card_le (fun k hk ↦ ?_) h.ge)
    by_contra hkd
    have : ¬ d.1.val ⊆ c.1.val := fun hs ↦
      hkd (Finset.eq_of_subset_of_card_le hs h.le ▸ hk)
    obtain ⟨l, hl, hlc⟩ := Finset.not_subset.1 this
    exact lt_asymm (hc.1 k hk l hlc) (hd.1 l hl k hkd)
  refine Prod.ext hK (funext fun k ↦ Fin.ext ?_)
  have h1 := abs_lt.1 (hc.2 k)
  have h2 := abs_lt.1 (hd.2 k)
  rw [← hK] at h2
  have h3 : ((c.2 k : ℕ) : ℝ) < (d.2 k : ℕ) + 1 := by linarith
  have h4 : ((d.2 k : ℕ) : ℝ) < (c.2 k : ℕ) + 1 := by linarith
  have h3' : (c.2 k : ℕ) < (d.2 k : ℕ) + 1 := by exact_mod_cast h3
  have h4' : (d.2 k : ℕ) < (c.2 k : ℕ) + 1 := by exact_mod_cast h4
  omega

/-- The relative dimension of `thin` in the cube is at most two. -/
theorem relDimStarLe_thin : RelDimStarLe 2 thin := by
  intro k U hU hc
  obtain ⟨ε, hε, hεU⟩ := lebesgue_number_lemma_of_metric isCompact_univ hU hc.ge
  obtain ⟨i, hi⟩ : ∃ i : ℕ, 2 / 2 ^ i < ε := by
    obtain ⟨i, hi⟩ := exists_pow_lt_of_lt_one (half_pos hε) (by norm_num : (1 / 2 : ℝ) < 1)
    refine ⟨i, ?_⟩
    rw [one_div, inv_pow] at hi
    rw [div_eq_mul_inv]
    linarith
  let c := Fintype.equivFin (Cell i)
  refine ⟨Fintype.card (Cell i), fun j ↦ patch i (c.symm j), fun j ↦ ⟨isOpen_patch _ _, ?_⟩,
    fun x hx ↦ ?_, fun x ↦ ?_⟩
  · rcases (patch i (c.symm j)).eq_empty_or_nonempty with h | ⟨x, hx⟩
    · obtain ⟨l, -⟩ := mem_iUnion.1 (hc ▸ mem_univ (0 : Cube))
      exact ⟨l, h.subset.trans (empty_subset _)⟩
    · obtain ⟨l, hl⟩ := hεU x (mem_univ x)
      refine ⟨l, fun y hy ↦ hl ?_⟩
      refine (dist_pi_lt_iff hε).2 fun k ↦ ?_
      rw [Subtype.dist_eq, Real.dist_eq]
      exact (abs_sub_lt_of_mem_patch hy hx k).trans hi
  · obtain ⟨d, hd⟩ := exists_mem_patch fun h ↦ hx (mem_iUnion.2 ⟨i, h⟩)
    refine mem_iUnion.2 ⟨c d, ?_⟩
    rwa [c.symm_apply_apply]
  · have := ncard_le_ncard_of_injOn (s := {j | x ∈ patch i (c.symm j)})
      (t := (Finset.range 3 : Set ℕ))
      (fun j ↦ (c.symm j).1.val.card)
      (fun j _ ↦ Finset.mem_coe.2 (Finset.mem_range.2 (Nat.lt_succ_of_le (c.symm j).1.property)))
      (fun j hj l hl hjl ↦ c.symm.injective (eq_of_mem_patch hj hl hjl)) (toFinite _)
    rwa [ncard_coe_finset, Finset.card_range] at this

end TopologyByExample.OpenProblems.Resolved.StarProduct

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Almost disjoint branches on a countable set of rational heights

A set meeting each fibre at sufficiently low heights, but missing some fibre,
defines a cut. Its branch consists of selected points of the set approaching
the cut from below and points outside the set approaching it from above or at
the cut. Prefix codes guarantee that different branches have finite intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.CountableCoreExample

/-- A rational level with countably many infinite fibres. -/
structure Point where
  /-- The height. -/
  q : ℚ
  /-- The fibre at this height. -/
  i : ℕ
  /-- The label within the fibre. -/
  j : ℕ

instance : Countable Point :=
  Function.Injective.countable (f := fun x : Point ↦ (x.q, x.i, x.j)) (by
    rintro ⟨q, i, j⟩ ⟨r, m, n⟩
    simp)

/-- Real-valued height of a point. -/
@[expose] def height (x : Point) : ℝ := x.q

/-- Heights where the set misses a whole fibre. -/
@[expose] def bad (K : Set Point) : Set ℝ :=
  {r | ∃ q : ℚ, (q : ℝ) = r ∧ ∃ i, ∀ j, (⟨q, i, j⟩ : Point) ∉ K}

/-- A set for which the missed fibres determine a finite cut. -/
structure Index where
  /-- The set addressed by this branch. -/
  carrier : Set Point
  /-- At least one fibre is missed. -/
  nonempty : (bad carrier).Nonempty
  /-- All sufficiently low fibres are met. -/
  bdd : BddBelow (bad carrier)

/-- The infimum of heights of missed fibres. -/
@[expose] def cut (k : Index) : ℝ := sInf (bad k.carrier)

private def idx : Point → ℕ := (Countable.exists_injective_nat Point).choose

private def prefixSet (k : Index) (n : ℕ) : Finset ℕ := by
  classical
  exact (Finset.range n).filter (· ∈ idx '' k.carrier)

private theorem prefix_mem (k : Index) (x : Point) {n : ℕ} (hn : idx x < n) :
    idx x ∈ prefixSet k n ↔ x ∈ k.carrier := by
  classical
  have hi : Function.Injective idx := (Countable.exists_injective_nat Point).choose_spec
  simp only [prefixSet, Finset.mem_filter, Finset.mem_range, hn, true_and]
  exact hi.mem_set_image

private def encode : ℕ × Finset ℕ → ℕ :=
  (Countable.exists_injective_nat (ℕ × Finset ℕ)).choose

private def code (k : Index) (n : ℕ) : ℕ := encode (n, prefixSet k n)

private theorem code_eq {k l : Index} {n m : ℕ} (he : code k n = code l m) :
    n = m ∧ prefixSet k n = prefixSet l m := by
  have hi : Function.Injective encode :=
    (Countable.exists_injective_nat (ℕ × Finset ℕ)).choose_spec
  exact Prod.mk.inj (hi he)

private theorem code_bound {k l : Index} (h : k ≠ l) :
    ∃ N : ℕ, ∀ n m : ℕ, code k n = code l m → n ≤ N := by
  have hne : k.carrier ≠ l.carrier := by
    intro he
    apply h
    cases k
    cases l
    congr
  obtain ⟨x, hx⟩ : ∃ x : Point, ¬(x ∈ k.carrier ↔ x ∈ l.carrier) := by
    by_contra! he
    exact hne (Set.ext he)
  refine ⟨idx x, fun n m he ↦ ?_⟩
  obtain ⟨rfl, hp⟩ := code_eq he
  by_contra! hn
  exact hx (by rw [← prefix_mem k x hn, ← prefix_mem l x hn, hp])

private theorem exists_lower (k : Index) (n : ℕ) :
    ∃ x ∈ k.carrier, x.i = code k n ∧ cut k - 1 / (n + 1 : ℝ) < height x ∧ height x < cut k := by
  obtain ⟨q, hlo, hhi⟩ := exists_rat_btwn
    (show cut k - 1 / (n + 1 : ℝ) < cut k from sub_lt_self _ (by positivity))
  have : ∃ j, (⟨q, code k n, j⟩ : Point) ∈ k.carrier := by
    by_contra! h
    exact hhi.not_ge (csInf_le k.bdd ⟨q, rfl, code k n, h⟩)
  obtain ⟨j, hj⟩ := this
  exact ⟨_, hj, rfl, hlo, hhi⟩

private theorem exists_upper (k : Index) (n : ℕ) :
    ∃ x : Point, x ∉ k.carrier ∧ x.j = 2 * code k n ∧ cut k ≤ height x ∧
      height x < cut k + 1 / (n + 1 : ℝ) := by
  obtain ⟨r, hr, hhi⟩ := exists_lt_of_csInf_lt k.nonempty
    (show cut k < cut k + 1 / (n + 1 : ℝ) from lt_add_of_pos_right _ (by positivity))
  have hlo := csInf_le k.bdd hr
  obtain ⟨q, rfl, i, hi⟩ := hr
  exact ⟨_, hi _, rfl, hlo, hhi⟩

/-- Points inside the indexed set, approaching the cut strictly from below. -/
def lower (k : Index) (n : ℕ) : Point := (exists_lower k n).choose

/-- Points outside the indexed set, approaching the cut weakly from above. -/
def upper (k : Index) (n : ℕ) : Point := (exists_upper k n).choose

/-- The two sequences at a cut. -/
@[expose] def branch (k : Index) := range (lower k) ∪ range (upper k)

/-- The lower sequence is selected from the indexed set. -/
theorem lower_mem (k : Index) (n : ℕ) : lower k n ∈ k.carrier :=
  (exists_lower k n).choose_spec.1

/-- The upper sequence avoids the indexed set. -/
theorem upper_notMem (k : Index) (n : ℕ) : upper k n ∉ k.carrier :=
  (exists_upper k n).choose_spec.1

/-- The lower points lie strictly below the cut. -/
theorem lower_lt (k : Index) (n : ℕ) : height (lower k n) < cut k :=
  (exists_lower k n).choose_spec.2.2.2

/-- The upper points lie at or above the cut. -/
theorem le_upper (k : Index) (n : ℕ) : cut k ≤ height (upper k n) :=
  (exists_upper k n).choose_spec.2.2.1

private theorem lower_i (k : Index) (n : ℕ) : (lower k n).i = code k n :=
  (exists_lower k n).choose_spec.2.1

private theorem upper_j (k : Index) (n : ℕ) : (upper k n).j = 2 * code k n :=
  (exists_upper k n).choose_spec.2.1

/-- The upper sequence has no repetitions. -/
theorem upper_injective (k : Index) : Function.Injective (upper k) := by
  intro m n h
  have he := congrArg Point.j h
  rw [upper_j, upper_j] at he
  exact (code_eq (show code k m = code k n by omega)).1

/-- The lower heights tend to the cut. -/
theorem lower_tendsto (k : Index) : Tendsto (fun n ↦ height (lower k n)) atTop (𝓝 (cut k)) := by
  have ht : Tendsto (fun n : ℕ ↦ cut k - 1 / (n + 1 : ℝ)) atTop (𝓝 (cut k)) := by
    simpa using (tendsto_const_nhds (x := cut k)).sub
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le ht tendsto_const_nhds
    (fun n ↦ (exists_lower k n).choose_spec.2.2.1.le) (fun n ↦ (lower_lt k n).le)

/-- The upper heights tend to the cut. -/
theorem upper_tendsto (k : Index) : Tendsto (fun n ↦ height (upper k n)) atTop (𝓝 (cut k)) := by
  have ht : Tendsto (fun n : ℕ ↦ cut k + 1 / (n + 1 : ℝ)) atTop (𝓝 (cut k)) := by
    simpa using (tendsto_const_nhds (x := cut k)).add
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ht
    (le_upper k) (fun n ↦ (exists_upper k n).choose_spec.2.2.2.le)

private theorem lower_upper_finite (k l : Index) : (range (lower k) ∩ range (upper l)).Finite := by
  by_cases h : cut k ≤ cut l
  · refine finite_empty.subset ?_
    rintro _ ⟨⟨m, rfl⟩, ⟨n, he⟩⟩
    exact ((lower_lt k m).not_ge (h.trans (he ▸ le_upper l n))).elim
  obtain ⟨r, hr, hr'⟩ := exists_between (lt_of_not_ge h)
  obtain ⟨M, hM⟩ := eventually_atTop.mp ((lower_tendsto k).eventually (lt_mem_nhds hr'))
  obtain ⟨N, hN⟩ := eventually_atTop.mp ((upper_tendsto l).eventually (gt_mem_nhds hr))
  refine (((finite_Iio M).image (lower k)).union ((finite_Iio N).image (upper l))).subset ?_
  rintro _ ⟨⟨m, rfl⟩, ⟨n, he⟩⟩
  rcases lt_or_ge m M with hm | hm
  · exact Or.inl ⟨m, hm, rfl⟩
  rcases lt_or_ge n N with hn | hn
  · exact Or.inr ⟨n, hn, he⟩
  have hlow : r < height (lower k m) := hM m hm
  have hhigh : height (upper l n) < r := hN n hn
  rw [he] at hhigh
  exact (hlow.not_ge hhigh.le).elim

/-- Different branches have only finitely many common points. -/
theorem branch_inter_finite {k l : Index} (h : k ≠ l) : (branch k ∩ branch l).Finite := by
  obtain ⟨N, hN⟩ := code_bound h
  have hlo : (range (lower k) ∩ range (lower l)).Finite := by
    refine ((finite_Iic N).image (lower k)).subset ?_
    rintro _ ⟨⟨m, rfl⟩, ⟨n, he⟩⟩
    exact ⟨m, hN m n (by rw [← lower_i, ← lower_i, he]), rfl⟩
  have hhi : (range (upper k) ∩ range (upper l)).Finite := by
    refine ((finite_Iic N).image (upper k)).subset ?_
    rintro _ ⟨⟨m, rfl⟩, ⟨n, he⟩⟩
    have hc := congrArg Point.j he
    rw [upper_j, upper_j] at hc
    exact ⟨m, hN m n (by omega), rfl⟩
  rw [branch, branch, union_inter_distrib_right, inter_union_distrib_left,
    inter_union_distrib_left, inter_comm (range (upper k)) (range (lower l))]
  exact (hlo.union (lower_upper_finite k l)).union ((lower_upper_finite l k).union hhi)

private theorem finite_lower_level (k : Index) (q : ℚ) :
    {x ∈ range (lower k) | x.q = q}.Finite := by
  by_cases h : (q : ℝ) < cut k
  · obtain ⟨N, hN⟩ := eventually_atTop.mp ((lower_tendsto k).eventually (lt_mem_nhds h))
    refine ((finite_Iio N).image (lower k)).subset ?_
    rintro _ ⟨⟨m, rfl⟩, he⟩
    refine ⟨m, show m < N from lt_of_not_ge fun hm ↦ ?_, rfl⟩
    have hh : (q : ℝ) < height (lower k m) := hN m hm
    simp [height, he] at hh
  · refine finite_empty.subset ?_
    rintro _ ⟨⟨m, rfl⟩, he⟩
    exact (h (by simpa [height, he] using lower_lt k m)).elim

/-- Deleting finitely many points and finitely many branches leaves each fibre nonempty. -/
theorem fresh (q : ℚ) (i : ℕ) (s : Finset Index) (F : Finset Point) :
    ∃ j, (⟨q, i, j⟩ : Point) ∉ F ∧ ∀ k ∈ s, (⟨q, i, j⟩ : Point) ∉ branch k := by
  let A := ⋃ k ∈ s, {x ∈ range (lower k) | x.q = q}
  have hA : A.Finite := s.finite_toSet.biUnion fun k _ ↦ finite_lower_level k q
  obtain ⟨N, hN⟩ := ((F.finite_toSet.union hA).image Point.j).bddAbove
  let x : Point := ⟨q, i, 2 * N + 1⟩
  have hx : x ∉ (F : Set Point) ∪ A := by
    intro h
    have : 2 * N + 1 ≤ N := hN (mem_image_of_mem Point.j h)
    omega
  refine ⟨x.j, fun h ↦ hx (.inl h), fun k hk h ↦ ?_⟩
  rcases h with h | ⟨n, he⟩
  · exact hx (.inr (mem_iUnion₂.mpr ⟨k, hk, h, rfl⟩))
  · have hbad : (upper k n).j = 2 * N + 1 := congrArg Point.j he
    rw [upper_j] at hbad
    omega

end TopologyByExample.CountableCoreExample

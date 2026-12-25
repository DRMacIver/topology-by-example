/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.PiProd
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Nat.Pairing
import Mathlib.Topology.UniformSpace.UniformApproximation
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Shrinking copies of the pieces of a compact space under an injective map

Let `φ` be a continuous injective map of a compact metric space `X` into itself and let `Z` be
the intersection of the ranges of its iterates. The complement of `Z` is the union of the shells
`shell φ j`, compact sets defined by the distance from `Z`, with a partition of unity `bump φ j`.
For suitable exponents the images of the shells `shell φ j` under the iterates of `φ`, infinitely
many images for each `j`, are pairwise disjoint and converge to `Z`. This is used to pack a
sequence of continuous functions on `X`, which vanish on `Z` and converge uniformly to zero, into
one continuous function on the union of these images and of `Z` (`pack`), and to unpack a continuous
function which vanishes on `Z` to such a sequence (`unpack`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter Metric Function

namespace TopologyByExample.OpenProblems.Resolved.ShrinkingCopies

variable {X : Type*} [MetricSpace X]

/-- The intersection of the ranges of the iterates. -/
@[expose] def core (φ : X → X) : Set X := ⋂ n, range φ^[n]

/-- The points which are not very close to the core. -/
@[expose] def outer (φ : X → X) (j : ℕ) : Set X := {x | 1 ≤ (j + 1) * infDist x (core φ)}

/-- The points whose distance from the core is about `1 / j`. -/
@[expose] def shell (φ : X → X) (j : ℕ) : Set X :=
  {x | 1 ≤ (j + 1) * infDist x (core φ) ∧ j * infDist x (core φ) ≤ 2}

private noncomputable def level (φ : X → X) (j : ℕ) (x : X) : ℝ :=
  min 1 (max 0 (j * infDist x (core φ) - 1))

/-- The partition of unity for the shells. -/
noncomputable def bump (φ : X → X) (j : ℕ) (x : X) : ℝ := level φ (j + 1) x - level φ j x

variable {φ : X → X}

omit [MetricSpace X] in
theorem range_iterate_anti {m n : ℕ} (h : m ≤ n) : range φ^[n] ⊆ range φ^[m] := by
  rintro _ ⟨x, rfl⟩
  exact ⟨φ^[n - m] x, by rw [← iterate_add_apply, Nat.add_sub_cancel' h]⟩

omit [MetricSpace X] in
theorem core_subset (n : ℕ) : core φ ⊆ range φ^[n] := iInter_subset _ n

omit [MetricSpace X] in
private theorem mem_core_of_iterate (hi : Injective φ) {n : ℕ} {x : X} (h : φ^[n] x ∈ core φ) :
    x ∈ core φ := mem_iInter.2 fun m ↦ by
  obtain ⟨y, hy⟩ := mem_iInter.1 h (n + m)
  rw [iterate_add_apply] at hy
  exact ⟨y, hi.iterate n hy⟩

private theorem notMem_core_of_mem_outer {j : ℕ} {x : X} (h : x ∈ outer φ j) : x ∉ core φ :=
    fun hx ↦ by
  have h1 : (1 : ℝ) ≤ (j + 1) * infDist x (core φ) := h
  rw [infDist_zero_of_mem hx, mul_zero] at h1
  linarith

private theorem outer_mono {i j : ℕ} (h : i ≤ j) : outer φ i ⊆ outer φ j := fun x hx ↦ by
  have h1 : (1 : ℝ) ≤ (i + 1) * infDist x (core φ) := hx
  have h2 : (i : ℝ) ≤ j := by exact_mod_cast h
  have h3 : 0 ≤ infDist x (core φ) := infDist_nonneg
  change (1 : ℝ) ≤ (j + 1) * infDist x (core φ)
  nlinarith

theorem shell_subset_outer (j : ℕ) : shell φ j ⊆ outer φ j := fun _ h ↦ h.1

private theorem isClosed_outer (j : ℕ) : IsClosed (outer φ j) :=
  isClosed_le continuous_const (continuous_const.mul (continuous_infDist_pt _))

private theorem isClosed_shell (j : ℕ) : IsClosed (shell φ j) :=
  (isClosed_outer j).inter (isClosed_le (continuous_const.mul (continuous_infDist_pt _))
    continuous_const)

private theorem continuous_level (j : ℕ) : Continuous (level φ j) :=
  continuous_const.min (continuous_const.max
    ((continuous_const.mul (continuous_infDist_pt _)).sub continuous_const))

theorem continuous_bump (j : ℕ) : Continuous (bump φ j) :=
  (continuous_level _).sub (continuous_level _)

private theorem level_mono (x : X) : Monotone fun j ↦ level φ j x := fun i j h ↦ by
  have h2 : (i : ℝ) ≤ j := by exact_mod_cast h
  have h3 : 0 ≤ infDist x (core φ) := infDist_nonneg
  exact min_le_min_left _ (max_le_max_left _ (by nlinarith))

theorem bump_nonneg (j : ℕ) (x : X) : 0 ≤ bump φ j x :=
  sub_nonneg.2 (level_mono x j.le_succ)

theorem bump_eq_zero {j : ℕ} {x : X} (h : x ∉ shell φ j) : bump φ j x = 0 := by
  have h3 : 0 ≤ infDist x (core φ) := infDist_nonneg
  by_cases h1 : 1 ≤ (j + 1) * infDist x (core φ)
  · have h2 : 2 < j * infDist x (core φ) := not_le.1 fun h' ↦ h ⟨h1, h'⟩
    have h4 (r : ℝ) (hr : 2 < r) : min (1 : ℝ) (max 0 (r - 1)) = 1 :=
      min_eq_left (le_max_of_le_right (by linarith))
    rw [bump, level, level, h4 _ h2, h4 _ (by push_cast; linarith), sub_self]
  · have h4 (r : ℝ) (hr : r < 1) : min (1 : ℝ) (max 0 (r - 1)) = 0 := by
      rw [max_eq_left (by linarith), min_eq_right zero_le_one]
    rw [bump, level, level, h4 _ (by push_cast; linarith), h4 _ (by linarith), sub_self]

private theorem sum_Ico_bump (x : X) {J J' : ℕ} (h : J ≤ J') :
    ∑ j ∈ Finset.Ico J J', bump φ j x = level φ J' x - level φ J x :=
  Finset.sum_Ico_sub (fun j ↦ level φ j x) h

private theorem sum_Ico_bump_le (x : X) (J J' : ℕ) : ∑ j ∈ Finset.Ico J J', bump φ j x ≤ 1 := by
  rcases le_total J J' with h | h
  · rw [sum_Ico_bump x h]
    have h1 : level φ J' x ≤ 1 := min_le_left _ _
    have h2 : 0 ≤ level φ J x := le_min zero_le_one (le_max_left _ _)
    linarith
  · simp [Finset.Ico_eq_empty_of_le h]

private theorem abs_sum_Ico_le (x : X) (J J' : ℕ) {a : ℕ → ℝ} {ε : ℝ} (hε : 0 ≤ ε)
    (ha : ∀ j ≥ J, |a j| ≤ ε) : |∑ j ∈ Finset.Ico J J', bump φ j x * a j| ≤ ε := by
  calc |∑ j ∈ Finset.Ico J J', bump φ j x * a j|
      ≤ ∑ j ∈ Finset.Ico J J', |bump φ j x * a j| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ j ∈ Finset.Ico J J', bump φ j x * ε := Finset.sum_le_sum fun j hj ↦ by
        rw [abs_mul, abs_of_nonneg (bump_nonneg j x)]
        exact mul_le_mul_of_nonneg_left (ha j (Finset.mem_Ico.1 hj).1) (bump_nonneg j x)
    _ = (∑ j ∈ Finset.Ico J J', bump φ j x) * ε := (Finset.sum_mul _ _ _).symm
    _ ≤ 1 * ε := mul_le_mul_of_nonneg_right (sum_Ico_bump_le x J J') hε
    _ = ε := one_mul ε

/-- All bumps from this index on vanish at the point. -/
private noncomputable def bound (φ : X → X) (x : X) : ℕ := ⌈2 / infDist x (core φ)⌉₊ + 1

private theorem two_lt_bound {x : X} (h : 0 < infDist x (core φ)) {j : ℕ} (hj : bound φ x ≤ j) :
    2 < j * infDist x (core φ) := by
  have h1 : 2 / infDist x (core φ) ≤ ⌈2 / infDist x (core φ)⌉₊ := Nat.le_ceil _
  have h2 : ((⌈2 / infDist x (core φ)⌉₊ + 1 : ℕ) : ℝ) ≤ j := by exact_mod_cast hj
  push_cast at h2
  exact (div_lt_iff₀ h).1 (by linarith)

private theorem bump_eq_zero_of_bound {x : X} {j : ℕ} (hj : bound φ x ≤ j) : bump φ j x = 0 := by
  refine bump_eq_zero fun h ↦ ?_
  have h1 : (1 : ℝ) ≤ (j + 1) * infDist x (core φ) := h.1
  rcases (infDist_nonneg (x := x) (s := core φ)).eq_or_lt with h0 | h0
  · rw [← h0, mul_zero] at h1
    linarith
  · exact (two_lt_bound h0 hj).not_ge h.2

variable [CompactSpace X] [Nonempty X]

omit [Nonempty X] in
theorem isClosed_core (hφ : Continuous φ) : IsClosed (core φ) :=
  isClosed_iInter fun n ↦ (isCompact_range (hφ.iterate n)).isClosed

private theorem core_nonempty (hφ : Continuous φ) : (core φ).Nonempty :=
  IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _
    (Antitone.directed_ge fun _ _ h ↦ range_iterate_anti h) (fun _ ↦ range_nonempty _)
    (fun n ↦ isCompact_range (hφ.iterate n)) fun n ↦ (isCompact_range (hφ.iterate n)).isClosed

omit [Nonempty X] in
/-- The ranges of the iterates converge to the core. -/
theorem exists_range_subset (hφ : Continuous φ) {U : Set X} (hU : U ∈ 𝓝ˢ (core φ)) :
    ∃ n₀, ∀ n ≥ n₀, range φ^[n] ⊆ U := by
  obtain ⟨n₀, h⟩ := exists_subset_nhds_of_isCompact
    (Antitone.directed_ge fun _ _ h ↦ range_iterate_anti h)
    (fun n ↦ isCompact_range (hφ.iterate n)) hU
  exact ⟨n₀, fun n hn ↦ (range_iterate_anti hn).trans h⟩

omit [CompactSpace X] [Nonempty X] in
private theorem disjoint_image_outer_core (hi : Injective φ) (n j : ℕ) :
    Disjoint (φ^[n] '' outer φ j) (core φ) := by
  refine disjoint_left.2 ?_
  rintro _ ⟨x, hx, rfl⟩ h
  exact notMem_core_of_mem_outer hx (mem_core_of_iterate hi h)

omit [Nonempty X] in
/-- Suitable exponents. -/
theorem exists_exponents (hφ : Continuous φ) (hi : Injective φ) :
    ∃ s : ℕ → ℕ, (∀ i, 1 ≤ s i) ∧ (∀ i, i ≤ s i) ∧
      ∀ i l, i < l → Disjoint (φ^[s i] '' outer φ (s i)) (range φ^[s l]) := by
  have h (n : ℕ) : ∃ n₀, ∀ m ≥ n₀, Disjoint (φ^[n] '' outer φ n) (range φ^[m]) := by
    have hc : IsClosed (φ^[n] '' outer φ n) :=
      ((isClosed_outer n).isCompact.image (hφ.iterate n)).isClosed
    obtain ⟨n₀, hn⟩ := exists_range_subset hφ (hc.isOpen_compl.mem_nhdsSet.2
      (disjoint_image_outer_core hi n n).symm.subset_compl_right)
    exact ⟨n₀, fun m hm ↦ (disjoint_compl_right_iff_subset.2 (hn m hm)).symm.mono_left
      (compl_compl _).ge⟩
  choose N hN using h
  obtain ⟨s, h1, h2⟩ := exists_seq_of_forall_finset_exists (fun n : ℕ ↦ 1 ≤ n)
    (fun n m ↦ n < m ∧ N n ≤ m) fun S _ ↦ ⟨S.sup (fun n ↦ n + N n) + 1, by omega, fun n hn ↦ by
      have := Finset.le_sup (f := fun n ↦ n + N n) hn
      omega⟩
  have hs : StrictMono s := fun i l h ↦ (h2 i l h).1
  exact ⟨s, h1, fun _ ↦ hs.le_apply, fun i l h ↦ hN _ _ (h2 i l h).2⟩

/-! ### Packing -/

section Pack

variable (φ) (s : ℕ → ℕ)

/-- The `i`-th copy: a copy of the shell with index `i.unpair.1`. -/
@[expose] def copy (i : ℕ) : Set X := φ^[s i] '' shell φ i.unpair.1

open Classical in
/-- Copies the functions of a sequence to the copies of the shells. -/
noncomputable def pack : (ℕ × X → ℝ) →L[ℝ] (X → ℝ) := ContinuousLinearMap.pi fun y ↦
  if h : ∃ p : ℕ × X, p.2 ∈ shell φ p.1.unpair.1 ∧ φ^[s p.1] p.2 = y then
    ContinuousLinearMap.proj (h.choose.1.unpair.2, h.choose.2) else 0

variable {φ s}

omit [CompactSpace X] [Nonempty X] in
private theorem copy_subset (hs : ∀ i, i ≤ s i) (i : ℕ) :
    copy φ s i ⊆ φ^[s i] '' outer φ (s i) :=
  image_mono ((shell_subset_outer _).trans (outer_mono ((Nat.unpair_left_le i).trans (hs i))))

omit [CompactSpace X] [Nonempty X] in
private theorem copy_subset_range (i : ℕ) : copy φ s i ⊆ range φ^[s i] := image_subset_range _ _

omit [CompactSpace X] [Nonempty X] in
private theorem disjoint_copy (hs : ∀ i, i ≤ s i)
    (hd : ∀ i l, i < l → Disjoint (φ^[s i] '' outer φ (s i)) (range φ^[s l])) {i l : ℕ}
    (h : i ≠ l) : Disjoint (copy φ s i) (copy φ s l) := by
  rcases h.lt_or_gt with h | h
  · exact (hd i l h).mono (copy_subset hs i) (copy_subset_range l)
  · exact ((hd l i h).mono (copy_subset hs l) (copy_subset_range i)).symm

omit [CompactSpace X] [Nonempty X] in
theorem pack_apply (hi : Injective φ) (hs : ∀ i, i ≤ s i)
    (hd : ∀ i l, i < l → Disjoint (φ^[s i] '' outer φ (s i)) (range φ^[s l])) (h : ℕ × X → ℝ)
    {i : ℕ} {x : X} (hx : x ∈ shell φ i.unpair.1) :
    pack φ s h (φ^[s i] x) = h (i.unpair.2, x) := by
  have H : ∃ p : ℕ × X, p.2 ∈ shell φ p.1.unpair.1 ∧ φ^[s p.1] p.2 = φ^[s i] x :=
    ⟨(i, x), hx, rfl⟩
  have h1 : H.choose = (i, x) := by
    obtain ⟨h1, h2⟩ := H.choose_spec
    have h3 : H.choose.1 = i := by
      by_contra hne
      exact (disjoint_copy hs hd hne).ne_of_mem ⟨_, h1, rfl⟩ ⟨x, hx, rfl⟩ h2
    refine Prod.ext h3 (hi.iterate (s i) ?_)
    rw [h3] at h2
    exact h2
  simp only [pack, ContinuousLinearMap.coe_pi', dite_eq_left H, ContinuousLinearMap.proj_apply, h1]

omit [CompactSpace X] [Nonempty X] in
theorem pack_eq_zero (h : ℕ × X → ℝ) {y : X} (hy : ∀ i, y ∉ copy φ s i) : pack φ s h y = 0 := by
  have H : ¬ ∃ p : ℕ × X, p.2 ∈ shell φ p.1.unpair.1 ∧ φ^[s p.1] p.2 = y := by
    rintro ⟨p, h1, h2⟩
    exact hy p.1 ⟨p.2, h1, h2⟩
  simp only [pack, ContinuousLinearMap.coe_pi', dite_eq_right H, zero_apply]

variable (φ s) in
/-- The union of the core and of all copies. -/
@[expose] def packed : Set X := core φ ∪ ⋃ i, copy φ s i

omit [CompactSpace X] [Nonempty X] in
private theorem notMem_copy (hi : Injective φ) (hs : ∀ i, i ≤ s i) {y : X} (hy : y ∈ core φ)
    (i : ℕ) : y ∉ copy φ s i := fun h ↦
  (disjoint_image_outer_core hi (s i) (s i)).ne_of_mem (copy_subset hs i h) hy rfl

omit [CompactSpace X] [Nonempty X] in
theorem pack_eq_zero_of_mem_core (hi : Injective φ) (hs : ∀ i, i ≤ s i) (h : ℕ × X → ℝ) {y : X}
    (hy : y ∈ core φ) : pack φ s h y = 0 := pack_eq_zero h (notMem_copy hi hs hy)

omit [Nonempty X] in
private theorem isClosed_copy (hφ : Continuous φ) (i : ℕ) : IsClosed (copy φ s i) :=
  ((isClosed_shell _).isCompact.image (hφ.iterate _)).isClosed

omit [Nonempty X] in
/-- Outside of the core the copies are locally finite. -/
private theorem exists_nhds (hφ : Continuous φ) (hs : ∀ i, i ≤ s i) {y : X} (hy : y ∉ core φ)
    (I : Set ℕ) (hI : ∀ i ∈ I, y ∉ copy φ s i) :
    ∀ᶠ z in 𝓝 y, z ∉ core φ ∧ ∀ i ∈ I, z ∉ copy φ s i := by
  obtain ⟨m, hm⟩ : ∃ m, y ∉ range φ^[m] := by
    by_contra h
    push Not at h
    exact hy (mem_iInter.2 h)
  have h1 : ∀ᶠ z in 𝓝 y, z ∉ range φ^[m] :=
    (isCompact_range (hφ.iterate m)).isClosed.isOpen_compl.mem_nhds hm
  have h2 : ∀ᶠ z in 𝓝 y, ∀ i ∈ {i | i < m}, i ∈ I → z ∉ copy φ s i := by
    refine (eventually_all_finite (finite_lt_nat m)).2 fun i _ ↦ ?_
    by_cases hiI : i ∈ I
    · filter_upwards [(isClosed_copy hφ i).isOpen_compl.mem_nhds (hI i hiI)] with z hz _ using hz
    · exact Eventually.of_forall fun z h ↦ (hiI h).elim
  filter_upwards [h1, h2] with z hz1 hz2
  refine ⟨fun h ↦ hz1 (core_subset m h), fun i hiI h ↦ ?_⟩
  rcases lt_or_ge i m with him | him
  · exact hz2 i him hiI h
  · exact hz1 (range_iterate_anti (him.trans (hs i)) (copy_subset_range i h))

omit [Nonempty X] in
theorem isClosed_packed (hφ : Continuous φ) (hs : ∀ i, i ≤ s i) : IsClosed (packed φ s) := by
  refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun y hy ↦ ?_)
  have h1 : y ∉ core φ := fun h ↦ hy (.inl h)
  have h2 (i : ℕ) : y ∉ copy φ s i := fun h ↦ hy (.inr (mem_iUnion.2 ⟨i, h⟩))
  filter_upwards [exists_nhds hφ hs h1 univ fun i _ ↦ h2 i] with z hz
  rintro (h | h)
  · exact hz.1 h
  · obtain ⟨i, hi⟩ := mem_iUnion.1 h
    exact hz.2 i trivial hi

omit [CompactSpace X] [Nonempty X] in
theorem packed_subset (h1 : ∀ i, 1 ≤ s i) : packed φ s ⊆ range φ := by
  have h {n : ℕ} := range_iterate_anti (φ := φ) (m := 1) (n := n)
  rw [iterate_one] at h
  refine union_subset ?_ (iUnion_subset fun i ↦ (copy_subset_range i).trans (h (h1 i)))
  simpa using core_subset (φ := φ) 1

/-- A continuous function which vanishes on the core is small on the shells with large index. -/
private theorem exists_shell_small (hφ : Continuous φ) {f : X → ℝ} (hf : Continuous f)
    (h0 : ∀ x ∈ core φ, f x = 0) {ε : ℝ} (hε : 0 < ε) :
    ∃ J, ∀ j ≥ J, ∀ x ∈ shell φ j, |f x| < ε := by
  have ho : IsOpen {x | |f x| < ε} := isOpen_lt hf.abs continuous_const
  obtain ⟨δ, hδ, h⟩ := (isClosed_core hφ).isCompact.exists_thickening_subset_open ho
    fun x hx ↦ by simpa [h0 x hx] using hε
  obtain ⟨J, hJ⟩ := exists_nat_gt (2 / δ)
  refine ⟨J, fun j hj x hx ↦ h ((mem_thickening_iff_infDist_lt (core_nonempty hφ)).2 ?_)⟩
  have h1 : j * infDist x (core φ) ≤ 2 := hx.2
  have h2 : (J : ℝ) ≤ j := by exact_mod_cast hj
  have h3 : 2 < J * δ := (div_lt_iff₀ hδ).1 hJ
  by_contra! hc
  have h4 : (J : ℝ) * δ ≤ j * infDist x (core φ) :=
    mul_le_mul h2 hc hδ.le (Nat.cast_nonneg _)
  linarith

/-- The packed function is continuous. -/
theorem continuousOn_pack (hφ : Continuous φ) (hi : Injective φ) (hs : ∀ i, i ≤ s i)
    (hd : ∀ i l, i < l → Disjoint (φ^[s i] '' outer φ (s i)) (range φ^[s l])) {h : ℕ × X → ℝ}
    (hc : ∀ k, Continuous fun x ↦ h (k, x)) (h0 : ∀ k, ∀ x ∈ core φ, h (k, x) = 0)
    (hu : ∀ ε > 0, ∃ K, ∀ k ≥ K, ∀ x, |h (k, x)| ≤ ε) : ContinuousOn (pack φ s h) (packed φ s) := by
  intro y hy
  by_cases hyc : y ∈ core φ
  · -- a point of the core
    rw [Metric.continuousWithinAt_iff']
    intro ε hε
    obtain ⟨K, hK⟩ := hu (ε / 2) (half_pos hε)
    choose J hJ using fun k ↦ exists_shell_small hφ (hc k) (h0 k) hε
    let S : Set ℕ := {i | i.unpair.2 < K ∧ i.unpair.1 < J i.unpair.2}
    have hS : S.Finite := by
      have h1 : (⋃ k ∈ {k | k < K}, (fun j ↦ Nat.pair j k) '' {j | j < J k}).Finite :=
        (finite_lt_nat K).biUnion fun k _ ↦ (finite_lt_nat _).image _
      refine h1.subset fun i hi ↦ mem_iUnion₂.2 ⟨i.unpair.2, hi.1, i.unpair.1, hi.2, ?_⟩
      exact Nat.pair_unpair i
    have h1 : ∀ᶠ z in 𝓝 y, ∀ i ∈ S, z ∉ copy φ s i :=
      (eventually_all_finite hS).2 fun i _ ↦
        (isClosed_copy hφ i).isOpen_compl.mem_nhds (notMem_copy hi hs hyc i)
    filter_upwards [nhdsWithin_le_nhds h1] with z hz
    rw [pack_eq_zero h (notMem_copy hi hs hyc), Real.dist_eq, sub_zero]
    by_cases hzc : ∃ i, z ∈ copy φ s i
    · obtain ⟨i, hzi⟩ := hzc
      have hiS : i ∉ S := fun h ↦ hz i h hzi
      obtain ⟨x, hx, rfl⟩ := hzi
      rw [pack_apply hi hs hd h hx]
      by_cases hk : i.unpair.2 < K
      · exact hJ _ _ (not_lt.1 fun h ↦ hiS ⟨hk, h⟩) x hx
      · exact (hK _ (not_lt.1 hk) x).trans_lt (half_lt_self hε)
    · push Not at hzc
      rw [pack_eq_zero h hzc, abs_zero]
      exact hε
  · -- a point of a copy
    obtain ⟨i, hyi⟩ := mem_iUnion.1 (hy.resolve_left hyc)
    have h1 : copy φ s i ∈ 𝓝[packed φ s] y := by
      have h2 := exists_nhds hφ hs hyc {l | l ≠ i} fun l hl h ↦
        (disjoint_copy hs hd hl).ne_of_mem h hyi rfl
      filter_upwards [nhdsWithin_le_nhds h2, self_mem_nhdsWithin] with z hz hzp
      obtain ⟨l, hl⟩ := mem_iUnion.1 (hzp.resolve_left hz.1)
      by_cases hli : l = i
      · exact hli ▸ hl
      · exact (hz.2 l hli hl).elim
    refine ContinuousWithinAt.mono_of_mem_nhdsWithin ?_ h1
    obtain ⟨x, hx, rfl⟩ := hyi
    have he : IsInducing φ^[s i] :=
      ((hφ.iterate _).isClosedEmbedding (hi.iterate _)).isInducing
    rw [ContinuousWithinAt, copy, ← he.map_nhdsWithin_eq, tendsto_map'_iff,
      pack_apply hi hs hd h hx]
    refine ((hc i.unpair.2).continuousWithinAt (s := shell φ i.unpair.1)).tendsto.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with z hz
    exact (pack_apply hi hs hd h hz).symm

end Pack

/-! ### Unpacking -/

section Unpack

variable (φ) (s : ℕ → ℕ)

/-- Glues the restrictions to the copies of the shells to functions on the whole space. -/
noncomputable def unpack : (X → ℝ) →L[ℝ] (ℕ × X → ℝ) := ContinuousLinearMap.pi fun p ↦
  ∑ j ∈ Finset.range (bound φ p.2), bump φ j p.2 •
    ContinuousLinearMap.proj (φ^[s (Nat.pair j p.1)] p.2)

variable {φ s}

omit [CompactSpace X] [Nonempty X] in
private theorem unpack_apply (m : X → ℝ) (k : ℕ) (x : X) {J : ℕ} (hJ : bound φ x ≤ J) :
    unpack φ s m (k, x) =
      ∑ j ∈ Finset.range J, bump φ j x * m (φ^[s (Nat.pair j k)] x) := by
  have h : unpack φ s m (k, x) =
      ∑ j ∈ Finset.range (bound φ x), bump φ j x * m (φ^[s (Nat.pair j k)] x) := by
    simp only [unpack, ContinuousLinearMap.coe_pi', sum_apply,
      smul_apply, ContinuousLinearMap.proj_apply, smul_eq_mul]
  rw [h]
  refine Finset.sum_subset (Finset.range_subset_range.2 hJ) fun j _ hj ↦ ?_
  rw [bump_eq_zero_of_bound (not_lt.1 fun h ↦ hj (Finset.mem_range.2 h)), zero_mul]

omit [Nonempty X] in
/-- A continuous function which vanishes on the core is small on the ranges of late iterates. -/
private theorem exists_iterate_small (hφ : Continuous φ) {Y : Set X} (hY : range φ ⊆ Y)
    {m : X → ℝ} (hm : ContinuousOn m Y) (h0 : ∀ x ∈ core φ, m x = 0) {ε : ℝ} (hε : 0 < ε) :
    ∃ n₀, ∀ n ≥ n₀, ∀ x, |m (φ^[n] x)| ≤ ε := by
  have hYn (n : ℕ) (hn : 1 ≤ n) : range φ^[n] ⊆ Y := by
    have := range_iterate_anti (φ := φ) hn
    rw [iterate_one] at this
    exact this.trans hY
  have hU : {y | y ∈ Y → |m y| < ε} ∈ 𝓝ˢ (core φ) := by
    refine mem_nhdsSet_iff_forall.2 fun z hz ↦ ?_
    have hc : ContinuousWithinAt (fun y ↦ |m y|) Y z :=
      (hm z (hYn 1 le_rfl (core_subset 1 hz))).abs
    exact eventually_nhdsWithin_iff.1 (hc.eventually (gt_mem_nhds (by simpa [h0 z hz] using hε)))
  obtain ⟨n₀, h⟩ := exists_range_subset hφ hU
  refine ⟨n₀ + 1, fun n hn x ↦ (h n (by omega) (mem_range_self x) ?_).le⟩
  exact hYn n (by omega) (mem_range_self x)

omit [Nonempty X] in
theorem continuous_unpack (hφ : Continuous φ) {Y : Set X} (hY : range φ ⊆ Y)
    (h1 : ∀ i, 1 ≤ s i) (hs : ∀ i, i ≤ s i) {m : X → ℝ} (hm : ContinuousOn m Y)
    (h0 : ∀ x ∈ core φ, m x = 0) (k : ℕ) : Continuous fun x ↦ unpack φ s m (k, x) := by
  have hYn (n : ℕ) (hn : 1 ≤ n) (x : X) : φ^[n] x ∈ Y := by
    have := range_iterate_anti (φ := φ) hn
    rw [iterate_one] at this
    exact hY (this (mem_range_self x))
  have hu : TendstoUniformly (fun J x ↦ ∑ j ∈ Finset.range J,
      bump φ j x * m (φ^[s (Nat.pair j k)] x)) (fun x ↦ unpack φ s m (k, x)) atTop := by
    refine Metric.tendstoUniformly_iff.2 fun ε hε ↦ ?_
    obtain ⟨n₀, hn⟩ := exists_iterate_small hφ hY hm h0 (half_pos hε)
    filter_upwards [eventually_ge_atTop n₀] with J hJ x
    rw [unpack_apply m k x (le_max_left _ J), Real.dist_eq,
      ← Finset.sum_Ico_eq_sub _ (le_max_right _ _)]
    refine (abs_sum_Ico_le x J _ (half_pos hε).le fun j hj ↦ hn _ ?_ x).trans_lt (half_lt_self hε)
    exact (hJ.trans hj).trans ((Nat.left_le_pair j k).trans (hs _))
  refine hu.continuous (Frequently.of_forall fun J ↦ ?_)
  exact continuous_finsetSum _ fun j _ ↦ (continuous_bump j).mul
    (hm.comp_continuous (hφ.iterate _) (hYn _ (h1 _)))

omit [Nonempty X] in
theorem exists_unpack_small (hφ : Continuous φ) {Y : Set X} (hY : range φ ⊆ Y)
    (hs : ∀ i, i ≤ s i) {m : X → ℝ} (hm : ContinuousOn m Y) (h0 : ∀ x ∈ core φ, m x = 0)
    {ε : ℝ} (hε : 0 < ε) : ∃ K, ∀ k ≥ K, ∀ x, |unpack φ s m (k, x)| ≤ ε := by
  obtain ⟨n₀, hn⟩ := exists_iterate_small hφ hY hm h0 hε
  refine ⟨n₀, fun k hk x ↦ ?_⟩
  rw [unpack_apply m k x le_rfl, Finset.range_eq_Ico]
  exact abs_sum_Ico_le x 0 _ hε.le fun j _ ↦
    hn _ (hk.trans ((Nat.right_le_pair j k).trans (hs _))) x

/-- Unpacking recovers a function from its copies. -/
theorem unpack_eq (hφ : Continuous φ) {h : ℕ × X → ℝ} (h0 : ∀ k, ∀ x ∈ core φ, h (k, x) = 0)
    {m : X → ℝ} (hm : ∀ j k, ∀ x ∈ shell φ j, m (φ^[s (Nat.pair j k)] x) = h (k, x)) :
    unpack φ s m = h := by
  ext ⟨k, x⟩
  have h1 : ∀ j, bump φ j x * m (φ^[s (Nat.pair j k)] x) = bump φ j x * h (k, x) := fun j ↦ by
    by_cases hx : x ∈ shell φ j
    · rw [hm j k x hx]
    · rw [bump_eq_zero hx, zero_mul, zero_mul]
  rw [unpack_apply m k x le_rfl, Finset.sum_congr rfl fun j _ ↦ h1 j, ← Finset.sum_mul,
    Finset.range_eq_Ico, sum_Ico_bump x (Nat.zero_le _)]
  by_cases hx : x ∈ core φ
  · rw [h0 k x hx, mul_zero]
  · have h2 : 0 < infDist x (core φ) :=
      ((isClosed_core hφ).notMem_iff_infDist_pos (core_nonempty hφ)).1 hx
    have h3 := two_lt_bound h2 le_rfl
    have h4 : level φ (bound φ x) x = 1 := min_eq_left (le_max_of_le_right (by linarith))
    have h5 : level φ 0 x = 0 := by simp [level]
    rw [h4, h5, sub_zero, one_mul]

end Unpack

end TopologyByExample.OpenProblems.Resolved.ShrinkingCopies

end

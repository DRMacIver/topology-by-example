/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Algebra.InfiniteSum.Defs
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith

/-!
# Arranging the components of a compact space along a line

Let `X` be a space with countably many distinguished components `K`, such that the complement of
each of them is the disjoint union of two open sets, a left and a right part, and such that there
is a continuous function which is `0` on the left part and `1` on the right part. If the clopen sets
separate the components, then there is a continuous function on `X` which arranges the components
along a line in such a way that, for each distinguished component `K`, the points close to `K` in
the left part precede `K` and the points close to `K` in the right part follow `K`.

We construct an expansion with three digits by successive partitions into clopen sets. In each step
a member of the partition which contains distinguished components is divided in such a way that the
first distinguished component in it lies in the middle part. The function is the sum of the number
with these digits and of the functions belonging to the distinguished components.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.ComponentOrder

variable {X : Type} [TopologicalSpace X]

/-- A component with a left part and a right part, and a function which is `0` on the left part and
`1` on the right part. -/
structure Split (X : Type) [TopologicalSpace X] where
  /-- The component. -/
  K : Set X
  /-- The left part. -/
  L : Set X
  /-- The right part. -/
  R : Set X
  /-- The function. -/
  φ : X → ℝ
  /-- The set is a component. -/
  component : ∃ p, K = connectedComponent p
  /-- The left part is open. -/
  openL : IsOpen L
  /-- The right part is open. -/
  openR : IsOpen R
  /-- The parts cover the complement. -/
  cover : ∀ x, x ∉ K ↔ x ∈ L ∨ x ∈ R
  /-- The parts are disjoint. -/
  disj : Disjoint L R
  /-- The function is continuous. -/
  cont : Continuous φ
  /-- The function has values in the unit interval. -/
  mem : ∀ x, φ x ∈ Icc (0 : ℝ) 1
  /-- The value on the left part. -/
  left : ∀ x ∈ L, φ x = 0
  /-- The value on the right part. -/
  right : ∀ x ∈ R, φ x = 1

theorem Split.preconnected (D : Split X) : IsPreconnected D.K := by
  obtain ⟨p, hp⟩ := D.component
  exact hp ▸ isPreconnected_connectedComponent

theorem Split.eq_component (D : Split X) {x : X} (hx : x ∈ D.K) : D.K = connectedComponent x := by
  obtain ⟨p, hp⟩ := D.component
  rw [hp] at hx ⊢
  exact connectedComponent_eq hx

section

open Classical in
/-- The side of the set `C` which contains the component. -/
noncomputable def side (D : Split X) (C : Set X) : Set X := if D.K ⊆ C then C else Cᶜ

theorem isClopen_side (D : Split X) {C : Set X} (hC : IsClopen C) : IsClopen (side D C) := by
  unfold side
  split_ifs
  · exact hC
  · exact hC.compl

theorem subset_side (D : Split X) {C : Set X} (hC : IsClopen C) : D.K ⊆ side D C := by
  unfold side
  split_ifs with h
  · exact h
  · intro x hx hxC
    exact h (D.preconnected.subset_isClopen hC ⟨x, hx, hxC⟩)

theorem side_eq_or (D : Split X) (C : Set X) :
    (∀ x, x ∈ side D C ↔ x ∈ C) ∨ ∀ x, x ∈ side D C ↔ x ∉ C := by
  unfold side
  split_ifs
  · exact .inl fun _ ↦ Iff.rfl
  · exact .inr fun _ ↦ Iff.rfl

variable (D : ℕ → Split X) (C : ℕ → Set X)

open Classical in
/-- The digit of a point in a member `W` of the partition. -/
noncomputable def dig (W U : Set X) (y : X) : ℕ :=
  if h : ∃ i, ((D i).K ∩ W).Nonempty then
    if y ∈ side (D (Nat.find h)) U then 1 else if y ∈ (D (Nat.find h)).L then 0 else 2
  else if y ∈ U then 0 else 2

theorem dig_le (W U : Set X) (y : X) : dig D W U y ≤ 2 := by
  unfold dig
  split_ifs <;> omega

theorem dig_none {W : Set X} (h : ¬ ∃ i, ((D i).K ∩ W).Nonempty) (U : Set X) (y : X) :
    (y ∈ U → dig D W U y = 0) ∧ (y ∉ U → dig D W U y = 2) := by
  unfold dig
  rw [dite_eq_right h]
  exact ⟨fun h ↦ ite_eq_left h, fun h ↦ ite_eq_right h⟩

theorem dig_some {W : Set X} {i : ℕ} (hi : ((D i).K ∩ W).Nonempty)
    (hi' : ∀ j < i, ¬ ((D j).K ∩ W).Nonempty) (U : Set X) (y : X) :
    (y ∈ side (D i) U → dig D W U y = 1) ∧
    (y ∉ side (D i) U → y ∈ (D i).L → dig D W U y = 0) ∧
    (y ∉ side (D i) U → y ∈ (D i).R → dig D W U y = 2) := by
  classical
  have h : ∃ i, ((D i).K ∩ W).Nonempty := ⟨i, hi⟩
  have h1 : Nat.find h = i := (Nat.find_eq_iff h).2 ⟨hi, hi'⟩
  unfold dig
  rw [dite_eq_left h, h1]
  refine ⟨fun h ↦ ite_eq_left h, fun h h2 ↦ ?_, fun h h2 ↦ ?_⟩
  · rw [ite_eq_right h, ite_eq_left h2]
  · rw [ite_eq_right h, ite_eq_right fun h3 ↦ (D i).disj.le_bot ⟨h3, h2⟩]

theorem exists_first {W : Set X} (h : ∃ i, ((D i).K ∩ W).Nonempty) :
    ∃ i, ((D i).K ∩ W).Nonempty ∧ ∀ j < i, ¬ ((D j).K ∩ W).Nonempty := by
  classical
  exact ⟨Nat.find h, Nat.find_spec h, fun j hj ↦ Nat.find_min h hj⟩

theorem isOpen_dig (W : Set X) {U : Set X} (hU : IsClopen U) (k : ℕ) :
    IsOpen {y | dig D W U y = k} := by
  rw [isOpen_iff_mem_nhds]
  rintro y rfl
  by_cases h : ∃ i, ((D i).K ∩ W).Nonempty
  · obtain ⟨i, hi, hi'⟩ := exists_first D h
    have key := fun z ↦ dig_some D hi hi' U z
    have hs := isClopen_side (D i) hU
    by_cases h1 : y ∈ side (D i) U
    · filter_upwards [hs.isOpen.mem_nhds h1] with z hz
      exact ((key z).1 hz).trans ((key y).1 h1).symm
    · have h2 : y ∉ (D i).K := fun h' ↦ h1 (subset_side (D i) hU h')
      rcases ((D i).cover y).1 h2 with h3 | h3
      · filter_upwards [hs.compl.isOpen.mem_nhds h1, (D i).openL.mem_nhds h3] with z hz hz'
        exact ((key z).2.1 hz hz').trans ((key y).2.1 h1 h3).symm
      · filter_upwards [hs.compl.isOpen.mem_nhds h1, (D i).openR.mem_nhds h3] with z hz hz'
        exact ((key z).2.2 hz hz').trans ((key y).2.2 h1 h3).symm
  · have key := dig_none D h U
    by_cases h1 : y ∈ U
    · filter_upwards [hU.isOpen.mem_nhds h1] with z hz
      exact ((key z).1 hz).trans ((key y).1 h1).symm
    · filter_upwards [hU.compl.isOpen.mem_nhds h1] with z hz
      exact ((key z).2 hz).trans ((key y).2 h1).symm

/-- The members of the successive partitions. -/
noncomputable def cell : ℕ → X → Set X
  | 0, _ => univ
  | n + 1, x => {y ∈ cell n x | dig D (cell n x) (C n) y = dig D (cell n x) (C n) x}

/-- The digits of a point. -/
noncomputable def digit (n : ℕ) (x : X) : ℕ := dig D (cell D C n x) (C n) x

theorem mem_cell (n : ℕ) (x : X) : x ∈ cell D C n x := by
  induction n with
  | zero => exact mem_univ x
  | succ n ih => exact ⟨ih, rfl⟩

theorem cell_eq {n : ℕ} {x y : X} (h : y ∈ cell D C n x) : cell D C n y = cell D C n x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have h1 := ih h.1
    have h2 : dig D (cell D C n x) (C n) y = dig D (cell D C n x) (C n) x := h.2
    ext z
    change z ∈ cell D C n y ∧ _ = _ ↔ z ∈ cell D C n x ∧ _ = _
    rw [h1, h2]

theorem cell_antitone (x : X) : Antitone fun n ↦ cell D C n x :=
  antitone_nat_of_succ_le fun _ _ hy ↦ hy.1

theorem digit_eq {n m : ℕ} (hnm : n < m) {x y : X} (h : y ∈ cell D C m x) :
    digit D C n y = digit D C n x := by
  have h1 : y ∈ cell D C (n + 1) x := cell_antitone D C x hnm h
  unfold digit
  rw [cell_eq D C h1.1]
  exact h1.2

variable (hC : ∀ n, IsClopen (C n))

include hC

theorem isClopen_cell (n : ℕ) (x : X) : IsClopen (cell D C n x) := by
  have h1 : ∀ y, IsOpen (cell D C n y) := by
    intro y
    induction n with
    | zero => exact isOpen_univ
    | succ n ih => exact ih.inter (isOpen_dig D _ (hC n) _)
  refine ⟨⟨isOpen_iff_mem_nhds.2 fun y hy ↦ mem_of_superset ((h1 y).mem_nhds (mem_cell D C n y))
    fun z hz hzx ↦ hy ?_⟩, h1 x⟩
  rw [← cell_eq D C hzx, cell_eq D C hz]
  exact mem_cell D C n y

theorem component_subset_cell (n : ℕ) (x : X) : connectedComponent x ⊆ cell D C n x :=
  (isClopen_cell D C hC n x).connectedComponent_subset (mem_cell D C n x)

theorem continuous_digit (n : ℕ) : Continuous fun x ↦ (digit D C n x : ℝ) := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  refine (continuousAt_const (y := (digit D C n x : ℝ))).congr ?_
  filter_upwards [(isClopen_cell D C hC (n + 1) x).isOpen.mem_nhds (mem_cell D C _ x)] with y hy
  rw [digit_eq D C (Nat.lt_succ_self n) hy]

variable (hsep : ∀ x y, y ∉ connectedComponent x → ∃ n, x ∈ C n ∧ y ∉ C n)

include hsep

theorem exists_digit_ne {x y : X} (h : y ∉ connectedComponent x) :
    ∃ n, y ∈ cell D C n x ∧ digit D C n y ≠ digit D C n x := by
  classical
  obtain ⟨m, hx, hy⟩ := hsep x y h
  by_cases hm : y ∈ cell D C m x
  · refine ⟨m, hm, ?_⟩
    unfold digit
    rw [cell_eq D C hm]
    generalize cell D C m x = W
    by_cases h' : ∃ i, ((D i).K ∩ W).Nonempty
    · obtain ⟨i, hi, hi'⟩ := exists_first D h'
      have key := fun z ↦ dig_some D hi hi' (C m) z
      have h1 : ∀ z, z ∉ side (D i) (C m) → dig D W (C m) z ≠ 1 := by
        intro z hz
        rcases ((D i).cover z).1 fun h' ↦ hz (subset_side (D i) (hC m) h') with h3 | h3
        · rw [(key z).2.1 hz h3]
          omega
        · rw [(key z).2.2 hz h3]
          omega
      rcases side_eq_or (D i) (C m) with h2 | h2
      · rw [(key x).1 ((h2 x).2 hx)]
        exact h1 y fun h ↦ hy ((h2 y).1 h)
      · rw [(key y).1 ((h2 y).2 hy)]
        exact (h1 x fun h ↦ (h2 x).1 h hx).symm
    · rw [(dig_none D h' _ _).1 hx, (dig_none D h' _ _).2 hy]
      omega
  · have hex : ∃ m, y ∉ cell D C m x := ⟨m, hm⟩
    have h1 := Nat.find_spec hex
    obtain ⟨n, hn⟩ : ∃ n, Nat.find hex = n + 1 := by
      refine Nat.exists_eq_succ_of_ne_zero fun h0 ↦ ?_
      rw [h0] at h1
      exact h1 (mem_univ y)
    have h2 : y ∈ cell D C n x := not_not.1 (Nat.find_min hex (by omega))
    refine ⟨n, h2, fun h3 ↦ h1 ?_⟩
    rw [hn]
    refine ⟨h2, ?_⟩
    unfold digit at h3
    rwa [cell_eq D C h2] at h3

theorem digit_near {j : ℕ} {k : X} (hk : k ∈ (D j).K) : ∃ n₀, ∀ n, n₀ ≤ n → ∃ i,
    (D i).K = (D j).K ∧ ((D i).K ∩ cell D C n k).Nonempty ∧
      ∀ l < i, ¬ ((D l).K ∩ cell D C n k).Nonempty := by
  have h1 : ∀ i, ∃ n, (D i).K ≠ (D j).K → ¬ ((D i).K ∩ cell D C n k).Nonempty := by
    intro i
    by_cases hi : (D i).K = (D j).K
    · exact ⟨0, fun h ↦ (h hi).elim⟩
    · obtain ⟨p, hp⟩ := (D i).component
      have h2 : p ∉ connectedComponent k := by
        intro h
        apply hi
        rw [hp, (D j).eq_component hk, connectedComponent_eq h]
      obtain ⟨n, hn, hn'⟩ := exists_digit_ne D C hC hsep h2
      refine ⟨n + 1, fun _ hne ↦ hn' (digit_eq D C (Nat.lt_succ_self n) ?_)⟩
      exact (D i).preconnected.subset_isClopen (isClopen_cell D C hC _ k) hne
        (hp ▸ mem_connectedComponent)
  choose N hN using h1
  refine ⟨(Finset.range (j + 1)).sup N, fun n hn ↦ ?_⟩
  have h2 : ((D j).K ∩ cell D C n k).Nonempty := ⟨k, hk, mem_cell D C n k⟩
  obtain ⟨i, hi, hi'⟩ := exists_first D ⟨j, h2⟩
  refine ⟨i, ?_, hi, hi'⟩
  by_contra hne
  have hij : i ≤ j := not_lt.1 fun h ↦ hi' j h h2
  refine hN i hne (hi.mono (inter_subset_inter_right _ (cell_antitone D C k ?_)))
  exact (Finset.le_sup (f := N) (Finset.mem_range.2 (Nat.lt_succ_of_le hij))).trans hn

omit hC hsep

/-- The number with the given digits. -/
noncomputable def num (x : X) : ℝ := ∑' n, (digit D C n x : ℝ) * (1 / 4) ^ (n + 1)

theorem summable_bound : Summable fun n : ℕ ↦ (2 : ℝ) * (1 / 4) ^ (n + 1) :=
  (((summable_geometric_of_lt_one (r := (1 / 4 : ℝ)) (by norm_num) (by norm_num)).comp_injective
    (add_left_injective 1)).mul_left 2)

theorem digit_bound (n : ℕ) (x : X) : (0 : ℝ) ≤ digit D C n x ∧ (digit D C n x : ℝ) ≤ 2 :=
  ⟨Nat.cast_nonneg _, by exact_mod_cast dig_le D _ _ x⟩

theorem summable_num (x : X) : Summable fun n ↦ (digit D C n x : ℝ) * (1 / 4) ^ (n + 1) :=
  Summable.of_nonneg_of_le (fun n ↦ mul_nonneg (digit_bound D C n x).1 (by positivity))
    (fun n ↦ mul_le_mul_of_nonneg_right (digit_bound D C n x).2 (by positivity)) summable_bound

include hC in
theorem continuous_num : Continuous (num D C) := by
  refine continuous_tsum (fun n ↦ (continuous_digit D C hC n).mul continuous_const) summable_bound
    fun n x ↦ ?_
  rw [Real.norm_of_nonneg (mul_nonneg (digit_bound D C n x).1 (by positivity))]
  exact mul_le_mul_of_nonneg_right (digit_bound D C n x).2 (by positivity)

theorem num_lt {n : ℕ} {x y : X} (h : y ∈ cell D C n x)
    (hlt : digit D C n x < digit D C n y) : num D C x < num D C y := by
  have h1 := (summable_num D C x).sum_add_tsum_nat_add (n + 1)
  have h2 := (summable_num D C y).sum_add_tsum_nat_add (n + 1)
  have h3 : (0 : ℝ) ≤ ∑' i, (digit D C (i + (n + 1)) y : ℝ) * (1 / 4) ^ (i + (n + 1) + 1) :=
    tsum_nonneg fun i ↦ mul_nonneg (digit_bound D C _ y).1 (by positivity)
  have h4 : ∑' i, (digit D C (i + (n + 1)) x : ℝ) * (1 / 4) ^ (i + (n + 1) + 1) ≤
      2 / 3 * (1 / 4) ^ (n + 1) := by
    have hg := hasSum_geometric_of_lt_one (r := (1 / 4 : ℝ)) (by norm_num) (by norm_num)
    have hg' := hg.mul_left (2 * (1 / 4 : ℝ) ^ (n + 2))
    have h5 : ∑' i, (digit D C (i + (n + 1)) x : ℝ) * (1 / 4) ^ (i + (n + 1) + 1) ≤
        ∑' i, 2 * (1 / 4 : ℝ) ^ (n + 2) * (1 / 4) ^ i := by
      refine Summable.tsum_le_tsum (fun i ↦ ?_)
        ((summable_nat_add_iff (n + 1)).2 (summable_num D C x)) hg'.summable
      calc (digit D C (i + (n + 1)) x : ℝ) * (1 / 4) ^ (i + (n + 1) + 1)
          ≤ 2 * (1 / 4) ^ (i + (n + 1) + 1) :=
            mul_le_mul_of_nonneg_right (digit_bound D C _ x).2 (by positivity)
        _ = 2 * (1 / 4 : ℝ) ^ (n + 2) * (1 / 4) ^ i := by ring
    refine h5.trans_eq (hg'.tsum_eq.trans ?_)
    ring
  have h6 : ∑ i ∈ Finset.range n, (digit D C i x : ℝ) * (1 / 4) ^ (i + 1) =
      ∑ i ∈ Finset.range n, (digit D C i y : ℝ) * (1 / 4) ^ (i + 1) :=
    Finset.sum_congr rfl fun i hi ↦ by rw [digit_eq D C (Finset.mem_range.1 hi) h]
  rw [Finset.sum_range_succ] at h1 h2
  have h7 : (digit D C n x : ℝ) + 1 ≤ digit D C n y := by exact_mod_cast hlt
  have h8 : (0 : ℝ) < (1 / 4) ^ (n + 1) := by positivity
  have h9 := mul_le_mul_of_nonneg_right h7 h8.le
  unfold num
  rw [← h1, ← h2, h6]
  linarith

include hC in
theorem num_eq {x y : X} (h : y ∈ connectedComponent x) : num D C y = num D C x := by
  unfold num
  refine tsum_congr fun n ↦ ?_
  rw [digit_eq D C (Nat.lt_succ_self n) (component_subset_cell D C hC (n + 1) x h)]

include hC hsep in
theorem num_ne {x y : X} (h : y ∉ connectedComponent x) : num D C y ≠ num D C x := by
  obtain ⟨n, hn, hn'⟩ := exists_digit_ne D C hC hsep h
  rcases lt_or_gt_of_ne hn' with h1 | h1
  · exact (num_lt D C (cell_eq D C hn ▸ mem_cell D C n x) h1).ne
  · exact (num_lt D C hn h1).ne'

include hC hsep in
/-- The points close to a distinguished component are arranged as prescribed. -/
theorem num_near (hD : ∀ i j, (D i).K = (D j).K → D i = D j) {j : ℕ} {k : X}
    (hk : k ∈ (D j).K) : ∀ᶠ x in 𝓝 k, (x ∈ (D j).L → num D C x < num D C k) ∧
      (x ∈ (D j).R → num D C k < num D C x) := by
  obtain ⟨n₀, hn₀⟩ := digit_near D C hC hsep hk
  filter_upwards [(isClopen_cell D C hC n₀ k).isOpen.mem_nhds (mem_cell D C _ k)] with x hx
  have key : x ∉ (D j).K → ∃ n, x ∈ cell D C n k ∧ digit D C n k = 1 ∧
      (x ∈ (D j).L → digit D C n x = 0) ∧ (x ∈ (D j).R → digit D C n x = 2) := by
    intro hxK
    rw [(D j).eq_component hk] at hxK
    obtain ⟨n, hn, hne⟩ := exists_digit_ne D C hC hsep hxK
    have hnn : n₀ ≤ n := not_lt.1 fun h ↦ hne (digit_eq D C h hx)
    obtain ⟨i, hi, hi1, hi2⟩ := hn₀ n hnn
    have h1 : digit D C n k = 1 :=
      (dig_some D hi1 hi2 (C n) k).1 (subset_side (D i) (hC n) (hi ▸ hk))
    have h2 := dig_some D hi1 hi2 (C n) x
    have h3 : digit D C n x = dig D (cell D C n k) (C n) x := by
      unfold digit
      rw [cell_eq D C hn]
    have h4 : x ∉ side (D i) (C n) := fun h ↦ hne (by rw [h1, h3, h2.1 h])
    rw [hD i j hi] at h4 h2
    exact ⟨n, hn, h1, fun h ↦ h3.trans (h2.2.1 h4 h), fun h ↦ h3.trans (h2.2.2 h4 h)⟩
  refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨n, hn, h1, h2, -⟩ := key (((D j).cover x).2 (.inl h))
    exact num_lt D C (cell_eq D C hn ▸ mem_cell D C n k) (by rw [h1, h2 h]; omega)
  · obtain ⟨n, hn, h1, -, h2⟩ := key (((D j).cover x).2 (.inr h))
    exact num_lt D C hn (by rw [h1, h2 h]; omega)

/-- A point of a distinguished component. -/
noncomputable def pt (j : ℕ) : X := (D j).component.choose

theorem pt_mem (j : ℕ) : pt D j ∈ (D j).K := by
  have h : (D j).K = connectedComponent (pt D j) := (D j).component.choose_spec
  rw [h]
  exact mem_connectedComponent

open Classical in
/-- The function of a distinguished component, arranged along the line. -/
noncomputable def step (j : ℕ) (x : X) : ℝ :=
  if x ∈ (D j).K then (D j).φ x else if num D C x < num D C (pt D j) then 0 else 1

theorem step_mem (j : ℕ) (x : X) : step D C j x ∈ Icc (0 : ℝ) 1 := by
  unfold step
  split_ifs
  · exact (D j).mem x
  · exact ⟨le_rfl, zero_le_one⟩
  · exact ⟨zero_le_one, le_rfl⟩

theorem step_of_mem {j : ℕ} {x : X} (h : x ∈ (D j).K) : step D C j x = (D j).φ x :=
  ite_eq_left h

theorem step_of_lt {j : ℕ} {x : X} (h : x ∉ (D j).K) (hx : num D C x < num D C (pt D j)) :
    step D C j x = 0 := by
  unfold step
  rw [ite_eq_right h, ite_eq_left hx]

theorem step_of_gt {j : ℕ} {x : X} (h : x ∉ (D j).K) (hx : num D C (pt D j) < num D C x) :
    step D C j x = 1 := by
  unfold step
  rw [ite_eq_right h, ite_eq_right hx.not_gt]

include hC in
theorem num_of_mem {j : ℕ} {x : X} (h : x ∈ (D j).K) : num D C x = num D C (pt D j) := by
  refine num_eq D C hC ?_
  rw [← (D j).eq_component (pt_mem D j)]
  exact h

include hC hsep in
theorem num_of_notMem {j : ℕ} {x : X} (h : x ∉ (D j).K) : num D C x ≠ num D C (pt D j) := by
  refine num_ne D C hC hsep ?_
  rw [← (D j).eq_component (pt_mem D j)]
  exact h

include hC hsep in
theorem continuous_step (hD : ∀ i j, (D i).K = (D j).K → D i = D j)
    (hcl : ∀ j, IsClosed (D j).K) (j : ℕ) : Continuous (step D C j) := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  have hn := continuous_num D C hC
  by_cases hx : x ∈ (D j).K
  · refine (D j).cont.continuousAt.congr ?_
    filter_upwards [num_near D C hC hsep hD hx] with y hy
    rw [num_of_mem D C hC hx] at hy
    by_cases hyK : y ∈ (D j).K
    · exact (step_of_mem D C hyK).symm
    · rcases ((D j).cover y).1 hyK with h | h
      · rw [(D j).left y h, step_of_lt D C hyK (hy.1 h)]
      · rw [(D j).right y h, step_of_gt D C hyK (hy.2 h)]
  · rcases lt_or_gt_of_ne (num_of_notMem D C hC hsep hx) with h | h
    · refine (continuousAt_const (y := (0 : ℝ))).congr ?_
      filter_upwards [(hcl j).isOpen_compl.mem_nhds hx,
        (isOpen_lt hn continuous_const).mem_nhds h] with y hy hy'
      exact (step_of_lt D C hy hy').symm
    · refine (continuousAt_const (y := (1 : ℝ))).congr ?_
      filter_upwards [(hcl j).isOpen_compl.mem_nhds hx,
        (isOpen_lt continuous_const hn).mem_nhds h] with y hy hy'
      exact (step_of_gt D C hy hy').symm

include hC hsep in
theorem step_le {j : ℕ} {x y : X} (h : num D C x < num D C y) : step D C j x ≤ step D C j y := by
  by_cases hx : x ∈ (D j).K
  · rw [num_of_mem D C hC hx] at h
    rw [step_of_gt D C (fun hy ↦ h.ne' (num_of_mem D C hC hy)) h]
    exact (step_mem D C j x).2
  · rcases lt_or_gt_of_ne (num_of_notMem D C hC hsep hx) with h1 | h1
    · rw [step_of_lt D C hx h1]
      exact (step_mem D C j y).1
    · rw [step_of_gt D C (fun hy ↦ (h1.trans h).ne' (num_of_mem D C hC hy)) (h1.trans h)]
      exact (step_mem D C j x).2

theorem step_eq {j : ℕ} {x y : X} (h : num D C x = num D C y) (hx : x ∉ (D j).K)
    (hy : y ∉ (D j).K) : step D C j x = step D C j y := by
  unfold step
  rw [ite_eq_right hx, ite_eq_right hy, h]

/-- The function which arranges all points along a line. -/
noncomputable def line (x : X) : ℝ := num D C x + ∑' j, (1 / 2 : ℝ) ^ j * step D C j x

theorem summable_step (x : X) : Summable fun j ↦ (1 / 2 : ℝ) ^ j * step D C j x :=
  Summable.of_nonneg_of_le (fun j ↦ mul_nonneg (by positivity) (step_mem D C j x).1)
    (fun j ↦ mul_le_of_le_one_right (by positivity) (step_mem D C j x).2) summable_geometric_two

include hC hsep in
theorem line_lt {x y : X} (h : num D C x < num D C y) : line D C x < line D C y :=
  add_lt_add_of_lt_of_le h (Summable.tsum_le_tsum (fun j ↦ mul_le_mul_of_nonneg_left
    (step_le D C hC hsep h) (by positivity)) (summable_step D C x) (summable_step D C y))

include hC hsep in
/-- The function which arranges the components along a line, vanishes on the first distinguished
component, and is injective outside of it. -/
theorem exists_line [CompactSpace X] (hD : ∀ i j, (D i).K = (D j).K → D i = D j)
    (hinj : ∀ x y, x ∉ (D 0).K → y ∈ connectedComponent x → x ≠ y →
      ∃ j, x ∈ (D j).K ∧ InjOn (D j).φ (D j).K)
    (h0 : (D 0).L = ∅) (h1 : ∀ x, (D 0).φ x = 1) :
    ∃ H : X → ℝ, Continuous H ∧ (∀ x ∈ (D 0).K, H x = 0) ∧ (∀ x ∉ (D 0).K, 0 < H x) ∧
      InjOn H (D 0).Kᶜ ∧ ∀ x, H x ≤ 1 := by
  have hcl : ∀ j, IsClosed (D j).K := fun j ↦ by
    rw [(D j).eq_component (pt_mem D j)]
    exact isClosed_connectedComponent
  have hc : Continuous (line D C) := by
    refine (continuous_num D C hC).add (continuous_tsum (fun j ↦ continuous_const.mul
      (continuous_step D C hC hsep hD hcl j)) summable_geometric_two fun j x ↦ ?_)
    rw [Real.norm_of_nonneg (mul_nonneg (by positivity) (step_mem D C j x).1)]
    exact mul_le_of_le_one_right (by positivity) (step_mem D C j x).2
  let k := pt D 0
  have hk : k ∈ (D 0).K := pt_mem D 0
  have h2 : ∀ x ∈ (D 0).K, line D C x = line D C k := by
    intro x hx
    unfold line
    rw [num_of_mem D C hC hx]
    refine congrArg _ (tsum_congr fun j ↦ ?_)
    by_cases hj : (D j).K = (D 0).K
    · have h3 := hD j 0 hj
      rw [step_of_mem D C (hj ▸ hx), step_of_mem D C (hj ▸ hk), h3, h1, h1]
    · have h3 : ∀ y ∈ (D 0).K, y ∉ (D j).K := fun y hy hy' ↦
        hj (((D j).eq_component hy').trans ((D 0).eq_component hy).symm)
      rw [step_eq D C (num_of_mem D C hC hx) (h3 x hx) (h3 k hk)]
  have h3 : ∀ x ∉ (D 0).K, line D C k < line D C x := by
    intro x hx
    refine line_lt D C hC hsep ?_
    have hx' := hx
    rw [(D 0).eq_component hk] at hx'
    obtain ⟨n, hn, hne⟩ := exists_digit_ne D C hC hsep hx'
    have h4 : ((D 0).K ∩ cell D C n k).Nonempty := ⟨k, hk, mem_cell D C n k⟩
    have h5 := dig_some D h4 (fun j hj ↦ (Nat.not_lt_zero j hj).elim) (C n)
    have h6 : digit D C n k = 1 := (h5 k).1 (subset_side (D 0) (hC n) hk)
    have h7 : digit D C n x = dig D (cell D C n k) (C n) x := by
      unfold digit
      rw [cell_eq D C hn]
    have h8 : x ∉ side (D 0) (C n) := fun h ↦ hne (by rw [h6, h7, (h5 x).1 h])
    have h9 : x ∈ (D 0).R := (((D 0).cover x).1 hx).resolve_left (h0 ▸ notMem_empty x)
    exact num_lt D C hn (by rw [h6, h7, (h5 x).2.2 h8 h9]; omega)
  have h4 : InjOn (line D C) (D 0).Kᶜ := by
    have key : ∀ x y, x ∉ (D 0).K → y ∈ connectedComponent x → ∀ j, x ∈ (D j).K →
        (D j).φ x < (D j).φ y → line D C x < line D C y := by
      intro x y hx hxy j hj hlt
      have hyj : y ∈ (D j).K := (D j).eq_component hj ▸ hxy
      have h5 : num D C x = num D C y := (num_eq D C hC hxy).symm
      unfold line
      rw [h5]
      refine add_lt_add_of_le_of_lt le_rfl (Summable.tsum_lt_tsum (i := j) (fun i ↦ ?_) ?_
        (summable_step D C x) (summable_step D C y))
      · refine mul_le_mul_of_nonneg_left ?_ (by positivity)
        by_cases hi : x ∈ (D i).K
        · have h6 := hD i j (((D i).eq_component hi).trans ((D j).eq_component hj).symm)
          rw [step_of_mem D C hi, step_of_mem D C (h6 ▸ hyj), h6]
          exact hlt.le
        · refine (step_eq D C h5 hi fun hy ↦ hi ?_).le
          rw [(D i).eq_component hy, ← connectedComponent_eq hxy]
          exact mem_connectedComponent
      · refine mul_lt_mul_of_pos_left ?_ (by positivity)
        rwa [step_of_mem D C hj, step_of_mem D C hyj]
    intro x hx y hy hxy
    by_contra hne
    by_cases hc : y ∈ connectedComponent x
    · obtain ⟨j, hj, hφ⟩ := hinj x y hx hc hne
      have hyj : y ∈ (D j).K := (D j).eq_component hj ▸ hc
      rcases lt_or_gt_of_ne fun h ↦ hne (hφ hj hyj h) with h | h
      · exact (key x y hx hc j hj h).ne hxy
      · exact (key y x hy (connectedComponent_eq hc ▸ mem_connectedComponent) j hyj h).ne'
          hxy
    · rcases lt_or_gt_of_ne (num_ne D C hC hsep hc) with h | h
      · exact (line_lt D C hC hsep h).ne' hxy
      · exact (line_lt D C hC hsep h).ne hxy
  obtain ⟨B, hB⟩ := (isCompact_range hc).bddAbove
  have hB' : ∀ x, line D C x ≤ B := fun x ↦ hB ⟨x, rfl⟩
  have hpos : 0 < B - line D C k + 1 := by linarith [hB' k]
  refine ⟨fun x ↦ (line D C x - line D C k) / (B - line D C k + 1),
    (hc.sub continuous_const).div_const _, fun x hx ↦ ?_, fun x hx ↦ ?_, fun x hx y hy hxy ↦ ?_,
    fun x ↦ ?_⟩
  · change (line D C x - line D C k) / _ = 0
    rw [h2 x hx, sub_self, zero_div]
  · exact div_pos (sub_pos.2 (h3 x hx)) hpos
  · exact h4 hx hy (sub_left_injective ((div_left_inj₀ hpos.ne').1 hxy))
  · rw [div_le_one hpos]
    linarith [hB' x]

end

end TopologyByExample.OpenProblems.Resolved.ComponentOrder

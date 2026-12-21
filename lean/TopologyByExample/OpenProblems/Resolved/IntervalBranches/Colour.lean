/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.IntervalBranches.Chart

/-!
# Reading the coordinates off a branch by a weighted distance

At a node `t` off a branch, compare the coordinates the branch has already
assigned to the ancestors of `t` with the values prescribed by `t`. A weighted sum
of the differences, the *gap*, is positive exactly off the branch. The coordinate at
`t` is a continuous function of the gap, obtained by interpolating a sequence of
labels at the reciprocals of the natural numbers. As the gap tends to zero, this
function passes through the labels infinitely often.

The coordinates depend continuously on finitely many coordinates along the path,
using only levels where the path still agrees with the node. This gives a chart in
the sense of `IntervalBranches.Chart`, hence a compact connected Hausdorff space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Function TopologicalSpace Topology

namespace TopologyByExample.IntervalSplitting

/-- The ancestor of a node at a specified earlier level. -/
def ancestor (t : Node) (j : Iio t.1) : Node :=
  ⟨j.val, fun k ↦ t.2 ⟨k.val, lt_trans (mem_Iio.mp k.property) (mem_Iio.mp j.property)⟩⟩

/-- The branch agrees with the node at all levels below `k`. -/
def Agrees (x : Branch) (t : Node) (k : OmegaOne) : Prop :=
  ∀ i : Iio t.1, i.val < k → x.val i.val = t.2 i

theorem path_eq_iff_agrees {x : Branch} {t : Node} : path x t.1 = t ↔ Agrees x t t.1 := by
  rcases t with ⟨i, s⟩
  constructor
  · intro h j _
    have hs : (fun j : Iio i ↦ x.val j.val) = s := eq_of_heq (Sigma.mk.inj h).2
    exact congrFun hs j
  · intro h
    exact congrArg (Sigma.mk i) (funext fun j ↦ h j j.property)

theorem path_eq_ancestor {x : Branch} {t : Node} {j : Iio t.1} (h : Agrees x t j.val) :
    path x j.val = ancestor t j :=
  congrArg (Sigma.mk j.val) (funext fun k ↦ h ⟨k.val, _⟩ k.property)

theorem agrees_ancestor {x : Branch} {t : Node} {j : Iio t.1} {k : OmegaOne}
    (h : Agrees x (ancestor t j) k) (hk : k ≤ j.val) : Agrees x t k :=
  fun i hi ↦ h ⟨i.val, lt_of_lt_of_le hi hk⟩ hi

theorem ancestor_agrees {x : Branch} {t : Node} {j : Iio t.1} {k : OmegaOne}
    (h : Agrees x t k) : Agrees x (ancestor t j) k :=
  fun i hi ↦ h ⟨i.val, _⟩ hi

/-- The first level where an off-path node leaves the branch. -/
theorem exists_divergence {x : Branch} {t : Node} (h : path x t.1 ≠ t) :
    ∃ j : Iio t.1, Agrees x t j.val ∧ x.val j.val ≠ t.2 j := by
  let S := {j : Iio t.1 | x.val j.val ≠ t.2 j}
  have hs : S.Nonempty := by
    by_contra hn
    exact h (path_eq_iff_agrees.mpr fun j _ ↦ by_contra fun hj ↦ hn ⟨j, hj⟩)
  let j := wellFounded_lt.min S hs
  refine ⟨j, fun k hk ↦ ?_, wellFounded_lt.min_mem S hs⟩
  exact by_contra fun hne ↦ wellFounded_lt.not_lt_min S (show k ∈ S from hne) hk

/-! ### Interpolating labels -/

/-- A tent of height one supported on `(-1, 1)`. -/
def tent (w : ℝ) : ℝ := max 0 (1 - |w|)

theorem continuous_tent : Continuous tent :=
  continuous_const.max (continuous_const.sub continuous_abs)

theorem tent_eq_zero {w : ℝ} (h : 1 ≤ |w|) : tent w = 0 :=
  max_eq_left (by linarith)

/-- Piecewise linear interpolation of the labels at the natural numbers. -/
def interp (lab : ℕ → unitInterval) (v : ℝ) : ℝ := ∑ᶠ n : ℕ, (lab n : ℝ) * tent (v - n)

theorem continuous_interp (lab : ℕ → unitInterval) : Continuous (interp lab) := by
  apply continuous_finsum
  · exact fun n ↦ continuous_const.mul (continuous_tent.comp (continuous_id.sub continuous_const))
  intro v
  refine ⟨Ioo (v - 1) (v + 1), Ioo_mem_nhds (by linarith) (by linarith), ?_⟩
  apply (finite_Iio (⌈v⌉₊ + 2)).subset
  rintro n ⟨w, hw, hwv⟩
  have hn : |w - n| < 1 := by
    by_contra hge
    apply hw
    change (lab n : ℝ) * tent (w - n) = 0
    rw [tent_eq_zero (le_of_not_gt hge), mul_zero]
  have hlt := (abs_lt.mp hn).1
  have hv := hwv.2
  have hc := Nat.le_ceil v
  rw [mem_Iio]
  exact_mod_cast (show (n : ℝ) < ⌈v⌉₊ + 2 by linarith)

/-- The interpolation evaluated at the reciprocal of the gap, clamped to the interval. -/
def shape (lab : ℕ → unitInterval) (D : ℝ) : unitInterval :=
  projIcc 0 1 zero_le_one (interp lab D⁻¹)

theorem continuousAt_shape (lab : ℕ → unitInterval) {D : ℝ} (hD : D ≠ 0) :
    ContinuousAt (shape lab) D :=
  continuous_projIcc.continuousAt.comp
    ((continuous_interp lab).continuousAt.comp (continuousAt_inv₀ hD))

/-- Three equal consecutive labels make the interpolation constant between their
outer arguments. -/
theorem interp_eq_of_plateau (lab : ℕ → unitInterval) {n : ℕ} (hn : 1 ≤ n)
    {e : unitInterval} (h₁ : lab (n - 1) = e) (h₂ : lab n = e) (h₃ : lab (n + 1) = e)
    {v : ℝ} (hv : |v - n| < 1) : interp lab v = e := by
  classical
  have hsupp : support (fun m : ℕ ↦ (lab m : ℝ) * tent (v - m)) ⊆
      ↑({n - 1, n, n + 1} : Finset ℕ) := by
    intro m hm
    by_contra hmn
    simp only [Finset.coe_insert, Finset.coe_singleton, mem_insert_iff, mem_singleton_iff,
      not_or] at hmn
    apply hm
    change (lab m : ℝ) * tent (v - m) = 0
    rw [tent_eq_zero, mul_zero]
    have hcase : m + 2 ≤ n ∨ n + 2 ≤ m := by omega
    rcases hcase with hlt | hgt
    · have : (m : ℝ) + 2 ≤ n := by exact_mod_cast hlt
      rw [abs_of_nonneg (by linarith [(abs_lt.mp hv).1])]
      linarith [(abs_lt.mp hv).1]
    · have : (n : ℝ) + 2 ≤ m := by exact_mod_cast hgt
      rw [abs_of_neg (by linarith [(abs_lt.mp hv).2])]
      linarith [(abs_lt.mp hv).2]
  unfold interp
  rw [finsum_eq_sum_of_support_subset _ hsupp]
  have hne₁ : n - 1 ≠ n := by omega
  have hne₂ : n - 1 ≠ n + 1 := by omega
  have hne₃ : n ≠ n + 1 := by omega
  rw [Finset.sum_insert (by simp [hne₁, hne₂]), Finset.sum_insert (by simp),
    Finset.sum_singleton, h₁, h₂, h₃]
  have hc : ((n - 1 : ℕ) : ℝ) = n - 1 := by rw [Nat.cast_sub hn]; simp
  rw [hc]
  push_cast
  have ht : tent (v - (n - 1)) + tent (v - n) + tent (v - (n + 1)) = 1 := by
    unfold tent
    rcases le_total v n with hle | hge
    · rw [abs_of_nonneg (by linarith [(abs_lt.mp hv).1] : (0 : ℝ) ≤ v - (n - 1)),
        abs_of_nonpos (by linarith : v - n ≤ 0), abs_of_neg (by linarith : v - (n + 1) < 0)]
      rw [max_eq_right (by linarith), max_eq_right (by linarith [(abs_lt.mp hv).1]),
        max_eq_left (by linarith)]
      ring
    · rw [abs_of_pos (by linarith : (0 : ℝ) < v - (n - 1)),
        abs_of_nonneg (by linarith : 0 ≤ v - n),
        abs_of_nonpos (by linarith [(abs_lt.mp hv).2] : v - (n + 1) ≤ 0)]
      rw [max_eq_left (by linarith), max_eq_right (by linarith [(abs_lt.mp hv).2]),
        max_eq_right (by linarith [(abs_lt.mp hv).2])]
      ring
  linear_combination (e : ℝ) * ht

/-- On a plateau of three labels the clamped interpolation reads the label. -/
theorem shape_eq_of_plateau (lab : ℕ → unitInterval) {n : ℕ} (hn : 1 ≤ n)
    {e : unitInterval} (h₁ : lab (n - 1) = e) (h₂ : lab n = e) (h₃ : lab (n + 1) = e)
    {D : ℝ} (hD : |D⁻¹ - n| < 1) : shape lab D = e := by
  unfold shape
  rw [interp_eq_of_plateau lab hn h₁ h₂ h₃ hD]
  exact projIcc_val zero_le_one e

/-! ### Weighted sums -/

/-- A weighted sum of values in the unit interval is controlled by finitely many terms. -/
theorem tsum_close {ι : Type*} (w : ι → ℝ) (hw : Summable w) (hw0 : ∀ j, 0 ≤ w j)
    (hw1 : ∑' j, w j ≤ 1) {η : ℝ} (hη : 0 < η) :
    ∃ J : Finset ι, ∀ a b : ι → ℝ, (∀ j, a j ∈ Icc (0 : ℝ) 1) → (∀ j, b j ∈ Icc (0 : ℝ) 1) →
      (∀ j ∈ J, |a j - b j| < η / 2) → |∑' j, w j * a j - ∑' j, w j * b j| < η := by
  classical
  have ht := tendsto_tsum_compl_atTop_zero w
  obtain ⟨J, hJ⟩ := (ht.eventually (gt_mem_nhds (half_pos hη))).exists
  refine ⟨J, fun a b ha hb hab ↦ ?_⟩
  have hsa : Summable fun j ↦ w j * a j := hw.of_nonneg_of_le
    (fun j ↦ mul_nonneg (hw0 j) (ha j).1) (fun j ↦ mul_le_of_le_one_right (hw0 j) (ha j).2)
  have hsb : Summable fun j ↦ w j * b j := hw.of_nonneg_of_le
    (fun j ↦ mul_nonneg (hw0 j) (hb j).1) (fun j ↦ mul_le_of_le_one_right (hw0 j) (hb j).2)
  have hd (j : ι) : |a j - b j| ≤ 1 := by
    rw [abs_le]
    constructor <;> linarith [(ha j).1, (ha j).2, (hb j).1, (hb j).2]
  have hsd : Summable fun j ↦ w j * |a j - b j| := hw.of_nonneg_of_le
    (fun j ↦ mul_nonneg (hw0 j) (abs_nonneg _)) (fun j ↦ mul_le_of_le_one_right (hw0 j) (hd j))
  rw [← hsa.tsum_sub hsb]
  have h₁ : |∑' j, (w j * a j - w j * b j)| ≤ ∑' j, w j * |a j - b j| := by
    have := norm_tsum_le_tsum_norm (f := fun j ↦ w j * a j - w j * b j) (by
      refine hsd.congr fun j ↦ ?_
      rw [Real.norm_eq_abs, ← mul_sub, abs_mul, abs_of_nonneg (hw0 j)])
    simpa only [Real.norm_eq_abs, ← mul_sub, abs_mul, abs_of_nonneg (hw0 _)] using this
  have h₂ : ∑' j, w j * |a j - b j| =
      ∑ j ∈ J, w j * |a j - b j| + ∑' j : ↥((↑J : Set ι)ᶜ), w j * |a j - b j| :=
    (hsd.sum_add_tsum_compl).symm
  have h₃ : ∑ j ∈ J, w j * |a j - b j| ≤ η / 2 := by
    calc ∑ j ∈ J, w j * |a j - b j| ≤ ∑ j ∈ J, w j * (η / 2) :=
          Finset.sum_le_sum fun j hj ↦ mul_le_mul_of_nonneg_left (hab j hj).le (hw0 j)
      _ = (∑ j ∈ J, w j) * (η / 2) := by rw [Finset.sum_mul]
      _ ≤ 1 * (η / 2) := by
          apply mul_le_mul_of_nonneg_right _ (by linarith)
          exact (hw.sum_le_tsum J fun j _ ↦ hw0 j).trans hw1
      _ = η / 2 := one_mul _
  have h₄ : ∑' j : ↥((↑J : Set ι)ᶜ), w j * |a j - b j| ≤ ∑' j : ↥((↑J : Set ι)ᶜ), w j :=
    (hsd.subtype _).tsum_le_tsum (fun j ↦ mul_le_of_le_one_right (hw0 j) (hd j))
      (hw.subtype _)
  have h₅ : ∑' j : {x // x ∉ J}, w j < η / 2 := hJ
  have h₆ : ∑' j : ↥((↑J : Set ι)ᶜ), w j = ∑' j : {x // x ∉ J}, w j := rfl
  linarith

/-! ### The colouring -/

/-- Numberings of the predecessors and the labels used off the branches. -/
structure Colouring where
  /-- At each level, number all earlier levels without repetitions. -/
  num : ∀ i : OmegaOne, Iio i ↪ ℕ
  /-- The labels interpolated at each node. -/
  lab : Node → ℕ → unitInterval

namespace Colouring

variable (D : Colouring)

/-- The weight of an earlier level. -/
def weight (i : OmegaOne) (j : Iio i) : ℝ := (1 / 2) ^ (D.num i j + 1)

theorem weight_pos (i : OmegaOne) (j : Iio i) : 0 < D.weight i j := by
  unfold weight
  positivity

theorem summable_weight (i : OmegaOne) : Summable (D.weight i) := by
  have hg : Summable fun n : ℕ ↦ (1 / 2 : ℝ) ^ (n + 1) := by
    simpa only [pow_succ] using summable_geometric_two.mul_right (1 / 2)
  exact hg.comp_injective (D.num i).injective

theorem tsum_weight_le (i : OmegaOne) : ∑' j, D.weight i j ≤ 1 := by
  have hg : Summable fun n : ℕ ↦ (1 / 2 : ℝ) ^ (n + 1) := by
    simpa only [pow_succ] using summable_geometric_two.mul_right (1 / 2)
  have hv : ∑' n : ℕ, (1 / 2 : ℝ) ^ (n + 1) = 1 := by
    simp only [pow_succ]
    rw [tsum_mul_right, tsum_geometric_two]
    norm_num
  rw [← hv]
  exact (D.summable_weight i).tsum_le_tsum_of_inj (D.num i) (D.num i).injective
    (fun _ _ ↦ by positivity) (fun _ ↦ le_rfl) hg

theorem dist_mem_Icc (a b : unitInterval) : dist a b ∈ Icc (0 : ℝ) 1 := by
  refine ⟨dist_nonneg, ?_⟩
  rw [Subtype.dist_eq, Real.dist_eq, abs_le]
  constructor <;> linarith [unitInterval.nonneg a, unitInterval.le_one a,
    unitInterval.nonneg b, unitInterval.le_one b]

open Classical in
/-- Compute a level from the coordinates at earlier levels. -/
def step (x : Branch) (i : OmegaOne)
    (prev : ∀ j : OmegaOne, j < i → (Iio j → unitInterval) → unitInterval)
    (s : Iio i → unitInterval) : unitInterval :=
  if path x i = ⟨i, s⟩ then x.val i
  else shape (D.lab ⟨i, s⟩)
    (∑' j : Iio i, D.weight i j * dist (prev j.val j.property (ancestor ⟨i, s⟩ j).2) (s j))

/-- Recursion by level on a fixed branch. -/
def row (x : Branch) : ∀ i : OmegaOne, (Iio i → unitInterval) → unitInterval :=
  wellFounded_lt.fix (C := fun i ↦ (Iio i → unitInterval) → unitInterval) (D.step x)

/-- A branch's coordinate at a node. -/
def read (x : Branch) (t : Node) : unitInterval :=
  D.row x t.1 t.2

/-- The weighted distance between the coordinates at the ancestors and the node. -/
def gap (x : Branch) (t : Node) : ℝ :=
  ∑' j : Iio t.1, D.weight t.1 j * dist (D.read x (ancestor t j)) (t.2 j)

open Classical in
theorem read_eq (x : Branch) (t : Node) :
    D.read x t = if path x t.1 = t then x.val t.1 else shape (D.lab t) (D.gap x t) := by
  unfold read row
  rw [wellFounded_lt.fix_eq]
  rfl

/-- Along the branch the coordinates record its actual choices. -/
theorem along (x : Branch) (i : OmegaOne) : D.read x (path x i) = x.val i := by
  rw [read_eq]
  exact ite_eq_left rfl

theorem read_off {x : Branch} {t : Node} (h : path x t.1 ≠ t) :
    D.read x t = shape (D.lab t) (D.gap x t) := by
  rw [read_eq]
  exact ite_eq_right h

theorem summable_gap (x : Branch) (t : Node) :
    Summable fun j : Iio t.1 ↦ D.weight t.1 j * dist (D.read x (ancestor t j)) (t.2 j) :=
  (D.summable_weight t.1).of_nonneg_of_le
    (fun j ↦ mul_nonneg (D.weight_pos _ j).le dist_nonneg)
    (fun j ↦ mul_le_of_le_one_right (D.weight_pos _ j).le (dist_mem_Icc _ _).2)

theorem gap_nonneg (x : Branch) (t : Node) : 0 ≤ D.gap x t :=
  tsum_nonneg fun j ↦ mul_nonneg (D.weight_pos _ j).le dist_nonneg

theorem term_le_gap (x : Branch) (t : Node) (j : Iio t.1) :
    D.weight t.1 j * dist (D.read x (ancestor t j)) (t.2 j) ≤ D.gap x t :=
  (D.summable_gap x t).le_tsum j fun k _ ↦ mul_nonneg (D.weight_pos _ k).le dist_nonneg

/-- Off the branch the gap is positive. -/
theorem gap_pos {x : Branch} {t : Node} (h : path x t.1 ≠ t) : 0 < D.gap x t := by
  obtain ⟨j, hj, hne⟩ := exists_divergence h
  refine lt_of_lt_of_le ?_ (D.term_le_gap x t j)
  refine mul_pos (D.weight_pos _ j) (dist_pos.mpr ?_)
  rw [← path_eq_ancestor hj, D.along]
  exact hne

/-- On the branch the gap vanishes. -/
theorem gap_path (x : Branch) (i : OmegaOne) : D.gap x (path x i) = 0 := by
  unfold gap
  refine (tsum_congr fun j ↦ ?_).trans tsum_zero
  have : ancestor (path x i) j = path x j.val := rfl
  rw [this, D.along]
  simp [path]

theorem path_eq_of_gap {x : Branch} {t : Node} (h : D.gap x t = 0) : path x t.1 = t := by
  by_contra hne
  exact (D.gap_pos hne).ne' h

/-- Coordinates agree when the branches agree wherever the first branch still
follows the node. -/
theorem read_congr (P : OmegaOne → Prop) {x y : Branch} (t : Node)
    (hxy : ∀ i ≤ t.1, P i → x.val i = y.val i)
    (hdiv : ∀ k ≤ t.1, ¬ P k → ¬ Agrees x t k) : D.read x t = D.read y t := by
  rcases t with ⟨i, s⟩
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    let t : Node := ⟨i, s⟩
    change D.read x t = D.read y t
    by_cases hp : path x i = t
    · have ha : ∀ k ≤ i, Agrees x t k := fun k hk j _ ↦
        path_eq_iff_agrees.mp hp j j.property
      have hP : ∀ k ≤ i, P k := fun k hk ↦ by_contra fun h ↦ hdiv k hk h (ha k hk)
      have hy : path y i = t := by
        rw [← hp]
        exact congrArg (Sigma.mk i) (funext fun j ↦ (hxy j.val j.property.le
          (hP _ j.property.le)).symm)
      calc D.read x t = D.read x (path x i) := by rw [hp]
        _ = x.val i := D.along x i
        _ = y.val i := hxy i le_rfl (hP i le_rfl)
        _ = D.read y (path y i) := (D.along y i).symm
        _ = D.read y t := by rw [hy]
    obtain ⟨j, hj, hne⟩ := exists_divergence (t := t) hp
    have hPj : P j.val := by_contra fun h ↦ hdiv j.val j.property.le h hj
    have hy : path y i ≠ t := by
      intro he
      apply hne
      rw [hxy j.val j.property.le hPj]
      exact path_eq_iff_agrees.mp he j j.property
    rw [D.read_off hp, D.read_off hy]
    congr 1
    unfold gap
    refine tsum_congr fun k ↦ ?_
    congr 2
    apply ih k.val k.property (ancestor t k).2
    · exact fun i' hi' hP ↦ hxy i' (hi'.trans k.property.le) hP
    · exact fun k' hk' hP ha ↦ hdiv k' (hk'.trans k.property.le) hP
        (agrees_ancestor (j := k) ha hk')

/-- A coordinate depends only on the levels up to its own. -/
theorem read_low {x y : Branch} {t : Node} (h : ∀ i ≤ t.1, x.val i = y.val i) :
    D.read x t = D.read y t :=
  D.read_congr (fun _ ↦ True) t (fun i hi _ ↦ h i hi) (fun _ _ h ↦ (h trivial).elim)

/-- Off the branch, a coordinate depends only on the earlier levels. -/
theorem read_level {x y : Branch} {t : Node} (h : ∀ i < t.1, x.val i = y.val i)
    (hp : path x t.1 ≠ t) : D.read x t = D.read y t := by
  refine D.read_congr (· < t.1) t (fun i _ hi ↦ h i hi) fun k hk hP ha ↦ hp ?_
  rw [path_eq_iff_agrees]
  have : k = t.1 := le_antisymm hk (le_of_not_gt hP)
  exact this ▸ ha

/-- The gap only depends on the coordinates at the ancestors. -/
theorem gap_congr {x y : Branch} {t : Node}
    (h : ∀ j : Iio t.1, D.read x (ancestor t j) = D.read y (ancestor t j)) :
    D.gap x t = D.gap y t := by
  unfold gap
  exact tsum_congr fun j ↦ by rw [h j]

/-- Finitely many tests along the path, at levels where it still follows the node,
control the gap and the coordinate. -/
theorem read_cont (x : Branch) (t : Node) {ε : ℝ} (hε : 0 < ε) :
    ∃ (F : Finset OmegaOne) (δ : ℝ), 0 < δ ∧ (∀ i ∈ F, i ≤ t.1 ∧ Agrees x t i) ∧
      ∀ y, Tests D.read x F δ y → dist (D.read y t) (D.read x t) < ε := by
  classical
  rcases t with ⟨i, s⟩
  induction i using WellFoundedLT.induction generalizing ε with
  | ind i ih =>
    let t : Node := ⟨i, s⟩
    change ∃ (F : Finset OmegaOne) (δ : ℝ), 0 < δ ∧ (∀ i' ∈ F, i' ≤ t.1 ∧ Agrees x t i') ∧
      ∀ y, Tests D.read x F δ y → dist (D.read y t) (D.read x t) < ε
    by_cases hp : path x i = t
    · refine ⟨{i}, ε, hε, fun i' hi' ↦ ?_, fun y hy ↦ ?_⟩
      · rw [Finset.mem_singleton.mp hi']
        exact ⟨le_rfl, path_eq_iff_agrees.mp hp⟩
      have h := hy i (Finset.mem_singleton_self i)
      rw [hp, ← D.along x i, hp] at h
      exact h
    have hg := D.gap_pos (t := t) hp
    obtain ⟨η, hη, hshape⟩ := Metric.continuousAt_iff.mp
      (continuousAt_shape (D.lab t) hg.ne') ε hε
    have hη' : 0 < min η (D.gap x t) := lt_min hη hg
    obtain ⟨J, hJ⟩ := tsum_close (D.weight i) (D.summable_weight i)
      (fun j ↦ (D.weight_pos i j).le) (D.tsum_weight_le i) hη'
    have hih (j : Iio i) := ih j.val j.property (half_pos hη') (ancestor t j).2
    choose F δ hδ hF hFy using hih
    obtain ⟨δ₀, hδ₀, hle⟩ := exists_pos_le_finset J δ (fun j _ ↦ hδ j)
    refine ⟨J.biUnion F, δ₀, hδ₀, fun i' hi' ↦ ?_, fun y hy ↦ ?_⟩
    · obtain ⟨j, _, hj⟩ := Finset.mem_biUnion.mp hi'
      obtain ⟨h₁, h₂⟩ := hF j i' hj
      exact ⟨h₁.trans j.property.le, agrees_ancestor (t := t) (j := j) h₂ h₁⟩
    have hclose : |D.gap y t - D.gap x t| < min η (D.gap x t) := by
      apply hJ _ _ (fun j ↦ dist_mem_Icc _ _) (fun j ↦ dist_mem_Icc _ _)
      intro j hj
      exact (abs_dist_sub_le _ _ _).trans_lt (hFy j y (hy.mono
        (Finset.subset_biUnion_of_mem F hj) (hle j hj)))
    have hgy : 0 < D.gap y t := by
      have := (abs_lt.mp hclose).1
      have := min_le_right η (D.gap x t)
      linarith
    have hpy : path y i ≠ t := by
      intro he
      have h0 := D.gap_path y i
      rw [he] at h0
      exact hgy.ne' h0
    rw [D.read_off (t := t) hp, D.read_off (t := t) hpy]
    apply hshape
    rw [Real.dist_eq]
    exact hclose.trans_le (min_le_left _ _)

/-- The coordinates read by a colouring form a chart. -/
def chart : Chart where
  read := D.read
  along := D.along
  cont x t _ hε := by
    obtain ⟨F, δ, hδ, _, h⟩ := D.read_cont x t hε
    exact ⟨F, δ, hδ, h⟩
  low _ _ _ h := D.read_low h
  level _ _ _ h hp := D.read_level h hp

end Colouring

end TopologyByExample.IntervalSplitting

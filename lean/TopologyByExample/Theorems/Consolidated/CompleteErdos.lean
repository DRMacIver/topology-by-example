/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.TinyBundle001
public import TopologyByExample.Theorems.SparseTwin021
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.CompleteErdos`

Consolidated from 6 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CompleteErdos/BooleanModel.lean
section _Consolidated_001

/-!
# A Boolean coordinate model in real ℓ²

Each coordinate takes one of two nonnegative values. Simultaneously flipping the
coordinates on which two sequences differ gives an isometric involution exchanging
the sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology
open scoped ENNReal

namespace TopologyByExample

/-- The positive value at coordinate `n`, given by its first unpaired index. -/
def BooleanErdosModel.amplitude (n : ℕ) : ℝ :=
  1 / (((Nat.unpair n).1 + 1 : ℕ) : ℝ)

/-- Real square-summable sequences with two allowed values at each coordinate. -/
abbrev BooleanErdosModel :=
  {x : lp (fun _ : ℕ ↦ ℝ) 2 // ∀ n : ℕ, x n = 0 ∨ x n = BooleanErdosModel.amplitude n}

namespace BooleanErdosModel

/-- The two allowed values at each coordinate are distinct. -/
theorem amplitude_pos (n : ℕ) : 0 < amplitude n := by
  unfold amplitude
  positivity

/-- The model is a closed subspace of real ℓ². -/
theorem isClosed_carrier :
    IsClosed {x : lp (fun _ : ℕ ↦ ℝ) 2 | ∀ n : ℕ, x n = 0 ∨ x n = amplitude n} := by
  have hEq : {x : lp (fun _ : ℕ ↦ ℝ) 2 | ∀ n : ℕ, x n = 0 ∨ x n = amplitude n} =
      ⋂ n : ℕ, (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 n) ⁻¹' ({0, amplitude n} : Set ℝ) := by
    ext x
    simp only [mem_ofPred_eq, mem_iInter, mem_preimage, mem_insert_iff, mem_singleton_iff]
    rfl
  rw [hEq]
  exact isClosed_iInter fun n ↦
    ((finite_singleton (amplitude n)).insert 0).isClosed.preimage
      (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 n).continuous

instance : CompleteSpace BooleanErdosModel := isClosed_carrier.isComplete.completeSpace_coe

/-- Every coordinate evaluation on the model is continuous. -/
theorem continuous_coord (n : ℕ) : Continuous (fun x : BooleanErdosModel ↦ x.val n) :=
  (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 n).continuous.comp continuous_subtypeVal

/-- Every allowed coordinate value is nonnegative. -/
theorem coord_nonneg (x : BooleanErdosModel) (n : ℕ) : 0 ≤ x.val n := by
  rcases x.property n with h | h
  · simp only [h, Std.le_refl]
  · exact h ▸ (amplitude_pos n).le

/-- At a coordinate where two points differ, their values sum to the positive amplitude. -/
theorem add_coords_of_ne {x y : BooleanErdosModel} {n : ℕ}
    (h : x.val n ≠ y.val n) : x.val n + y.val n = amplitude n := by
  rcases x.property n with hx | hx <;> rcases y.property n with hy | hy <;> simp_all

/-- The coordinate formula for the flip. -/
def flipCoord (x y z : BooleanErdosModel) (n : ℕ) : ℝ :=
  if x.val n = y.val n then z.val n else x.val n + y.val n - z.val n

/-- Flip the coordinates where `x` and `y` differ. -/
def flip (x y z : BooleanErdosModel) : BooleanErdosModel := by
  refine ⟨⟨flipCoord x y z, ?_⟩, ?_⟩
  · apply (lp.memℓp (x.val + y.val + z.val)).mono
    intro n
    change ‖flipCoord x y z n‖ ≤ x.val n + y.val n + z.val n
    simp only [flipCoord, Real.norm_eq_abs]
    have hx := coord_nonneg x n
    have hy := coord_nonneg y n
    have hz := coord_nonneg z n
    split_ifs with h
    · rw [abs_of_nonneg hz]
      linarith
    · exact abs_le.2 ⟨by linarith, by linarith⟩
  · intro n
    change flipCoord x y z n = 0 ∨ flipCoord x y z n = amplitude n
    by_cases h : x.val n = y.val n
    · simpa only [flipCoord, h, ↓reduceIte] using z.property n
    · simp only [flipCoord, ite_eq_right h, add_coords_of_ne h]
      rcases z.property n with hz | hz <;> simp [hz]

/-- A coordinate on which the two given points agree is unchanged. -/
theorem flip_apply_eq {x y z : BooleanErdosModel} {n : ℕ}
    (h : x.val n = y.val n) : (flip x y z).val n = z.val n := by
  simp only [flip, flipCoord, h, ↓reduceIte]

/-- A coordinate on which the two given points differ is reflected. -/
theorem flip_apply_of_ne {x y z : BooleanErdosModel} {n : ℕ}
    (h : x.val n ≠ y.val n) : (flip x y z).val n = x.val n + y.val n - z.val n := by
  simp only [flip, flipCoord, h, ↓reduceIte]

/-- Every coordinate flip is an involution. -/
theorem flip_flip (x y z : BooleanErdosModel) : flip x y (flip x y z) = z := by
  apply Subtype.ext (lp.ext (funext fun n ↦ ?_))
  by_cases h : x.val n = y.val n
  · rw [flip_apply_eq h, flip_apply_eq h]
  · rw [flip_apply_of_ne h, flip_apply_of_ne h]
    ring

/-- The flip determined by two points maps the first point to the second. -/
theorem flip_left (x y : BooleanErdosModel) : flip x y x = y := by
  apply Subtype.ext (lp.ext (funext fun n ↦ ?_))
  by_cases h : x.val n = y.val n
  · rw [flip_apply_eq h, h]
  · rw [flip_apply_of_ne h]
    ring

/-- The flip preserves the ℓ² distance. -/
theorem flip_isometry (x y : BooleanErdosModel) : Isometry (flip x y) := by
  apply Isometry.of_dist_eq
  intro a b
  have hnorm (n : ℕ) :
      ‖((flip x y a).val - (flip x y b).val) n‖ = ‖(a.val - b.val) n‖ := by
    simp only [lp.coeFn_sub, Pi.sub_apply, Real.norm_eq_abs]
    by_cases h : x.val n = y.val n
    · rw [flip_apply_eq h, flip_apply_eq h]
    · rw [flip_apply_of_ne h, flip_apply_of_ne h,
        show x.val n + y.val n - a.val n - (x.val n + y.val n - b.val n) =
          -(a.val n - b.val n) by ring, abs_neg]
  simp only [Subtype.dist_eq, dist_eq_norm]
  exact le_antisymm (lp.norm_mono (by norm_num) fun n ↦ (hnorm n).le)
    (lp.norm_mono (by norm_num) fun n ↦ (hnorm n).ge)

/-- The swap between two points is an autohomeomorphism. -/
def flipHomeomorph (x y : BooleanErdosModel) : BooleanErdosModel ≃ₜ BooleanErdosModel where
  toFun := flip x y
  invFun := flip x y
  left_inv := flip_flip x y
  right_inv := flip_flip x y
  continuous_toFun := (flip_isometry x y).continuous
  continuous_invFun := (flip_isometry x y).continuous

/-- Any two points of the Boolean model can be interchanged. -/
theorem bihomogeneousSpace : BihomogeneousSpace BooleanErdosModel :=
  ⟨fun x y ↦ ⟨flipHomeomorph x y, flip_left x y, by
    change flip x y y = x
    exact (congrArg (flip x y) (flip_left x y)).symm.trans (flip_flip x y x)⟩⟩

end BooleanErdosModel
end TopologyByExample

end
end _Consolidated_001

-- Source: CompleteErdos/Coding.lean
section _Consolidated_002

/-!
# Coding disjoint finite levels by unconstrained finite sets

After finitely many levels only finitely many coordinates have been used. Number the
remaining coordinates afresh at each level. Both directions preserve the cardinality
of every level and depend only on preceding levels.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Function Filter

namespace TopologyByExample.OpenProblems.Solutions.ErdosCoding

/-- A numbering of the coordinates remaining after a finite set has been used. -/
private def numbering (used : Finset ℕ) : ℕ ≃ {n // n ∉ used} := by
  have : Infinite {n // n ∉ used} := Set.infinite_coe_iff.mpr used.finite_toSet.infinite_compl
  exact (nonempty_equiv_of_countable.some : ℕ ≃ {n // n ∉ used})

private def free (used : Finset ℕ) : ℕ ↪ ℕ :=
  (numbering used).toEmbedding.trans (Function.Embedding.subtype _)

private theorem free_notMem (s : Finset ℕ) (i : ℕ) : free s i ∉ s :=
  (numbering s i).property

private theorem free_surj (s : Finset ℕ) {i : ℕ} (hi : i ∉ s) : ∃ j, free s j = i := by
  obtain ⟨j, hj⟩ := (numbering s).surjective ⟨i, hi⟩
  exact ⟨j, congrArg Subtype.val hj⟩

private def pull (s t : Finset ℕ) : Finset ℕ :=
  t.preimage (free s) (free s).injective.injOn

private theorem pull_map (s t : Finset ℕ) : pull s (t.map (free s)) = t := by
  ext i
  simp only [pull, Finset.preimage_map]

private theorem map_pull (s t : Finset ℕ) (h : Disjoint s t) : (pull s t).map (free s) = t := by
  ext i
  constructor
  · rintro hi
    obtain ⟨j, hj, rfl⟩ := Finset.mem_map.mp hi
    exact Finset.mem_preimage.mp hj
  · intro hi
    obtain ⟨j, rfl⟩ := free_surj s (fun hs ↦ Finset.disjoint_left.mp h hs hi)
    exact Finset.mem_map.mpr ⟨j, Finset.mem_preimage.mpr hi, rfl⟩

/-- A sequence of finite sets indexed by the reciprocal levels. -/
abbrev Levels := ℕ → Finset ℕ

/-- Positions occupied before the given level. -/
def before (s : Levels) : ℕ → Finset ℕ
  | 0 => ∅
  | n + 1 => before s n ∪ s n

private theorem mem_before {s : Levels} {n i : ℕ} :
    i ∈ before s n ↔ ∃ k < n, i ∈ s k := by
  induction n with
  | zero => simp only [before, Finset.notMem_empty, not_lt_zero, false_and, exists_const]
  | succ n ih =>
    rw [before, Finset.mem_union, ih]
    constructor
    · rintro (⟨k, hk, hi⟩ | hi)
      · exact ⟨k, by omega, hi⟩
      · exact ⟨n, by omega, hi⟩
    · rintro ⟨k, hk, hi⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hk | rfl
      · exact Or.inl ⟨k, hk, hi⟩
      · exact Or.inr hi

/-- Renumber each level in the complement of its predecessors. -/
def encode (s : Levels) : Levels := fun n ↦ pull (before s n) (s n)

private def used (a : Levels) : ℕ → Finset ℕ
  | 0 => ∅
  | n + 1 => used a n ∪ (a n).map (free (used a n))

/-- Place each coded finite set in the coordinates still free at that stage. -/
def decode (a : Levels) : Levels := fun n ↦ (a n).map (free (used a n))

theorem card_decode (a : Levels) (n : ℕ) : (decode a n).card = (a n).card := Finset.card_map _

private theorem before_decode (a : Levels) (n : ℕ) : before (decode a) n = used a n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [before, ih, used, decode]

theorem decode_disjoint (a : Levels) : Pairwise fun i j ↦ Disjoint (decode a i) (decode a j) := by
  suffices h : ∀ i j, i < j → Disjoint (decode a i) (decode a j) by
    intro i j hij
    rcases lt_or_gt_of_ne hij with h' | h'
    · exact h i j h'
    · exact (h j i h').symm
  intro i j hij
  apply Finset.disjoint_left.mpr
  intro k hk hj
  obtain ⟨m, _, rfl⟩ := Finset.mem_map.mp hj
  apply free_notMem (used a j) m
  have he := before_decode a j
  exact (Finset.ext_iff.mp he _).mp (mem_before.mpr ⟨i, hij, hk⟩)

theorem encode_decode (a : Levels) : encode (decode a) = a := by
  funext n
  simpa only [encode, before_decode, decode] using pull_map (used a n) (a n)

theorem decode_encode (s : Levels) (h : Pairwise fun i j ↦ Disjoint (s i) (s j)) :
    decode (encode s) = s := by
  have hdis (n : ℕ) : Disjoint (before s n) (s n) := by
    apply Finset.disjoint_left.mpr
    intro i hi
    obtain ⟨k, hk, hi⟩ := mem_before.mp hi
    exact Finset.disjoint_left.mp (h hk.ne) hi
  have hub (n : ℕ) : used (encode s) n = before s n := by
    induction n with
    | zero => rfl
    | succ n ih => simp only [used, ih, encode, map_pull _ _ (hdis n), before]
  funext n
  simp only [decode, hub, encode, map_pull _ _ (hdis n)]

/-- Both recodings stabilize levelwise when their inputs do. -/
theorem eventually_encode_decode {ι : Type*} {l : Filter ι} {s : ι → Levels} {t : Levels}
    (h : ∀ n, ∀ᶠ j in l, s j n = t n) (n : ℕ) :
    (∀ᶠ j in l, encode (s j) n = encode t n) ∧ (∀ᶠ j in l, decode (s j) n = decode t n) := by
  have acc (k : ℕ) : ∀ᶠ j in l, before (s j) k = before t k ∧ used (s j) k = used t k := by
    induction k with
    | zero => exact .of_forall fun _ ↦ ⟨rfl, rfl⟩
    | succ k ih =>
      filter_upwards [ih, h k] with j hj hk
      simp only [before, used, hj.1, hj.2, hk, and_self]
  have H := (acc n).and (h n)
  exact ⟨H.mono fun j hj ↦ by simp only [encode, hj.1.1, hj.2],
    H.mono fun j hj ↦ by simp only [decode, hj.1.2, hj.2]⟩

end TopologyByExample.OpenProblems.Solutions.ErdosCoding

end
end _Consolidated_002

-- Source: CompleteErdos/Levels.lean
section _Consolidated_003

/-!
# The finite levels of a reciprocal-coordinate point

Each nonzero coordinate of a complete Erdős space point belongs to a unique finite
level. These levels are disjoint, and the total squared norm is the sum of the
squared norms of the levels. Conversely, any disjoint sequence of finite levels with
summable squared norms determines a point.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set
open scoped ENNReal

namespace TopologyByExample.OpenProblems.Solutions.ErdosLevels

/-- The reciprocal value at level `k`. -/
@[expose] def weight (k : ℕ) : ℝ := 1 / ((k : ℝ) + 1)

/-- Every level has positive weight. -/
theorem weight_pos (k : ℕ) : 0 < weight k := by
  unfold weight
  positivity

/-- The positive weights are strictly decreasing. -/
theorem weight_strictAnti : StrictAnti weight := by
  intro i j hij
  apply one_div_lt_one_div_of_lt
  · positivity
  · exact add_lt_add_left (Nat.cast_lt.mpr hij) 1

private theorem summable_sq (x : CompleteErdos.Ambient) : Summable fun i ↦ (x i) ^ 2 := by
  have h := (lp.memℓp x).summable (by norm_num : 0 < (2 : ℝ≥0∞).toReal)
  simpa only [ENNReal.toReal_ofNat, Real.rpow_two, Real.norm_eq_abs, sq_abs] using h

private theorem finite_level (x : CompleteErdos) (k : ℕ) :
    {i : ℕ | x.val i = weight k}.Finite := by
  let S := {i : ℕ | x.val i = weight k}
  have h : Summable (fun _ : S ↦ weight k ^ 2) :=
    ((summable_sq x.val).comp_injective Subtype.val_injective).congr
      (fun i ↦ congrArg (fun u : ℝ ↦ u ^ 2) i.property)
  let : Finite S := Finite.of_summable_const (sq_pos_of_pos (weight_pos k)) h
  exact Set.toFinite S

/-- The indices of the coordinates of `x` with value `weight k`. -/
def level (x : CompleteErdos) (k : ℕ) : Finset ℕ := (finite_level x k).toFinset

/-- Membership in a level is the corresponding coordinate equality. -/
@[simp] theorem mem_level (x : CompleteErdos) (k i : ℕ) :
    i ∈ level x k ↔ x.val i = weight k :=
  (finite_level x k).mem_toFinset

/-- Distinct levels of a point are disjoint. -/
theorem level_disjoint (x : CompleteErdos) :
    Pairwise fun i j ↦ Disjoint (level x i) (level x j) := by
  intro i j hij
  refine Finset.disjoint_left.2 fun n hi hj ↦ hij ?_
  exact weight_strictAnti.injective (((mem_level x i n).1 hi).symm.trans ((mem_level x j n).1 hj))

/-- The contribution of one level to the squared norm of the point. -/
@[expose] def energy (s : ℕ → Finset ℕ) (k : ℕ) : ℝ := (s k).card * weight k ^ 2

private def term (s : ℕ → Finset ℕ) (k i : ℕ) : ℝ :=
  if i ∈ s k then weight k ^ 2 else 0

private theorem term_nonneg (s : ℕ → Finset ℕ) (k i : ℕ) : 0 ≤ term s k i := by
  unfold term
  split_ifs
  · positivity
  · exact le_rfl

private theorem term_row_summable (s : ℕ → Finset ℕ) (k : ℕ) :
    Summable (term s k) :=
  summable_of_ne_finset_zero (s := s k) fun _ hi ↦ ite_eq_right hi

private theorem term_row_sum (s : ℕ → Finset ℕ) (k : ℕ) :
    ∑' i, term s k i = energy s k := by
  rw [tsum_eq_sum (s := s k) (f := term s k) (fun _ hi ↦ ite_eq_right hi)]
  simp only [term, Finset.sum_ite_mem, Std.le_refl, inf_of_le_left, Finset.sum_const, nsmul_eq_mul,
      energy]

private theorem term_col_eq (s : ℕ → Finset ℕ)
    (hd : Pairwise fun k l ↦ Disjoint (s k) (s l)) {k i : ℕ} (hi : i ∈ s k) :
    ∀ l ≠ k, term s l i = 0 :=
  fun _ hl ↦ ite_eq_right fun hil ↦ Finset.disjoint_left.1 (hd hl) hil hi

private theorem term_col (s : ℕ → Finset ℕ) (hd : Pairwise fun k l ↦ Disjoint (s k) (s l))
    (c : ℕ → ℝ) (hmem : ∀ {k i}, i ∈ s k → c i = weight k)
    (hzero : ∀ i, (∀ k, i ∉ s k) → c i = 0) (i : ℕ) :
    HasSum (fun k ↦ term s k i) (c i ^ 2) := by
  by_cases hi : ∃ k, i ∈ s k
  · obtain ⟨k, hk⟩ := hi
    have hs : Summable (fun l ↦ term s l i) :=
      summable_of_ne_finset_zero (s := {k}) fun l hl ↦
        term_col_eq s hd hk l (Finset.notMem_singleton.1 hl)
    have hterm : (∑' l, term s l i) = c i ^ 2 :=
      (tsum_eq_single k (term_col_eq s hd hk)).trans (by simp only [term, hk, ↓reduceIte, hmem hk])
    exact hterm ▸ hs.hasSum
  · have hnone : ∀ k, i ∉ s k := not_exists.1 hi
    simp only [term, hnone, ↓reduceIte, hzero i hnone, ne_eq, OfNat.ofNat_ne_zero,
        not_false_eq_true, zero_pow, hasSum_zero]

private theorem summable_sq_iff_energy (s : ℕ → Finset ℕ)
    (hd : Pairwise fun k l ↦ Disjoint (s k) (s l)) (c : ℕ → ℝ)
    (hmem : ∀ {k i}, i ∈ s k → c i = weight k)
    (hzero : ∀ i, (∀ k, i ∉ s k) → c i = 0) :
    (Summable fun i ↦ c i ^ 2) ↔ Summable (energy s) := by
  have hrow := summable_prod_of_nonneg (f := fun p : ℕ × ℕ ↦ term s p.1 p.2)
    (fun p ↦ term_nonneg s p.1 p.2)
  have hcol := summable_prod_of_nonneg (f := fun p : ℕ × ℕ ↦ term s p.2 p.1)
    (fun p ↦ term_nonneg s p.2 p.1)
  simp only [term_row_summable, forall_const, term_row_sum, true_and] at hrow
  have hc (i : ℕ) := term_col s hd c hmem hzero i
  simp only [fun i ↦ (hc i).summable, forall_const, fun i ↦ (hc i).tsum_eq, true_and] at hcol
  exact hcol.symm.trans ⟨fun h ↦ hrow.1 h.prod_symm, fun h ↦ (hrow.2 h).prod_symm⟩

private theorem coord_eq_zero_of_not_mem_level (x : CompleteErdos) (i : ℕ)
    (h : ∀ k, i ∉ level x k) : x.val i = 0 := by
  rcases x.property i with hzero | ⟨k, hk⟩
  · exact hzero
  · exact (h k ((mem_level x k i).2 hk.symm)).elim

/-- The squared norms of the levels of a point are summable. -/
theorem summable_energy (x : CompleteErdos) : Summable (energy (level x)) :=
  (summable_sq_iff_energy (level x) (level_disjoint x) (fun i ↦ x.val i)
    (fun {_ _} h ↦ (mem_level _ _ _).1 h) (coord_eq_zero_of_not_mem_level x)).1 (summable_sq x.val)

/-- The sum of the levels' squared norms is the squared norm of the point. -/
theorem norm_sq_eq (x : CompleteErdos) : ‖x.val‖ ^ 2 = ∑' k, energy (level x) k := by
  have hnorm := lp.norm_rpow_eq_tsum (by norm_num : 0 < (2 : ℝ≥0∞).toReal) x.val
  have hnorm' : ‖x.val‖ ^ 2 = ∑' i, (x.val i) ^ 2 := by
    simpa only [ENNReal.toReal_ofNat, Real.rpow_two, Real.norm_eq_abs, sq_abs] using hnorm
  let s := level x
  have hc (i : ℕ) := term_col s (level_disjoint x) (fun i ↦ x.val i)
    (fun {_ _} h ↦ (mem_level _ _ _).1 h) (coord_eq_zero_of_not_mem_level x) i
  have hs : Summable (fun p : ℕ × ℕ ↦ term s p.1 p.2) :=
    (summable_prod_of_nonneg fun p ↦ term_nonneg s p.1 p.2).2
      ⟨term_row_summable s, by simpa only [term_row_sum] using summable_energy x⟩
  rw [hnorm']
  simpa only [fun i ↦ (hc i).tsum_eq, term_row_sum] using
    hs.tsum_comm' (term_row_summable s) (fun i ↦ (hc i).summable)

private def coordinate (s : ℕ → Finset ℕ) (i : ℕ) : ℝ := by
  classical
  exact if h : ∃ k, i ∈ s k then weight h.choose else 0

private theorem coordinate_of_mem {s : ℕ → Finset ℕ}
    (hd : Pairwise fun k l ↦ Disjoint (s k) (s l)) {k i : ℕ} (hi : i ∈ s k) :
    coordinate s i = weight k := by
  let h : ∃ l, i ∈ s l := ⟨k, hi⟩
  rw [coordinate, dite_eq_left h]
  have heq : h.choose = k := by
    by_contra hn
    exact Finset.disjoint_left.1 (hd hn) h.choose_spec hi
  rw [heq]

private theorem coordinate_of_not_mem {s : ℕ → Finset ℕ} {i : ℕ}
    (hi : ∀ k, i ∉ s k) : coordinate s i = 0 :=
  by unfold coordinate; rw [dite_eq_right (not_exists.2 hi)]

/-- Realize disjoint finite levels of summable total energy as a complete Erdős point. -/
def realize (s : ℕ → Finset ℕ) (hd : Pairwise fun i j ↦ Disjoint (s i) (s j))
    (hs : Summable (energy s)) : CompleteErdos :=
  ⟨⟨coordinate s, by
      apply memℓp_gen
      have h := (summable_sq_iff_energy s hd (coordinate s)
        (fun {_ _} h ↦ coordinate_of_mem hd h) (fun _ ↦ coordinate_of_not_mem)).2 hs
      simpa only [ENNReal.toReal_ofNat, Real.rpow_two, Real.norm_eq_abs, sq_abs] using h⟩,
    fun i ↦ by
      by_cases hi : ∃ k, i ∈ s k
      · obtain ⟨k, hk⟩ := hi
        exact Or.inr ⟨k, (coordinate_of_mem hd hk).symm⟩
      · exact Or.inl (coordinate_of_not_mem (not_exists.1 hi))⟩

/-- A coordinate on one of the realized levels has the prescribed weight. -/
theorem realize_val_apply_of_mem {s : ℕ → Finset ℕ}
    {hd : Pairwise fun i j ↦ Disjoint (s i) (s j)} {hs : Summable (energy s)}
    {k i : ℕ} (hi : i ∈ s k) : (realize s hd hs).val i = weight k :=
  coordinate_of_mem hd hi

/-- A coordinate on no realized level is zero. -/
theorem realize_val_apply_of_not_mem {s : ℕ → Finset ℕ}
    {hd : Pairwise fun i j ↦ Disjoint (s i) (s j)} {hs : Summable (energy s)}
    {i : ℕ} (hi : ∀ k, i ∉ s k) : (realize s hd hs).val i = 0 :=
  coordinate_of_not_mem hi

/-- Realization recovers the specified levels. -/
@[simp] theorem level_realize (s : ℕ → Finset ℕ)
    (hd : Pairwise fun i j ↦ Disjoint (s i) (s j)) (hs : Summable (energy s)) :
    level (realize s hd hs) = s := by
  funext k
  ext i
  rw [mem_level]
  refine ⟨fun hi ↦ ?_, realize_val_apply_of_mem⟩
  by_cases hex : ∃ l, i ∈ s l
  · obtain ⟨l, hl⟩ := hex
    have hlk := weight_strictAnti.injective ((realize_val_apply_of_mem hl).symm.trans hi)
    rwa [← hlk]
  · have hz := realize_val_apply_of_not_mem (hd := hd) (hs := hs) (not_exists.1 hex)
    rw [hz] at hi
    exact (weight_pos k).ne' hi.symm |>.elim

/-- The levels determine the original point. -/
theorem level_injective : Function.Injective level := by
  intro x y hxy
  apply Subtype.ext
  apply lp.ext
  funext i
  by_cases hex : ∃ k, i ∈ level x k
  · obtain ⟨k, hk⟩ := hex
    exact ((mem_level x k i).1 hk).trans ((mem_level y k i).1 (hxy ▸ hk)).symm
  · exact (coord_eq_zero_of_not_mem_level x i (not_exists.1 hex)).trans
      (coord_eq_zero_of_not_mem_level y i (hxy ▸ not_exists.1 hex)).symm

end TopologyByExample.OpenProblems.Solutions.ErdosLevels

end
end _Consolidated_003

-- Source: CompleteErdos/BooleanCDH.lean
section _Consolidated_004

/-!
# Countable dense homogeneity of the Boolean ℓ² model

A cylinder defined by finitely many coordinates is uniformly separated from its
complement. A flip between two nearby points of the cylinder fixes its defining
coordinates and moves each point through the distance between the chosen points.
Restricting the flip to that cylinder therefore gives the small, uniformly continuous
perturbations needed for back-and-forth.

This file was written by Codex (OpenAI's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped ENNReal

namespace TopologyByExample.BooleanErdosModel

private theorem amplitude_le_dist_of_coord_ne {x y : BooleanErdosModel} {i : ℕ}
    (h : x.val i ≠ y.val i) : amplitude i ≤ dist x y := by
  have hcoord : ‖(x.val - y.val) i‖ = amplitude i := by
    change ‖x.val i - y.val i‖ = amplitude i
    rcases x.property i with hx | hx <;> rcases y.property i with hy | hy <;>
      simp_all [Real.norm_eq_abs, abs_of_pos (amplitude_pos i)]
  rw [Subtype.dist_eq, dist_eq_norm, ← hcoord]
  exact lp.norm_apply_le_norm (by norm_num) _ _

private theorem sep_of_coord_ne {x y : BooleanErdosModel} {M i : ℕ}
    (hi : i ≤ M) (h : x.val i ≠ y.val i) : (1 : ℝ) / (↑M + 1) ≤ dist x y := by
  apply le_trans _ (amplitude_le_dist_of_coord_ne h)
  unfold amplitude
  push_cast
  apply one_div_le_one_div_of_le (by positivity)
  have hle : ((Nat.unpair i).1 : ℝ) ≤ (M : ℝ) := by
    exact_mod_cast (Nat.unpair_left_le i).trans hi
  linarith

private theorem dist_flip_self_le (x y z : BooleanErdosModel) :
    dist (flip x y z) z ≤ dist x y := by
  simp only [Subtype.dist_eq, dist_eq_norm]
  apply lp.norm_mono (by norm_num)
  intro i
  simp only [lp.coeFn_sub, Pi.sub_apply, Real.norm_eq_abs]
  by_cases h : x.val i = y.val i
  · rw [flip_apply_eq h, sub_self]
    simp only [abs_zero, abs_nonneg]
  · rw [flip_apply_of_ne h]
    rcases x.property i with hx | hx <;> rcases y.property i with hy | hy <;>
      rcases z.property i with hz | hz <;>
      simp_all [abs_of_pos (amplitude_pos i)]

private theorem uniformExtensions : PolishSpaces.UniformCDHExtensions BooleanErdosModel := by
  classical
  intro H hH hHinv A D hDd a haA ε hε
  let x₀ := H a
  let B := A.image H
  have hx₀B : x₀ ∉ B := by
    intro hx
    obtain ⟨w, hw, heq⟩ := Finset.mem_image.mp hx
    exact haA (H.injective heq ▸ hw)
  have hdiff : ∀ y ∈ B, ∃ n, y.val n ≠ x₀.val n := fun y hy ↦ by
    by_contra hall
    push Not at hall
    exact hx₀B (Subtype.ext (lp.ext (funext hall)) ▸ hy)
  let M : ℕ := B.sup fun y ↦ if h : y ∈ B then (hdiff y h).choose else 0
  let U : Set BooleanErdosModel := {z | ∀ i ≤ M, z.val i = x₀.val i}
  let gap : ℝ := 1 / (↑M + 1)
  have hgap : 0 < gap := by dsimp only [gap]; positivity
  have hU_sep {z₁ z₂ : BooleanErdosModel} (hd : dist z₁ z₂ < gap) :
      z₁ ∈ U ↔ z₂ ∈ U := by
    have heq : ∀ i ≤ M, z₁.val i = z₂.val i := fun i hi ↦
      not_not.mp fun h ↦ (not_le_of_gt hd) (sep_of_coord_ne hi h)
    exact ⟨fun hz i hi ↦ (heq i hi).symm.trans (hz i hi),
      fun hz i hi ↦ (heq i hi).trans (hz i hi)⟩
  have hx₀U : x₀ ∈ U := fun _ _ ↦ rfl
  obtain ⟨δ, hδpos, hδ⟩ := Metric.uniformContinuous_iff.mp hHinv ε hε
  let r : ℝ := min (min ε δ) gap
  have hr : 0 < r := lt_min (lt_min hε hδpos) hgap
  obtain ⟨b, hbBall, hbD⟩ :=
    hDd.inter_open_nonempty (Metric.ball x₀ r) Metric.isOpen_ball
      ⟨x₀, Metric.mem_ball_self hr⟩
  have hbd : dist b x₀ < r := Metric.mem_ball.mp hbBall
  have hbU : b ∈ U := (hU_sep (hbd.trans_le (min_le_right _ _))).mpr hx₀U
  have hflip_mem {z : BooleanErdosModel} (hz : z ∈ U) : flip x₀ b z ∈ U :=
    fun i hi ↦ (flip_apply_eq (hbU i hi).symm).trans (hz i hi)
  let f (z : BooleanErdosModel) := if z ∈ U then flip x₀ b z else z
  have hf_involutive : Function.Involutive f := by
    intro z
    by_cases hz : z ∈ U
    · simp only [hz, ↓reduceIte, hflip_mem hz, flip_flip, f]
    · simp only [hz, ↓reduceIte, f]
  have hf_uc : UniformContinuous f := by
    rw [Metric.uniformContinuous_iff]
    intro η hη
    refine ⟨min η gap, lt_min hη hgap, fun z₁ z₂ hd ↦ ?_⟩
    have hiff := hU_sep (hd.trans_le (min_le_right _ _))
    have hη' := hd.trans_le (min_le_left _ _)
    by_cases h₁ : z₁ ∈ U
    · simpa only [f, h₁, hiff.mp h₁, ite_true, (flip_isometry x₀ b).dist_eq] using hη'
    · have h₂ : z₂ ∉ U := fun hz ↦ h₁ (hiff.mpr hz)
      simpa only [f, ite_eq_right h₁, ite_eq_right h₂] using hη'
  let h : BooleanErdosModel ≃ₜ BooleanErdosModel :=
    { toFun := f
      invFun := f
      left_inv := hf_involutive
      right_inv := hf_involutive
      continuous_toFun := hf_uc.continuous
      continuous_invFun := hf_uc.continuous }
  have hf_dist (z : BooleanErdosModel) : dist (f z) z < r := by
    by_cases hz : z ∈ U
    · rw [show f z = flip x₀ b z by simp [f, hz]]
      exact (dist_flip_self_le x₀ b z).trans_lt ((dist_comm x₀ b).symm ▸ hbd)
    · simpa [f, hz] using hr
  refine ⟨H.trans h, b, hf_uc.comp hH, hHinv.comp hf_uc, hbD, ?_, ?_, ?_, ?_⟩
  · change f x₀ = b
    simp only [hx₀U, ↓reduceIte, flip_left, f]
  · intro z hz
    have hzB : H z ∈ B := Finset.mem_image_of_mem H hz
    have hzU : H z ∉ U := by
      intro hU
      have hi : (hdiff (H z) hzB).choose ≤ M := by
        have hle := Finset.le_sup
          (f := fun y ↦ if h : y ∈ B then (hdiff y h).choose else 0) hzB
        simpa only [ne_eq, ge_iff_le, hzB, ↓reduceDIte] using hle
      exact (hdiff (H z) hzB).choose_spec (hU _ hi)
    change f (H z) = H z
    simp only [hzU, ↓reduceIte, f]
  · intro z
    exact (hf_dist (H z)).trans_le ((min_le_left _ _).trans (min_le_left _ _))
  · intro z
    exact hδ ((hf_dist z).trans_le ((min_le_left _ _).trans (min_le_right _ _)))

/-- The Boolean coordinate model is countable dense homogeneous. -/
theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace BooleanErdosModel := by
  let : Nonempty BooleanErdosModel := ⟨⟨0, fun _ ↦ Or.inl rfl⟩⟩
  exact PolishSpaces.cdh_of_uniformExtensions uniformExtensions

end TopologyByExample.BooleanErdosModel

end
end _Consolidated_004

-- Source: CompleteErdos/LevelTopology.lean
section _Consolidated_005

/-!
# Convergence of finite coordinate levels

A small change in Hilbert norm preserves the entire set of coordinates at any fixed
positive reciprocal value. Conversely, stabilization of each level determines the
coordinatewise limit, including coordinates that converge to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Filter Topology Function
namespace TopologyByExample.OpenProblems.Solutions.ErdosLevels
/-- Every nonzero reciprocal is a positive distance from the rest of the coordinate alphabet. -/
private theorem separated (k : ℕ) : ∃ δ > 0, ∀ v ∈ CompleteErdos.coordinates,
    v ≠ weight k → δ ≤ |v - weight k| := by
  let lo := weight k - weight (k+1)
  let hi := if k = 0 then weight k else weight (k-1) - weight k
  have hlo : 0 < lo := sub_pos.mpr (weight_strictAnti (by omega))
  have hhi : 0 < hi := by
    dsimp only [hi]
    split_ifs with h
    · exact weight_pos k
    · exact sub_pos.mpr (weight_strictAnti (by omega))
  refine ⟨min lo hi, lt_min hlo hhi, ?_⟩
  intro v hv hne
  rcases hv with rfl | ⟨j, rfl⟩
  · simpa [abs_of_nonneg (weight_pos k).le] using
      (min_le_left lo hi).trans (sub_le_self (weight k) (weight_pos (k+1)).le)
  · change weight j ≠ weight k at hne
    change min lo hi ≤ |weight j - weight k|
    rcases lt_or_gt_of_ne (fun h ↦ hne (congrArg weight h)) with h | h
    · have hk : k ≠ 0 := by omega
      have hj := weight_strictAnti.antitone (show j ≤ k-1 by omega)
      rw [abs_of_nonneg (sub_nonneg.mpr (weight_strictAnti h).le)]
      exact (min_le_right lo hi).trans (by simpa [hi, hk] using sub_le_sub_right hj (weight k))
    · have hj := weight_strictAnti.antitone (show k+1 ≤ j by omega)
      rw [abs_of_nonpos (sub_nonpos.mpr (weight_strictAnti h).le), neg_sub]
      exact (min_le_left lo hi).trans (sub_le_sub_left hj _)

private theorem coord_dist_le (x y : CompleteErdos) (i : ℕ) :
    |x.val i - y.val i| ≤ dist x y := by
  rw [Subtype.dist_eq, dist_eq_norm]
  simpa only [AddSubgroupClass.coe_sub, PreLp.sub_apply,
      Real.norm_eq_abs] using lp.norm_apply_le_norm (p := 2) (by norm_num) (x.val - y.val) i

/-- The whole finite level stabilizes in a neighbourhood of any point. -/
theorem eventually_level (x : CompleteErdos) (k : ℕ) : ∀ᶠ y in 𝓝 x, level y k = level x k := by
  obtain ⟨δ, hδ, hg⟩ := separated k
  apply Metric.eventually_nhds_iff.mpr
  refine ⟨δ, hδ, fun {y} hy ↦ ?_⟩
  ext i
  rw [mem_level, mem_level]
  have hd := (coord_dist_le y x i).trans_lt hy
  constructor
  · intro e
    by_contra h
    have := hg _ (x.property i) h
    rw [e, abs_sub_comm] at hd
    linarith
  · intro e
    by_contra h
    have := hg _ (y.property i) h
    rw [e] at hd
    linarith

/-- Stabilizing levels give convergence in each real coordinate. -/
theorem coord_of_levels {ι : Type*} {l : Filter ι} {f : ι → CompleteErdos}
    {x : CompleteErdos} (h : ∀ k, ∀ᶠ j in l, level (f j) k = level x k) (i : ℕ) :
    Tendsto (fun j ↦ (f j).val i) l (𝓝 (x.val i)) := by
  rcases x.property i with hx | ⟨k, hk⟩
  · rw [show x.val i = 0 from hx]
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    obtain ⟨N, hN⟩ := (eventually_atTop.mp
      (tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const hε))
    have hf := (Finset.range N).eventually_all.mpr fun k _ ↦ h k
    filter_upwards [hf] with j hj
    rcases (f j).property i with hy | ⟨k, hk⟩
    · simpa only [show (f j).val i = 0 from hy, dist_self, gt_iff_lt] using hε
    · have he : (f j).val i = weight k := hk.symm
      have hge : N ≤ k := by
        by_contra! hlt
        have hm := (mem_level _ k i).mpr he
        rw [hj _ (Finset.mem_range.mpr hlt)] at hm
        have he' := (mem_level _ _ _).mp hm
        have hp := weight_pos k
        rw [show x.val i = 0 from hx] at he'
        linarith
      simpa only [he, dist_zero_right, Real.norm_eq_abs, abs_of_pos (weight_pos k),
          gt_iff_lt] using (show weight k < ε from hN k hge)
  · apply Filter.EventuallyEq.tendsto
    filter_upwards [h k] with j hj
    have hm : i ∈ level x k := (mem_level _ k i).mpr hk.symm
    rw [← hj] at hm
    exact ((mem_level _ k i).mp hm).trans hk

end TopologyByExample.OpenProblems.Solutions.ErdosLevels

end
end _Consolidated_005

-- Source: CompleteErdos/Homeomorph.lean
section _Consolidated_006

/-!
# A Boolean model of complete Erdős space

Number the unused coordinates afresh after each reciprocal level. The resulting
finite subsets of the natural numbers are independent and can be put in separate
rows of a Boolean matrix. The transformation preserves the squared norm and both
directions are continuous because the finite levels stabilize under norm convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Filter Function Topology
namespace TopologyByExample.OpenProblems.Solutions.ErdosCoding

open ErdosLevels

private def row (k : ℕ) : ℕ ↪ ℕ :=
  ⟨Nat.pair k, fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2⟩

private theorem row_apply (k i : ℕ) : row k i = Nat.pair k i := rfl

private def pack (s : Levels) : Levels := fun k ↦ (s k).map (row k)

private def unpack (s : Levels) : Levels := fun k ↦ (s k).image (fun n ↦ (Nat.unpair n).2)

private theorem unpack_pack (s : Levels) : unpack (pack s) = s := by
  funext k
  ext i
  simp only [unpack, pack, Finset.mem_image, Finset.mem_map, row_apply, exists_exists_and_eq_and,
      Nat.unpair_pair, exists_eq_right]

private theorem pack_disjoint (s : Levels) : Pairwise fun i j ↦ Disjoint (pack s i) (pack s j) := by
  intro i j hij
  apply Finset.disjoint_left.mpr
  intro n hn hn'
  obtain ⟨a, _, rfl⟩ := Finset.mem_map.mp hn
  obtain ⟨b, _, hb⟩ := Finset.mem_map.mp hn'
  exact hij (Nat.pair_eq_pair.mp hb).1.symm

private theorem card_encode (s : Levels) (h : Pairwise fun i j ↦ Disjoint (s i) (s j)) (n : ℕ) :
    (encode s n).card = (s n).card := by
  rw [← card_decode, decode_encode s h]

private theorem amp_eq (n : ℕ) : BooleanErdosModel.amplitude n = weight (Nat.unpair n).1 := by
  simp only [BooleanErdosModel.amplitude, Nat.cast_add, Nat.cast_one, one_div, weight]

private def forget (b : BooleanErdosModel) : CompleteErdos :=
  ⟨b.val, fun n ↦ (b.property n).imp_right fun h ↦ ⟨_, (h.trans (amp_eq n)).symm⟩⟩

private theorem row_of_mem (b : BooleanErdosModel) {k n : ℕ} (h : n ∈ level (forget b) k) :
    (Nat.unpair n).1 = k := by
  have he := (mem_level _ _ _).mp h
  change b.val n = weight k at he
  rcases b.property n with hz | ha
  · exact ((weight_pos k).ne' (he.symm.trans hz)).elim
  · exact weight_strictAnti.injective ((amp_eq n).symm.trans (ha.symm.trans he))

private theorem pack_unpack (b : BooleanErdosModel) :
    pack (unpack (level (forget b))) = level (forget b) := by
  funext k
  ext n
  constructor
  · intro hn
    obtain ⟨i, hi, rfl⟩ := Finset.mem_map.mp hn
    obtain ⟨m, hm, rfl⟩ := Finset.mem_image.mp hi
    simpa only [row, Function.Embedding.coeFn_mk, ← row_of_mem b hm, Nat.pair_unpair] using hm
  · intro hn
    apply Finset.mem_map.mpr
    refine ⟨(Nat.unpair n).2, Finset.mem_image_of_mem _ hn, ?_⟩
    change Nat.pair k _ = n
    rw [← row_of_mem b hn, Nat.pair_unpair]

private def forwardLevels (x : CompleteErdos) := pack (encode (level x))

private theorem forward_card (x : CompleteErdos) (k : ℕ) :
    (forwardLevels x k).card = (level x k).card :=
  (Finset.card_map _).trans (card_encode _ (level_disjoint x) _)

private def packedPoint (x : CompleteErdos) : CompleteErdos :=
  realize (forwardLevels x) (pack_disjoint _) ((summable_energy x).congr
    fun k ↦ by simp only [energy, forward_card])

private theorem level_packed (x : CompleteErdos) : level (packedPoint x) = forwardLevels x :=
  level_realize ..

private def forward (x : CompleteErdos) : BooleanErdosModel :=
  ⟨(packedPoint x).val, fun n ↦ by
    rcases (packedPoint x).property n with h | ⟨k, hk⟩
    · exact Or.inl h
    · right
      have hm := (mem_level (packedPoint x) k n).mpr hk.symm
      rw [level_packed] at hm
      obtain ⟨i, _, hi⟩ := Finset.mem_map.mp hm
      have he : (Nat.unpair n).1 = k := by
        rw [← hi]
        exact congrArg Prod.fst (Nat.unpair_pair k i)
      exact hk.symm.trans (by rw [amp_eq, he]; rfl)⟩

private def backLevels (b : BooleanErdosModel) := decode (unpack (level (forget b)))

private theorem back_card (b : BooleanErdosModel) (k : ℕ) :
    (backLevels b k).card = (level (forget b) k).card := by
  rw [backLevels, card_decode, ← congrFun (pack_unpack b) k]
  exact (Finset.card_map _).symm

private def back (b : BooleanErdosModel) : CompleteErdos :=
  realize (backLevels b) (decode_disjoint _) ((summable_energy (forget b)).congr
    fun k ↦ by simp only [energy, back_card])

private theorem level_back (b : BooleanErdosModel) : level (back b) = backLevels b :=
  level_realize ..

private theorem forget_forward (x : CompleteErdos) : forget (forward x) = packedPoint x := rfl

private theorem realizes_norm {x y : CompleteErdos} (h : ∀ k, (level y k).card = (level x k).card) :
    ‖y.val‖ = ‖x.val‖ := by
  have he : ‖y.val‖ ^ 2 = ‖x.val‖ ^ 2 := by
    rw [norm_sq_eq, norm_sq_eq]
    exact tsum_congr fun k ↦ by simp only [energy, h]
  nlinarith [norm_nonneg y.val, norm_nonneg x.val]

private theorem tendsto_relabel {ι : Type*} {l : Filter ι} {u v : ι → CompleteErdos}
    {x y : CompleteErdos} (hu : Tendsto u l (𝓝 x))
    (hs : ∀ k, ∀ᶠ j in l, level (v j) k = level y k)
    (he : ∀ j k, (level (v j) k).card = (level (u j) k).card)
    (he' : ∀ k, (level y k).card = (level x k).card) : Tendsto v l (𝓝 y) := by
  apply tendsto_subtype_rng.mpr
  apply CompleteErdos.tendsto_of_coordinates_and_norm _ y.val (coord_of_levels hs)
  have hn : Tendsto (fun j ↦ ‖(u j).val‖) l (𝓝 ‖x.val‖) :=
    (tendsto_subtype_rng.mp hu).norm
  simpa only [realizes_norm (he _), realizes_norm he'] using hn

private theorem continuous_forward : Continuous forward := by
  apply continuous_iff_continuousAt.mpr
  intro x
  apply tendsto_subtype_rng.mpr
  change Tendsto (fun z ↦ (packedPoint z).val) (𝓝 x) (𝓝 (packedPoint x).val)
  apply continuous_subtypeVal.continuousAt.tendsto.comp
  apply tendsto_relabel (u := id) (x := x) tendsto_id
  · intro k
    have h := (eventually_encode_decode (eventually_level x) k).1
    filter_upwards [h] with j hj
    simp only [level_packed, forwardLevels, pack, hj]
  · intro j k
    rw [level_packed]
    exact forward_card j k
  · intro k
    rw [level_packed]
    exact forward_card x k

private theorem continuous_back : Continuous back := by
  apply continuous_iff_continuousAt.mpr
  intro b
  have hc : Continuous forget := continuous_subtypeVal.subtype_mk _
  apply tendsto_relabel (hc.tendsto b)
  · intro k
    have h (i : ℕ) : ∀ᶠ j in 𝓝 b, unpack (level (forget j)) i = unpack (level (forget b)) i :=
      ((hc.tendsto b).eventually (eventually_level _ i)).mono fun j hj ↦ by simp only [unpack, hj]
    simpa only [level_back, backLevels] using (eventually_encode_decode h k).2
  · intro j k
    rw [level_back]
    exact back_card j k
  · intro k
    rw [level_back]
    exact back_card b k

/-- The reciprocal-coordinate model is homeomorphic to the weighted Boolean sequence space. -/
def homeomorph : CompleteErdos ≃ₜ BooleanErdosModel where
  toFun := forward
  invFun := back
  left_inv x := level_injective (by
    simp only [level_back, backLevels, forget_forward, level_packed, forwardLevels,
      unpack_pack, decode_encode _ (level_disjoint x)])
  right_inv b := by
    apply Subtype.ext
    exact congrArg (fun z : CompleteErdos ↦ z.val) (level_injective
      (a₁ := forget (forward (back b))) (a₂ := forget b)
      (by simp only [forget_forward, level_packed, forwardLevels, level_back, backLevels,
            encode_decode, pack_unpack]))
  continuous_toFun := continuous_forward
  continuous_invFun := continuous_back

end TopologyByExample.OpenProblems.Solutions.ErdosCoding

end
end _Consolidated_006

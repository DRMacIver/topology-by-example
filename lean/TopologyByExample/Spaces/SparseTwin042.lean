/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Topology.Covering.Quotient
import Mathlib.Analysis.Convex.Contractible
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SingularHomologyHurewicz
import TopologyByExample.Theorems.CWComplexExclusionsBase
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.SparseTwin042`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.KleinBottle
section _Consolidated_001

/-!
# The Klein bottle

We construct the Klein bottle `TopologyByExample.KleinBottle` as the orbit space of the free,
properly discontinuous action of the Klein bottle group `KleinGroup ≅ ℤ ⋊ ℤ` on `ℝ × ℝ`:
`(m, n) • (x, y) = (x + m, (-1)^m * y + n)`.

From the universal covering map `ℝ × ℝ → KleinBottle` and the standard 4-cell decomposition
(one 0-cell, two 1-cells, one 2-cell) we establish:

* `KleinBottle` is compact, Hausdorff, path-connected, and a CW-complex
  (`KleinBottle.cwComplexSpace`).
* `KleinBottle` is aspherical (`KleinBottle.asphericalSpace`), since its universal cover `ℝ × ℝ`
  is contractible.
* `KleinBottle` has torsion-free fundamental group
  (`KleinBottle.torsionFreeFundamentalGroupSpace`), isomorphic to `KleinGroupᵐᵒᵖ`.
* `KleinBottle` does not have torsion-free integral homology
  (`KleinBottle.not_torsionFreeHomologySpace`), since by the Hurewicz isomorphism its first
  integral homology is isomorphic to the abelianization of `KleinGroup`, which has an element of
  order `2`.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric

namespace TopologyByExample

/-! ### The Klein bottle fundamental group `ℤ ⋊ ℤ` -/

/-- The fundamental group of the Klein bottle, `ℤ ⋊ ℤ` with multiplication
`(m₁, n₁) * (m₂, n₂) = (m₁ + m₂, n₁ + (-1)^m₁ * n₂)`. -/
@[ext]
structure KleinGroup where
  /-- The glide-reflection coordinate. -/
  fst : ℤ
  /-- The vertical translation coordinate. -/
  snd : ℤ
  deriving DecidableEq

namespace KleinGroup

/-- The parity sign `(-1)^m ∈ {1, -1}` of an integer `m`. -/
def sign (m : ℤ) : ℤ := if Even m then 1 else -1

theorem sign_zero : sign 0 = 1 := by simp only [sign, Even.zero, ↓reduceIte]

theorem sign_one : sign 1 = -1 := by simp only [sign, Int.not_even_one, ↓reduceIte, Int.reduceNeg]

theorem sign_add (m₁ m₂ : ℤ) : sign (m₁ + m₂) = sign m₁ * sign m₂ := by
  unfold sign
  by_cases h₁ : Even m₁ <;> by_cases h₂ : Even m₂ <;> simp [Int.even_add, h₁, h₂]

theorem sign_neg (m : ℤ) : sign (-m) = sign m := by
  simp only [sign, even_neg, Int.reduceNeg]

theorem sign_mul_self (m : ℤ) : sign m * sign m = 1 := by
  unfold sign
  split_ifs <;> norm_num

theorem sign_mul_self_real (m : ℤ) : (sign m : ℝ) * (sign m : ℝ) = 1 := by
  exact_mod_cast sign_mul_self m

theorem sign_abs_real (m : ℤ) : |(sign m : ℝ)| = 1 := by
  unfold sign
  split_ifs <;> norm_num

theorem sign_cast_zmod2 (m : ℤ) : (sign m : ZMod 2) = 1 := by
  unfold sign
  split_ifs <;> decide

instance : Group KleinGroup where
  mul g h := ⟨g.fst + h.fst, g.snd + sign g.fst * h.snd⟩
  one := ⟨0, 0⟩
  inv g := ⟨-g.fst, -(sign g.fst * g.snd)⟩
  mul_assoc g h k := by
    apply KleinGroup.ext
    · change g.fst + h.fst + k.fst = g.fst + (h.fst + k.fst); ring
    · change g.snd + sign g.fst * h.snd + sign (g.fst + h.fst) * k.snd =
        g.snd + sign g.fst * (h.snd + sign h.fst * k.snd)
      rw [sign_add]; ring
  one_mul g := by
    apply KleinGroup.ext
    · change 0 + g.fst = g.fst; ring
    · change 0 + sign 0 * g.snd = g.snd; rw [sign_zero]; ring
  mul_one g := by
    apply KleinGroup.ext
    · change g.fst + 0 = g.fst; ring
    · change g.snd + sign g.fst * 0 = g.snd; ring
  inv_mul_cancel g := by
    apply KleinGroup.ext
    · change -g.fst + g.fst = 0; ring
    · change -(sign g.fst * g.snd) + sign (-g.fst) * g.snd = 0
      rw [sign_neg]; ring

@[simp] theorem one_fst : (1 : KleinGroup).fst = 0 := rfl
@[simp] theorem one_snd : (1 : KleinGroup).snd = 0 := rfl
@[simp] theorem mul_fst (g h : KleinGroup) : (g * h).fst = g.fst + h.fst := rfl
@[simp] theorem mul_snd (g h : KleinGroup) : (g * h).snd = g.snd + sign g.fst * h.snd := rfl
@[simp] theorem inv_fst (g : KleinGroup) : g⁻¹.fst = -g.fst := rfl
@[simp] theorem inv_snd (g : KleinGroup) : g⁻¹.snd = -(sign g.fst * g.snd) := rfl

theorem pow_fst (g : KleinGroup) (n : ℕ) : (g ^ n).fst = n * g.fst := by
  induction n with
  | zero => simp only [pow_zero, one_fst, CharP.cast_eq_zero, zero_mul]
  | succ n ih =>
    rw [pow_succ, mul_fst, ih]
    push_cast
    ring

theorem pow_snd_of_fst_eq_zero {g : KleinGroup} (hg : g.fst = 0) (n : ℕ) :
    (g ^ n).snd = n * g.snd := by
  induction n with
  | zero => simp only [pow_zero, one_snd, CharP.cast_eq_zero, zero_mul]
  | succ n ih =>
    rw [pow_succ, mul_snd, pow_fst, hg, mul_zero, sign_zero, one_mul, ih]
    push_cast
    ring

/-- `KleinGroup` is torsion-free. -/
theorem eq_one_of_pow_eq_one {g : KleinGroup} {n : ℕ} (hn : n ≠ 0) (hgn : g ^ n = 1) :
    g = 1 := by
  have h1 : (g ^ n).fst = 0 := congrArg KleinGroup.fst hgn
  rw [pow_fst] at h1
  have hfst : g.fst = 0 := (mul_eq_zero.mp h1).resolve_left (Nat.cast_ne_zero.mpr hn)
  have h2 : (g ^ n).snd = 0 := congrArg KleinGroup.snd hgn
  rw [pow_snd_of_fst_eq_zero hfst] at h2
  have hsnd : g.snd = 0 := (mul_eq_zero.mp h2).resolve_left (Nat.cast_ne_zero.mpr hn)
  ext <;> assumption

/-- The homomorphism `(m, n) ↦ n mod 2` into `ZMod 2`. -/
def mod2Hom : KleinGroup →* Multiplicative (ZMod 2) where
  toFun g := Multiplicative.ofAdd (g.snd : ZMod 2)
  map_one' := by simp only [one_snd, Int.cast_zero, ofAdd_zero]
  map_mul' g h := by
    apply Multiplicative.toAdd.injective
    simp only [mul_snd, Int.cast_add, Int.cast_mul, sign_cast_zmod2, one_mul, ofAdd_add, toAdd_mul,
        toAdd_ofAdd]

/-- The abelianization of `KleinGroup` has an element of order `2`. -/
theorem exists_order_two_abelianization :
    ∃ x : Group.Abelianization KleinGroup, x ≠ 1 ∧ x ^ 2 = 1 := by
  let a : KleinGroup := ⟨1, 0⟩
  let b : KleinGroup := ⟨0, 1⟩
  refine ⟨Group.Abelianization.of b, ?_, ?_⟩
  · intro h
    have hval := congrArg (Group.Abelianization.lift mod2Hom) h
    have h10 : (1 : ZMod 2) = 0 := by
      have h1 := congrArg Multiplicative.toAdd hval
      simp only [mod2Hom, Group.Abelianization.lift_apply_of, MonoidHom.coe_mk, OneHom.coe_mk,
          Int.cast_one, toAdd_ofAdd, map_one, toAdd_one, one_ne_zero, b] at h1
    exact one_ne_zero h10
  · have hconj : a * b * a⁻¹ = b⁻¹ := by
      ext <;> simp [a, b, sign_one, sign_zero]
    have hof : Group.Abelianization.of b = (Group.Abelianization.of b)⁻¹ := by
      calc Group.Abelianization.of b
          = Group.Abelianization.of a * Group.Abelianization.of b *
              (Group.Abelianization.of a)⁻¹ := by
            rw [mul_comm (Group.Abelianization.of a) (Group.Abelianization.of b),
              mul_assoc, mul_inv_cancel, mul_one]
        _ = Group.Abelianization.of (a * b * a⁻¹) := by simp only [mul_inv_cancel_comm, map_mul,
            map_inv]
        _ = Group.Abelianization.of b⁻¹ := by rw [hconj]
        _ = (Group.Abelianization.of b)⁻¹ := map_inv _ _
    rw [sq]
    calc Group.Abelianization.of b * Group.Abelianization.of b
        = Group.Abelianization.of b * (Group.Abelianization.of b)⁻¹ := by nth_rw 2 [hof]
      _ = 1 := mul_inv_cancel _

/-! ### Isometric action of `KleinGroup` on `ℝ × ℝ` -/

instance : MulAction KleinGroup (ℝ × ℝ) where
  smul g p := (p.1 + g.fst, (sign g.fst : ℝ) * p.2 + g.snd)
  one_smul p := by
    apply Prod.ext
    · change p.1 + (0 : ℤ) = p.1; simp only [Int.cast_zero, add_zero]
    · change (sign 0 : ℝ) * p.2 + (0 : ℤ) = p.2; simp only [sign_zero, Int.cast_one, one_mul,
        Int.cast_zero, add_zero]
  mul_smul g h p := by
    apply Prod.ext
    · change p.1 + ((g.fst + h.fst : ℤ) : ℝ) = (p.1 + h.fst) + g.fst; push_cast; ring
    · change (sign (g.fst + h.fst) : ℝ) * p.2 + ((g.snd + sign g.fst * h.snd : ℤ) : ℝ) =
        (sign g.fst : ℝ) * ((sign h.fst : ℝ) * p.2 + h.snd) + g.snd
      rw [sign_add]; push_cast; ring

theorem smul_def (g : KleinGroup) (p : ℝ × ℝ) :
    g • p = (p.1 + g.fst, (sign g.fst : ℝ) * p.2 + g.snd) := rfl

theorem continuous_const_smul (g : KleinGroup) : Continuous (fun p : ℝ × ℝ ↦ g • p) :=
  (continuous_fst.add continuous_const).prodMk
    ((continuous_const.mul continuous_snd).add continuous_const)

theorem dist_smul_smul (g : KleinGroup) (p q : ℝ × ℝ) : dist (g • p) (g • q) = dist p q := by
  rw [Prod.dist_eq, Prod.dist_eq]
  congr 1
  · simp only [smul_def, dist_add_right, Real.dist_eq]
  · simp only [smul_def, Real.dist_eq]
    rw [show (sign g.fst : ℝ) * p.2 + g.snd - ((sign g.fst : ℝ) * q.2 + g.snd) =
        (sign g.fst : ℝ) * (p.2 - q.2) by ring, abs_mul, sign_abs_real, one_mul]

/-- Every non-identity element of `KleinGroup` moves every point of `ℝ × ℝ` by distance `≥ 1`. -/
theorem one_le_dist_smul {g : KleinGroup} (hg : g ≠ 1) (p : ℝ × ℝ) : 1 ≤ dist (g • p) p := by
  rw [Prod.dist_eq]
  by_cases h1 : g.fst ≠ 0
  · refine le_max_of_le_left ?_
    simp only [smul_def, Real.dist_eq, add_sub_cancel_left]
    exact_mod_cast Int.one_le_abs h1
  · push Not at h1
    have h2 : g.snd ≠ 0 := fun hs ↦ hg (by ext <;> assumption)
    refine le_max_of_le_right ?_
    simp only [smul_def, h1, sign_zero, Int.cast_one, one_mul, Real.dist_eq, add_sub_cancel_left]
    exact_mod_cast Int.one_le_abs h2

/-- Every point of `ℝ × ℝ` has an orbit representative in `[0, 1] × [0, 1]`. -/
theorem exists_mem_unitSquare (p : ℝ × ℝ) :
    ∃ g : KleinGroup, (g • p).1 ∈ Icc (0 : ℝ) 1 ∧ (g • p).2 ∈ Icc (0 : ℝ) 1 := by
  let m : ℤ := -⌊p.1⌋
  let y' : ℝ := (sign m : ℝ) * p.2
  let n : ℤ := -⌊y'⌋
  refine ⟨⟨m, n⟩, ?_, ?_⟩
  · simp only [smul_def, m, Int.cast_neg, mem_Icc]
    exact ⟨by linarith [Int.floor_le p.1], by linarith [Int.lt_floor_add_one p.1]⟩
  · simp only [smul_def, n, Int.cast_neg, mem_Icc]
    exact ⟨by linarith [Int.floor_le y'], by linarith [Int.lt_floor_add_one y']⟩

/-- Every point of `ℝ × ℝ` has a unique orbit representative in `[0, 1) × [0, 1)`. -/
theorem exists_mem_halfOpenSquare (p : ℝ × ℝ) :
    ∃ g : KleinGroup, (g • p).1 ∈ Ico (0 : ℝ) 1 ∧ (g • p).2 ∈ Ico (0 : ℝ) 1 := by
  let m : ℤ := -⌊p.1⌋
  let y' : ℝ := (sign m : ℝ) * p.2
  let n : ℤ := -⌊y'⌋
  refine ⟨⟨m, n⟩, ?_, ?_⟩
  · simp only [smul_def, m, Int.cast_neg, mem_Ico]
    exact ⟨by linarith [Int.floor_le p.1], by linarith [Int.lt_floor_add_one p.1]⟩
  · simp only [smul_def, n, Int.cast_neg, mem_Ico]
    exact ⟨by linarith [Int.floor_le y'], by linarith [Int.lt_floor_add_one y']⟩

/-- Two points of `[0, 1) × [0, 1)` in the same `KleinGroup`-orbit are equal. -/
theorem eq_of_smul_mem_halfOpenSquare {p q : ℝ × ℝ} {g : KleinGroup}
    (hp1 : p.1 ∈ Ico (0 : ℝ) 1) (hp2 : p.2 ∈ Ico (0 : ℝ) 1)
    (hq1 : q.1 ∈ Ico (0 : ℝ) 1) (hq2 : q.2 ∈ Ico (0 : ℝ) 1)
    (h : g • p = q) : g = 1 ∧ p = q := by
  have h1 : p.1 + g.fst = q.1 := congrArg Prod.fst h
  have h2 : (sign g.fst : ℝ) * p.2 + g.snd = q.2 := congrArg Prod.snd h
  have hfst : g.fst = 0 := by
    have hlt : |(g.fst : ℝ)| < 1 := abs_lt.mpr ⟨by linarith [hp1.1, hp1.2, hq1.1, hq1.2],
      by linarith [hp1.1, hp1.2, hq1.1, hq1.2]⟩
    exact Int.abs_lt_one_iff.mp (by exact_mod_cast hlt)
  rw [hfst, sign_zero, Int.cast_one, one_mul] at h2
  have hsnd : g.snd = 0 := by
    have hlt : |(g.snd : ℝ)| < 1 := abs_lt.mpr ⟨by linarith [hp2.1, hp2.2, hq2.1, hq2.2],
      by linarith [hp2.1, hp2.2, hq2.1, hq2.2]⟩
    exact Int.abs_lt_one_iff.mp (by exact_mod_cast hlt)
  have hg1 : g = 1 := by ext <;> assumption
  exact ⟨hg1, by rwa [hg1, one_smul] at h⟩

end KleinGroup

/-! ### The Klein bottle as a quotient space -/

/-- The Klein bottle, constructed as the orbit space of `KleinGroup` acting on `ℝ × ℝ`. -/
def KleinBottle : Type := Quotient (MulAction.orbitRel KleinGroup (ℝ × ℝ))

namespace KleinBottle

instance : TopologicalSpace KleinBottle :=
  inferInstanceAs (TopologicalSpace (Quotient (MulAction.orbitRel KleinGroup (ℝ × ℝ))))

/-- The universal covering projection `ℝ × ℝ → KleinBottle`. -/
def mk : ℝ × ℝ → KleinBottle := Quotient.mk (MulAction.orbitRel KleinGroup (ℝ × ℝ))

theorem continuous_mk : Continuous mk := continuous_quotient_mk'

theorem surjective_mk : Surjective mk := Quotient.mk_surjective

theorem mk_eq_iff {p q : ℝ × ℝ} : mk p = mk q ↔ ∃ g : KleinGroup, g • q = p :=
  Quotient.eq (r := MulAction.orbitRel KleinGroup (ℝ × ℝ))

theorem mk_smul (g : KleinGroup) (p : ℝ × ℝ) : mk (g • p) = mk p :=
  mk_eq_iff.mpr ⟨g, rfl⟩

/-- The projection `mk : ℝ × ℝ → KleinBottle` is an open map. -/
theorem isOpenMap_mk : IsOpenMap mk := by
  intro U hU
  have hq : IsQuotientMap mk := isQuotientMap_quotient_mk'
  rw [← hq.isOpen_preimage]
  have hpre : mk ⁻¹' (mk '' U) = ⋃ g : KleinGroup, (fun p : ℝ × ℝ ↦ g • p) ⁻¹' U := by
    ext p
    simp only [mem_preimage, mem_image, mem_iUnion]
    constructor
    · rintro ⟨q, hqU, hqp⟩
      obtain ⟨g, hg⟩ := mk_eq_iff.mp hqp
      exact ⟨g, by rwa [hg]⟩
    · rintro ⟨g, hgp⟩
      exact ⟨g • p, hgp, mk_smul g p⟩
  rw [hpre]
  exact isOpen_iUnion fun g ↦ hU.preimage (KleinGroup.continuous_const_smul g)

/-- The Klein bottle is Hausdorff. -/
instance : T2Space KleinBottle := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, rfl⟩ := surjective_mk x
  obtain ⟨q, rfl⟩ := surjective_mk y
  have hne : ∀ g : KleinGroup, g • p ≠ q := fun g hg ↦ hxy (mk_eq_iff.mpr ⟨g⁻¹, by
    rw [← hg, inv_smul_smul]⟩)
  let M : ℤ := ⌈|q.1 - p.1|⌉ + 1
  let N : ℤ := ⌈|q.2| + |p.2|⌉ + 1
  let box : Finset KleinGroup :=
    ((Finset.Icc (-M) M) ×ˢ (Finset.Icc (-N) N)).map
      ⟨fun ab ↦ ⟨ab.1, ab.2⟩, fun a b h ↦ by cases a; cases b; simpa using h⟩
  have hbox_pos : ∀ g ∈ box, 0 < dist (g • p) q := fun g _ ↦ dist_pos.mpr (hne g)
  let r : ℝ := if h : box.Nonempty then
    min (1 / 2) ((box.inf' h fun g ↦ dist (g • p) q) / 2) else 1 / 2
  have hr_pos : 0 < r := by
    dsimp only [r]
    split_ifs with h
    · apply lt_min (by norm_num)
      have : 0 < box.inf' h fun g ↦ dist (g • p) q :=
        (Finset.lt_inf'_iff h).mpr hbox_pos
      linarith
    · norm_num
  refine ⟨mk '' Metric.ball p r, mk '' Metric.ball q r,
    isOpenMap_mk _ isOpen_ball, isOpenMap_mk _ isOpen_ball,
    ⟨p, mem_ball_self hr_pos, rfl⟩, ⟨q, mem_ball_self hr_pos, rfl⟩, ?_⟩
  rw [Set.disjoint_left]
  rintro _ ⟨p', hp', rfl⟩ ⟨q', hq', hmk⟩
  obtain ⟨g, hg⟩ := mk_eq_iff.mp hmk
  have hdist : dist (g • p) q < 2 * r := by
    have h1 : dist (g • p) q' = dist p p' := by
      rw [← hg]; exact KleinGroup.dist_smul_smul g p p'
    have h2 : dist p p' < r := by rw [dist_comm]; exact hp'
    have h3 : dist q' q < r := hq'
    linarith [dist_triangle (g • p) q' q]
  have hr_half : r ≤ 1 / 2 := by
    dsimp only [r]
    split_ifs <;> [exact min_le_left _ _; exact le_rfl]
  have hlt1 : dist (g • p) q < 1 := by linarith
  have hg_mem : g ∈ box := by
    have h1 : |(p.1 + g.fst) - q.1| < 1 := by
      have hmax : max (dist (g • p).1 q.1) (dist (g • p).2 q.2) < 1 := by
        simpa only [max_lt_iff, Prod.dist_eq] using hlt1
      simpa only [gt_iff_lt, KleinGroup.smul_def,
          Real.dist_eq] using (le_max_left _ _).trans_lt hmax
    have h2 : |(KleinGroup.sign g.fst : ℝ) * p.2 + g.snd - q.2| < 1 := by
      have hmax : max (dist (g • p).1 q.1) (dist (g • p).2 q.2) < 1 := by
        simpa only [max_lt_iff, Prod.dist_eq] using hlt1
      simpa only [gt_iff_lt, KleinGroup.smul_def,
          Real.dist_eq] using (le_max_right _ _).trans_lt hmax
    have hm_le : |(g.fst : ℝ)| ≤ (M : ℝ) := by
      have htri : |(g.fst : ℝ)| ≤ |(p.1 + g.fst) - q.1| + |q.1 - p.1| := by
        calc |(g.fst : ℝ)| = |((p.1 + g.fst) - q.1) + (q.1 - p.1)| := by congr 1; ring
          _ ≤ |(p.1 + g.fst) - q.1| + |q.1 - p.1| := abs_add_le _ _
      have hceil : |q.1 - p.1| ≤ (⌈|q.1 - p.1|⌉ : ℝ) := Int.le_ceil _
      push_cast [M]
      linarith
    have hn_le : |(g.snd : ℝ)| ≤ (N : ℝ) := by
      have htri : |(g.snd : ℝ)| ≤ |(KleinGroup.sign g.fst : ℝ) * p.2 + g.snd - q.2| +
          |q.2 - (KleinGroup.sign g.fst : ℝ) * p.2| := by
        calc |(g.snd : ℝ)|
            = |((KleinGroup.sign g.fst : ℝ) * p.2 + g.snd - q.2) +
                (q.2 - (KleinGroup.sign g.fst : ℝ) * p.2)| := by congr 1; ring
          _ ≤ |(KleinGroup.sign g.fst : ℝ) * p.2 + g.snd - q.2| +
                |q.2 - (KleinGroup.sign g.fst : ℝ) * p.2| := abs_add_le _ _
      have htri2 : |q.2 - (KleinGroup.sign g.fst : ℝ) * p.2| ≤ |q.2| + |p.2| := by
        calc |q.2 - (KleinGroup.sign g.fst : ℝ) * p.2|
            ≤ |q.2| + |(KleinGroup.sign g.fst : ℝ) * p.2| := abs_sub _ _
          _ = |q.2| + |p.2| := by rw [abs_mul, KleinGroup.sign_abs_real, one_mul]
      have hceil : |q.2| + |p.2| ≤ (⌈|q.2| + |p.2|⌉ : ℝ) := Int.le_ceil _
      push_cast [N]
      linarith
    have hm_int : |g.fst| ≤ M := by exact_mod_cast hm_le
    have hn_int : |g.snd| ≤ N := by exact_mod_cast hn_le
    rw [Finset.mem_map]
    refine ⟨(g.fst, g.snd), Finset.mem_product.mpr ⟨?_, ?_⟩, rfl⟩
    · exact Finset.mem_Icc.mpr (abs_le.mp hm_int)
    · exact Finset.mem_Icc.mpr (abs_le.mp hn_int)
  have hne_box : box.Nonempty := ⟨g, hg_mem⟩
  have hinf : box.inf' hne_box (fun k ↦ dist (k • p) q) ≤ dist (g • p) q :=
    Finset.inf'_le _ hg_mem
  have hr_le : r ≤ (box.inf' hne_box fun k ↦ dist (k • p) q) / 2 := by
    dsimp only [r]
    split_ifs
    exact min_le_right _ _
  linarith

instance : Nonempty KleinBottle := ⟨mk (0, 0)⟩

instance : PathConnectedSpace KleinBottle :=
  pathConnectedSpace_iff_univ.mpr
    (by
      rw [← surjective_mk.range_eq, ← image_univ]
      exact (pathConnectedSpace_iff_univ.mp inferInstance).image' continuous_mk.continuousOn)

instance : PreconnectedSpace KleinBottle := inferInstance

instance : CompactSpace KleinBottle := by
  rw [← isCompact_univ_iff]
  have hsq : IsCompact (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) := isCompact_Icc.prod isCompact_Icc
  have hcov : mk '' (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨p, rfl⟩ := surjective_mk x
    obtain ⟨g, h1, h2⟩ := KleinGroup.exists_mem_unitSquare p
    exact ⟨g • p, ⟨h1, h2⟩, mk_smul g p⟩
  rw [← hcov]
  exact hsq.image continuous_mk

/-- `mk : ℝ × ℝ → KleinBottle` is a quotient covering map for `KleinGroup`. -/
theorem isQuotientCoveringMap_mk :
    @IsQuotientCoveringMap (ℝ × ℝ) KleinBottle _ _ mk KleinGroup _ inferInstance where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul := KleinGroup.continuous_const_smul
  apply_eq_iff_mem_orbit := fun {p q} ↦ mk_eq_iff
  disjoint := fun e ↦ by
    refine ⟨Metric.ball e (1 / 2), Metric.ball_mem_nhds e (by norm_num),
      fun g ⟨y, ⟨x, hx, hgx⟩, hy⟩ ↦ ?_⟩
    by_contra hg
    have h1 := KleinGroup.one_le_dist_smul hg x
    have hx' : dist x e < 1 / 2 := hx
    have hgx' : g • x = y := hgx
    have hy' : dist (g • x) e < 1 / 2 := by rw [hgx']; exact hy
    have htri : dist (g • x) x ≤ dist (g • x) e + dist e x := dist_triangle _ _ _
    rw [dist_comm e x] at htri
    linarith

/-! ### Homotopy and homology properties -/

/-- The Klein bottle is aspherical (covered by the contractible plane `ℝ × ℝ`). -/
theorem asphericalSpace : AsphericalSpace KleinBottle := by
  have : AsphericalSpace (ℝ × ℝ) := CWComplexes.contractible_aspherical
  exact CWComplexes.isCoveringMap_aspherical_of_aspherical
    isQuotientCoveringMap_mk.isCoveringMap surjective_mk

/-- The fundamental group of `KleinBottle` at every basepoint is isomorphic to `KleinGroupᵐᵒᵖ`. -/
theorem fundamentalGroupMulEquiv (x : KleinBottle) :
    Nonempty (FundamentalGroup KleinBottle x ≃* KleinGroupᵐᵒᵖ) := by
  obtain ⟨e, he⟩ := surjective_mk x
  exact ⟨@IsQuotientCoveringMap.fundamentalGroupEquiv (ℝ × ℝ) KleinBottle _ _
    mk KleinGroup _ inferInstance isQuotientCoveringMap_mk x ⟨e, he⟩ inferInstance⟩

/-- The Klein bottle has torsion-free fundamental group. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace KleinBottle :=
  ⟨fun x g n hn hgn ↦ by
    obtain ⟨e⟩ := fundamentalGroupMulEquiv x
    apply e.injective
    rw [map_one]
    have hpow : (MulOpposite.unop (e g)) ^ n = 1 := by
      have h := congrArg (fun u ↦ MulOpposite.unop (e u)) hgn
      simpa only [map_pow, MulOpposite.unop_pow, map_one, MulOpposite.unop_one] using h
    have h1 := KleinGroup.eq_one_of_pow_eq_one hn hpow
    exact MulOpposite.unop_injective (by simpa using h1)⟩

/-- The Klein bottle does not have torsion-free integral homology (`H₁(K; ℤ) ≅ ℤ ⊕ ℤ/2ℤ`). -/
theorem not_torsionFreeHomologySpace : ¬ TorsionFreeHomologySpace KleinBottle := by
  intro hTF
  let x₀ : KleinBottle := mk (0, 0)
  obtain ⟨e⟩ := fundamentalGroupMulEquiv x₀
  obtain ⟨u, hu_ne, hu_sq⟩ := KleinGroup.exists_order_two_abelianization
  let ψ : KleinGroup →* Multiplicative (SingularHomology ℤ KleinBottle 1) :=
    { toFun := fun g ↦ hurewiczH1 x₀
        (Group.Abelianization.of (e.symm (MulOpposite.op g)))
      map_one' := by simp only [MulOpposite.op_one, map_one]
      map_mul' := fun g h ↦ by
        rw [MulOpposite.op_mul, map_mul, map_mul, map_mul, mul_comm] }
  let χ : Group.Abelianization (FundamentalGroup KleinBottle x₀) →*
      Group.Abelianization KleinGroup :=
    Group.Abelianization.lift
      { toFun := fun γ ↦ Group.Abelianization.of (MulOpposite.unop (e γ))
        map_one' := by simp only [map_one, MulOpposite.unop_one]
        map_mul' := fun γ₁ γ₂ ↦ by
          rw [map_mul, MulOpposite.unop_mul, map_mul, mul_comm] }
  let z_mul : Multiplicative (SingularHomology ℤ KleinBottle 1) :=
    Group.Abelianization.lift ψ u
  let z : SingularHomology ℤ KleinBottle 1 := Multiplicative.toAdd z_mul
  have hz_two : 2 • z = 0 := by
    apply Multiplicative.ofAdd.injective
    have hpow : z_mul ^ 2 = 1 := by
      rw [← map_pow, hu_sq, map_one]
    simpa [z] using hpow
  have hz_zero : z = 0 := hTF.out 1 z 2 (by norm_num) hz_two
  have hz_mul_one : z_mul = 1 := by
    apply Multiplicative.toAdd.injective
    simpa [z] using hz_zero
  have hcomp : ∀ w : Group.Abelianization KleinGroup,
      χ ((hurewiczH1 x₀).symm (Group.Abelianization.lift ψ w)) = w := by
    intro w
    refine QuotientGroup.induction_on w fun g ↦ ?_
    change χ ((hurewiczH1 x₀).symm (ψ g)) = Group.Abelianization.of g
    simp only [MonoidHom.coe_mk, OneHom.coe_mk, MulEquiv.symm_apply_apply,
        Group.Abelianization.lift_apply_of, MulEquiv.apply_symm_apply, MulOpposite.unop_op, χ, ψ]
  have hu1 : u = 1 := by
    have := hcomp u
    change χ ((hurewiczH1 x₀).symm z_mul) = u at this
    rw [hz_mul_one, map_one, map_one] at this
    exact this.symm
  exact hu_ne hu1

/-! ### CW-complex structure on `KleinBottle` (1 zero-cell, 2 one-cells, 1 two-cell) -/

section CWStructure

/-- Helper: map `[-1, 1]` to `[0, 1]` via `t ↦ (t + 1) / 2`. -/
private def rescale (t : ℝ) : ℝ := (t + 1) / 2

private theorem continuous_rescale : Continuous rescale :=
  (continuous_id.add continuous_const).div_const 2

private theorem rescale_mem_Ioo {t : ℝ} (ht : |t| < 1) : rescale t ∈ Ioo (0 : ℝ) 1 := by
  rcases abs_lt.mp ht with ⟨h1, h2⟩
  exact ⟨by unfold rescale; linarith, by unfold rescale; linarith⟩

/-- Coordinate extraction for points of `KleinBottle` via the unique representative in `[0, 1)²`. -/
private def rep (z : KleinBottle) : ℝ × ℝ :=
  (KleinGroup.exists_mem_halfOpenSquare (Quotient.out z)).choose • Quotient.out z

private theorem mk_rep (z : KleinBottle) : mk (rep z) = z := by
  dsimp only [rep]
  rw [mk_smul]
  exact Quotient.out_eq z

private theorem rep_mem (z : KleinBottle) :
    (rep z).1 ∈ Ico (0 : ℝ) 1 ∧ (rep z).2 ∈ Ico (0 : ℝ) 1 :=
  (KleinGroup.exists_mem_halfOpenSquare (Quotient.out z)).choose_spec

private theorem rep_mk_eq {p : ℝ × ℝ} (h1 : p.1 ∈ Ico (0 : ℝ) 1) (h2 : p.2 ∈ Ico (0 : ℝ) 1) :
    rep (mk p) = p := by
  obtain ⟨g, hg⟩ := mk_eq_iff.mp (mk_rep (mk p))
  exact (KleinGroup.eq_of_smul_mem_halfOpenSquare h1 h2
    (rep_mem (mk p)).1 (rep_mem (mk p)).2 hg).2.symm

/-- Continuity of `rep` on subsets of `[0, 1) × [0, 1)` admitting local uniqueness. -/
private theorem continuousOn_rep_image {S : Set (ℝ × ℝ)}
    (hS_sub : ∀ p ∈ S, p.1 ∈ Ico (0 : ℝ) 1 ∧ p.2 ∈ Ico (0 : ℝ) 1)
    (hS_open : ∀ p ∈ S, ∃ U : Set (ℝ × ℝ), IsOpen U ∧ p ∈ U ∧
      ∀ q ∈ U, mk q ∈ mk '' S → q ∈ S) :
    ContinuousOn rep (mk '' S) := by
  intro z hz
  obtain ⟨p, hpS, rfl⟩ := hz
  obtain ⟨U, hU_open, hpU, hU_eq⟩ := hS_open p hpS
  rw [ContinuousWithinAt, rep_mk_eq (hS_sub p hpS).1 (hS_sub p hpS).2]
  intro V hV
  have hU' : U ∩ V ∈ 𝓝 p := Filter.inter_mem (hU_open.mem_nhds hpU) hV
  obtain ⟨W, hW_sub, hW_open, hpW⟩ := _root_.mem_nhds_iff.mp hU'
  refine mem_nhdsWithin.mpr ⟨mk '' W, isOpenMap_mk W hW_open, ⟨p, hpW, rfl⟩, ?_⟩
  rintro _ ⟨⟨q, hqW, rfl⟩, hqS⟩
  have hqU : q ∈ U := (hW_sub hqW).1
  have hqV : q ∈ V := (hW_sub hqW).2
  have hq_in_S : q ∈ S := hU_eq q hqU hqS
  rw [mem_preimage, rep_mk_eq (hS_sub q hq_in_S).1 (hS_sub q hq_in_S).2]
  exact hqV

private def cell0 : PartialEquiv (Fin 0 → ℝ) KleinBottle where
  toFun _ := mk (0, 0)
  invFun _ := Fin.elim0
  source := Metric.ball 0 1
  target := {mk (0, 0)}
  map_source' _ _ := rfl
  map_target' _ _ := by
    rw [Metric.mem_ball, dist_zero_right]
    have : ‖(Fin.elim0 : Fin 0 → ℝ)‖ = 0 := by simp only [Pi.norm_def, Finset.univ_eq_empty,
        Finset.sup_eq_bot_of_isEmpty, bot_eq_zero', NNReal.coe_zero]
    linarith
  left_inv' v _ := by ext i; exact i.elim0
  right_inv' _ hx := hx.symm

private def cell1 (b : Bool) : PartialEquiv (Fin 1 → ℝ) KleinBottle where
  toFun v := if b then mk (rescale (v 0), 0) else mk (0, rescale (v 0))
  invFun z _ := if b then 2 * (rep z).1 - 1 else 2 * (rep z).2 - 1
  source := Metric.ball 0 1
  target := if b then mk '' {p : ℝ × ℝ | p.1 ∈ Ioo (0 : ℝ) 1 ∧ p.2 = 0}
    else mk '' {p : ℝ × ℝ | p.1 = 0 ∧ p.2 ∈ Ioo (0 : ℝ) 1}
  map_source' v hv := by
    have h1 : |v 0| < 1 := by
      simpa only [Fin.isValue,
          Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans_lt (mem_ball_zero_iff.mp hv)
    have hr := rescale_mem_Ioo h1
    cases b
    · exact ⟨(0, rescale (v 0)), ⟨rfl, hr⟩, rfl⟩
    · exact ⟨(rescale (v 0), 0), ⟨hr, rfl⟩, rfl⟩
  map_target' z hz := by
    rw [mem_ball_zero_iff, pi_norm_lt_iff zero_lt_one]
    intro i; fin_cases i
    cases b
    · obtain ⟨p, ⟨hp1, hp2⟩, rfl⟩ := hz
      have hp1' : p.1 ∈ Ico (0 : ℝ) 1 := by rw [hp1]; exact ⟨le_rfl, zero_lt_one⟩
      have hrep := rep_mk_eq hp1' ⟨hp2.1.le, hp2.2⟩
      simp only [Bool.false_eq_true, ↓reduceIte, hrep, Real.norm_eq_abs, abs_lt]
      exact ⟨by linarith [hp2.1], by linarith [hp2.2]⟩
    · obtain ⟨p, ⟨hp1, hp2⟩, rfl⟩ := hz
      have hp2' : p.2 ∈ Ico (0 : ℝ) 1 := by rw [hp2]; exact ⟨le_rfl, zero_lt_one⟩
      have hrep := rep_mk_eq ⟨hp1.1.le, hp1.2⟩ hp2'
      simp only [↓reduceIte, hrep, Real.norm_eq_abs, abs_lt]
      exact ⟨by linarith [hp1.1], by linarith [hp1.2]⟩
  left_inv' v hv := by
    have h1 : |v 0| < 1 := by
      simpa only [Fin.isValue,
          Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans_lt (mem_ball_zero_iff.mp hv)
    have hr := rescale_mem_Ioo h1
    ext i; fin_cases i
    cases b
    · have hrep := rep_mk_eq (p := (0, rescale (v 0))) ⟨le_rfl, zero_lt_one⟩ ⟨hr.1.le, hr.2⟩
      simp only [Bool.false_eq_true, ↓reduceIte, hrep]
      change 2 * rescale (v 0) - 1 = v 0
      unfold rescale; ring
    · have hrep := rep_mk_eq (p := (rescale (v 0), 0)) ⟨hr.1.le, hr.2⟩ ⟨le_rfl, zero_lt_one⟩
      simp only [↓reduceIte, hrep]
      change 2 * rescale (v 0) - 1 = v 0
      unfold rescale; ring
  right_inv' z hz := by
    cases b
    · obtain ⟨p, ⟨hp1, hp2⟩, rfl⟩ := hz
      have hp1' : p.1 ∈ Ico (0 : ℝ) 1 := by rw [hp1]; exact ⟨le_rfl, zero_lt_one⟩
      have hrep := rep_mk_eq hp1' ⟨hp2.1.le, hp2.2⟩
      simp only [Bool.false_eq_true, ↓reduceIte, hrep, rescale]
      congr 1; ext
      · exact hp1.symm
      · ring
    · obtain ⟨p, ⟨hp1, hp2⟩, rfl⟩ := hz
      have hp2' : p.2 ∈ Ico (0 : ℝ) 1 := by rw [hp2]; exact ⟨le_rfl, zero_lt_one⟩
      have hrep := rep_mk_eq ⟨hp1.1.le, hp1.2⟩ hp2'
      simp only [↓reduceIte, hrep, rescale]
      congr 1; ext
      · ring
      · exact hp2.symm

private def cell2 : PartialEquiv (Fin 2 → ℝ) KleinBottle where
  toFun v := mk (rescale (v 0), rescale (v 1))
  invFun z i := if i = 0 then 2 * (rep z).1 - 1 else 2 * (rep z).2 - 1
  source := Metric.ball 0 1
  target := mk '' {p : ℝ × ℝ | p.1 ∈ Ioo (0 : ℝ) 1 ∧ p.2 ∈ Ioo (0 : ℝ) 1}
  map_source' v hv := by
    have h0 : |v 0| < 1 := by
      simpa only [Fin.isValue,
          Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans_lt (mem_ball_zero_iff.mp hv)
    have h1 : |v 1| < 1 := by
      simpa only [Fin.isValue,
          Real.norm_eq_abs] using (norm_le_pi_norm v 1).trans_lt (mem_ball_zero_iff.mp hv)
    exact ⟨(rescale (v 0), rescale (v 1)), ⟨rescale_mem_Ioo h0, rescale_mem_Ioo h1⟩, rfl⟩
  map_target' z hz := by
    obtain ⟨p, ⟨hp1, hp2⟩, rfl⟩ := hz
    have hrep := rep_mk_eq ⟨hp1.1.le, hp1.2⟩ ⟨hp2.1.le, hp2.2⟩
    rw [mem_ball_zero_iff, pi_norm_lt_iff zero_lt_one]
    intro i; fin_cases i
    · simp only [Fin.zero_eta, ↓reduceIte, hrep, Real.norm_eq_abs, abs_lt]
      exact ⟨by linarith [hp1.1], by linarith [hp1.2]⟩
    · simp only [Fin.mk_one, Fin.one_eq_zero_iff, Nat.succ_ne_self, ↓reduceIte, hrep,
        Real.norm_eq_abs, abs_lt]
      exact ⟨by linarith [hp2.1], by linarith [hp2.2]⟩
  left_inv' v hv := by
    have h0 : |v 0| < 1 := by
      simpa only [Fin.isValue,
          Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans_lt (mem_ball_zero_iff.mp hv)
    have h1 : |v 1| < 1 := by
      simpa only [Fin.isValue,
          Real.norm_eq_abs] using (norm_le_pi_norm v 1).trans_lt (mem_ball_zero_iff.mp hv)
    have hrep := rep_mk_eq (p := (rescale (v 0), rescale (v 1)))
      ⟨(rescale_mem_Ioo h0).1.le, (rescale_mem_Ioo h0).2⟩
      ⟨(rescale_mem_Ioo h1).1.le, (rescale_mem_Ioo h1).2⟩
    ext i; fin_cases i
    · simp only [Fin.zero_eta, ↓reduceIte, hrep]; unfold rescale; ring
    · simp only [Fin.mk_one, Fin.one_eq_zero_iff, Nat.succ_ne_self, ↓reduceIte, hrep]
      unfold rescale; ring
  right_inv' z hz := by
    obtain ⟨p, ⟨hp1, hp2⟩, rfl⟩ := hz
    have hrep := rep_mk_eq ⟨hp1.1.le, hp1.2⟩ ⟨hp2.1.le, hp2.2⟩
    dsimp only
    rw [hrep]
    congr 1; ext <;> simp [rescale]

private theorem continuousOn_cell1_symm (b : Bool) :
    ContinuousOn (cell1 b).symm (cell1 b).target := by
  have hrep : ContinuousOn rep (cell1 b).target := by
    cases b
    · apply continuousOn_rep_image
      · rintro p ⟨hp1, hp2⟩
        exact ⟨by rw [hp1]; exact ⟨le_rfl, zero_lt_one⟩, ⟨hp2.1.le, hp2.2⟩⟩
      · rintro p ⟨hp1, hp2⟩
        refine ⟨Metric.ball p (min (min p.2 (1 - p.2)) (1 / 2)), isOpen_ball,
          mem_ball_self (lt_min (lt_min hp2.1 (by linarith [hp2.2])) (by norm_num)), ?_⟩
        rintro q hq ⟨r, ⟨hr1, hr2⟩, hmk⟩
        obtain ⟨g, hg⟩ := mk_eq_iff.mp hmk.symm
        have hq_dist : max (dist q.1 p.1) (dist q.2 p.2) < min (min p.2 (1 - p.2)) (1 / 2) := by
          simpa only [one_div, lt_min_iff, max_lt_iff, mem_ball, Prod.dist_eq] using hq
        have hq1 : |q.1| < 1 / 2 := by
          have h1 : |q.1 - p.1| < 1 / 2 := by
            have := ((le_max_left _ _).trans_lt hq_dist).trans_le (min_le_right _ _)
            simpa only [one_div, gt_iff_lt, Real.dist_eq] using this
          simpa only [one_div, gt_iff_lt, hp1, sub_zero] using h1
        have hq2 : q.2 ∈ Ioo (0 : ℝ) 1 := by
          have h2 : |q.2 - p.2| < min p.2 (1 - p.2) := by
            have := ((le_max_right _ _).trans_lt hq_dist).trans_le (min_le_left _ _)
            simpa only [lt_min_iff, Real.dist_eq] using this
          rcases abs_lt.mp h2 with ⟨hl, hr⟩
          exact ⟨by linarith [min_le_left p.2 (1 - p.2)],
            by linarith [min_le_right p.2 (1 - p.2)]⟩
        have hfst : g.fst = 0 := by
          have h1 : (g.fst : ℝ) = q.1 := by
            have := congrArg Prod.fst hg
            simpa only [KleinGroup.smul_def, hr1, zero_add] using this
          have : |(g.fst : ℝ)| < 1 := by rw [h1]; linarith [hq1]
          exact Int.abs_lt_one_iff.mp (by exact_mod_cast this)
        have hsnd : g.snd = 0 := by
          have h2 : r.2 + g.snd = q.2 := by
            have := congrArg Prod.snd hg
            simpa only [KleinGroup.smul_def, hfst, Int.cast_zero, add_zero, KleinGroup.sign_zero,
                Int.cast_one, one_mul] using this
          have : |(g.snd : ℝ)| < 1 := abs_lt.mpr
            ⟨by linarith [hr2.1, hr2.2, hq2.1, hq2.2], by linarith [hr2.1, hr2.2, hq2.1, hq2.2]⟩
          exact Int.abs_lt_one_iff.mp (by exact_mod_cast this)
        have hg1 : g = 1 := by ext <;> assumption
        rw [hg1, one_smul] at hg
        exact hg ▸ ⟨hr1, hr2⟩
    · apply continuousOn_rep_image
      · rintro p ⟨hp1, hp2⟩
        exact ⟨⟨hp1.1.le, hp1.2⟩, by rw [hp2]; exact ⟨le_rfl, zero_lt_one⟩⟩
      · rintro p ⟨hp1, hp2⟩
        refine ⟨Metric.ball p (min (min p.1 (1 - p.1)) (1 / 2)), isOpen_ball,
          mem_ball_self (lt_min (lt_min hp1.1 (by linarith [hp1.2])) (by norm_num)), ?_⟩
        rintro q hq ⟨r, ⟨hr1, hr2⟩, hmk⟩
        obtain ⟨g, hg⟩ := mk_eq_iff.mp hmk.symm
        have hq_dist : max (dist q.1 p.1) (dist q.2 p.2) < min (min p.1 (1 - p.1)) (1 / 2) := by
          simpa only [one_div, lt_min_iff, max_lt_iff, mem_ball, Prod.dist_eq] using hq
        have hq1 : q.1 ∈ Ioo (0 : ℝ) 1 := by
          have h1 : |q.1 - p.1| < min p.1 (1 - p.1) := by
            have := ((le_max_left _ _).trans_lt hq_dist).trans_le (min_le_left _ _)
            simpa only [lt_min_iff, Real.dist_eq] using this
          rcases abs_lt.mp h1 with ⟨hl, hr⟩
          exact ⟨by linarith [min_le_left p.1 (1 - p.1)],
            by linarith [min_le_right p.1 (1 - p.1)]⟩
        have hq2 : |q.2| < 1 / 2 := by
          have h2 : |q.2 - p.2| < 1 / 2 := by
            have := ((le_max_right _ _).trans_lt hq_dist).trans_le (min_le_right _ _)
            simpa only [one_div, gt_iff_lt, Real.dist_eq] using this
          simpa only [one_div, gt_iff_lt, hp2, sub_zero] using h2
        have hfst : g.fst = 0 := by
          have h1 : r.1 + g.fst = q.1 := by
            have := congrArg Prod.fst hg
            simpa only [KleinGroup.smul_def] using this
          have : |(g.fst : ℝ)| < 1 := abs_lt.mpr
            ⟨by linarith [hr1.1, hr1.2, hq1.1, hq1.2], by linarith [hr1.1, hr1.2, hq1.1, hq1.2]⟩
          exact Int.abs_lt_one_iff.mp (by exact_mod_cast this)
        have hsnd : g.snd = 0 := by
          have h2 : (g.snd : ℝ) = q.2 := by
            have := congrArg Prod.snd hg
            simpa only [KleinGroup.smul_def, hfst, Int.cast_zero, add_zero, KleinGroup.sign_zero,
                Int.cast_one, hr2, mul_zero, zero_add] using this
          have : |(g.snd : ℝ)| < 1 := by rw [h2]; linarith [hq2]
          exact Int.abs_lt_one_iff.mp (by exact_mod_cast this)
        have hg1 : g = 1 := by ext <;> assumption
        rw [hg1, one_smul] at hg
        exact hg ▸ ⟨hr1, hr2⟩
  apply continuousOn_pi.mpr
  intro _
  cases b
  · exact (continuousOn_const.mul (continuous_snd.comp_continuousOn hrep)).sub continuousOn_const
  · exact (continuousOn_const.mul (continuous_fst.comp_continuousOn hrep)).sub continuousOn_const

private theorem continuousOn_cell2_symm : ContinuousOn cell2.symm cell2.target := by
  have hrep : ContinuousOn rep cell2.target := by
    apply continuousOn_rep_image
    · rintro p ⟨hp1, hp2⟩; exact ⟨⟨hp1.1.le, hp1.2⟩, ⟨hp2.1.le, hp2.2⟩⟩
    · rintro p ⟨hp1, hp2⟩
      refine ⟨Ioo (0 : ℝ) 1 ×ˢ Ioo (0 : ℝ) 1, isOpen_Ioo.prod isOpen_Ioo, ⟨hp1, hp2⟩,
        fun q hq _ ↦ hq⟩
  apply continuousOn_pi.mpr
  intro i
  fin_cases i
  · exact (continuousOn_const.mul (continuous_fst.comp_continuousOn hrep)).sub continuousOn_const
  · exact (continuousOn_const.mul (continuous_snd.comp_continuousOn hrep)).sub continuousOn_const

private theorem cell_image_eq_target_0 : cell0 '' Metric.ball 0 1 = cell0.target :=
  cell0.image_source_eq_target

private theorem cell_image_eq_target_1 (b : Bool) :
    cell1 b '' Metric.ball 0 1 = (cell1 b).target :=
  (cell1 b).image_source_eq_target

private theorem cell_image_eq_target_2 : cell2 '' Metric.ball 0 1 = cell2.target :=
  cell2.image_source_eq_target

/-- Every point of `KleinBottle` lies in the closed 2-cell `cell2 '' closedBall 0 1`. -/
private theorem cell2_closedBall_eq_univ : cell2 '' Metric.closedBall 0 1 = univ := by
  apply eq_univ_of_forall
  intro z
  obtain ⟨p, rfl⟩ := surjective_mk z
  obtain ⟨g, h1, h2⟩ := KleinGroup.exists_mem_unitSquare p
  let q := g • p
  refine ⟨fun i ↦ if i = 0 then 2 * q.1 - 1 else 2 * q.2 - 1, ?_, ?_⟩
  · rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg zero_le_one]
    intro i; fin_cases i
    · simp only [Fin.zero_eta, ↓reduceIte, Real.norm_eq_abs, abs_le]
      exact ⟨by linarith [h1.1], by linarith [h1.2]⟩
    · simp only [Fin.mk_one, Fin.one_eq_zero_iff, Nat.succ_ne_self, ↓reduceIte,
        Real.norm_eq_abs, abs_le]
      exact ⟨by linarith [h2.1], by linarith [h2.2]⟩
  · change mk (rescale (2 * q.1 - 1), rescale (2 * q.2 - 1)) = mk p
    have : (rescale (2 * q.1 - 1), rescale (2 * q.2 - 1)) = q := by
      ext <;> simp [rescale]
    rw [this]
    exact mk_smul g p

private theorem mk_mem_cell_disjoint {p q : ℝ × ℝ}
    (hp1 : p.1 ∈ Ico (0 : ℝ) 1) (hp2 : p.2 ∈ Ico (0 : ℝ) 1)
    (hq1 : q.1 ∈ Ico (0 : ℝ) 1) (hq2 : q.2 ∈ Ico (0 : ℝ) 1)
    (h : mk p = mk q) : p = q := by
  obtain ⟨g, hg⟩ := mk_eq_iff.mp h
  exact (KleinGroup.eq_of_smul_mem_halfOpenSquare hq1 hq2 hp1 hp2 hg).2.symm

private abbrev cellType (n : ℕ) : Type :=
  match n with | 0 => Unit | 1 => Bool | 2 => Unit | _ + 3 => Empty

private abbrev cellMap (n : ℕ) : cellType n → PartialEquiv (Fin n → ℝ) KleinBottle :=
  match n with
  | 0 => fun _ ↦ cell0
  | 1 => cell1
  | 2 => fun _ ↦ cell2
  | _ + 3 => Empty.elim

private theorem cells_pairwiseDisjoint :
    (univ : Set ((n : ℕ) × cellType n)).PairwiseDisjoint
      (fun x ↦ cellMap x.1 x.2 '' Metric.ball 0 1) := by
  rintro ⟨n, i⟩ _ ⟨m, j⟩ _ hne
  dsimp only [Function.onFun]
  match n, i, m, j with
  | 0, (), 0, () => exact (hne rfl).elim
  | 1, b₁, 1, b₂ =>
    by_cases hb : b₁ = b₂
    · exact (hne (by subst hb; rfl)).elim
    · rw [cellMap, cell_image_eq_target_1, cell_image_eq_target_1, Set.disjoint_left]
      cases b₁ <;> cases b₂
      · exact (hb rfl).elim
      · rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩ ⟨q, ⟨hq1, hq2⟩, hmk⟩
        have h := mk_mem_cell_disjoint (by rw [hp1]; exact ⟨le_rfl, zero_lt_one⟩)
          ⟨hp2.1.le, hp2.2⟩ ⟨hq1.1.le, hq1.2⟩
          (by rw [hq2]; exact ⟨le_rfl, zero_lt_one⟩) hmk.symm
        linarith [congrArg Prod.fst h, hq1.1]
      · rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩ ⟨q, ⟨hq1, hq2⟩, hmk⟩
        have h := mk_mem_cell_disjoint ⟨hp1.1.le, hp1.2⟩
          (by rw [hp2]; exact ⟨le_rfl, zero_lt_one⟩)
          (by rw [hq1]; exact ⟨le_rfl, zero_lt_one⟩) ⟨hq2.1.le, hq2.2⟩ hmk.symm
        linarith [congrArg Prod.fst h, hp1.1]
      · exact (hb rfl).elim
  | 2, (), 2, () => exact (hne rfl).elim
  | 0, (), 1, b =>
    rw [cellMap, cellMap, cell_image_eq_target_0, cell_image_eq_target_1, Set.disjoint_left]
    cases b
    · rintro _ rfl ⟨q, ⟨hq1, hq2⟩, hmk⟩
      have h := mk_mem_cell_disjoint ⟨le_rfl, zero_lt_one⟩ ⟨le_rfl, zero_lt_one⟩
        (by rw [hq1]; exact ⟨le_rfl, zero_lt_one⟩) ⟨hq2.1.le, hq2.2⟩ hmk.symm
      linarith [congrArg Prod.snd h, hq2.1]
    · rintro _ rfl ⟨q, ⟨hq1, hq2⟩, hmk⟩
      have h := mk_mem_cell_disjoint ⟨le_rfl, zero_lt_one⟩ ⟨le_rfl, zero_lt_one⟩
        ⟨hq1.1.le, hq1.2⟩ (by rw [hq2]; exact ⟨le_rfl, zero_lt_one⟩) hmk.symm
      linarith [congrArg Prod.fst h, hq1.1]
  | 1, b, 0, () =>
    rw [cellMap, cellMap, cell_image_eq_target_1, cell_image_eq_target_0, Set.disjoint_left]
    cases b
    · rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩ hmk
      have h := mk_mem_cell_disjoint (by rw [hp1]; exact ⟨le_rfl, zero_lt_one⟩)
        ⟨hp2.1.le, hp2.2⟩ ⟨le_rfl, zero_lt_one⟩ ⟨le_rfl, zero_lt_one⟩ hmk
      linarith [congrArg Prod.snd h, hp2.1]
    · rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩ hmk
      have h := mk_mem_cell_disjoint ⟨hp1.1.le, hp1.2⟩
        (by rw [hp2]; exact ⟨le_rfl, zero_lt_one⟩) ⟨le_rfl, zero_lt_one⟩ ⟨le_rfl, zero_lt_one⟩ hmk
      linarith [congrArg Prod.fst h, hp1.1]
  | 0, (), 2, () =>
    rw [cellMap, cellMap, cell_image_eq_target_0, cell_image_eq_target_2, Set.disjoint_left]
    rintro _ rfl ⟨q, ⟨hq1, hq2⟩, hmk⟩
    have h := mk_mem_cell_disjoint ⟨le_rfl, zero_lt_one⟩ ⟨le_rfl, zero_lt_one⟩
      ⟨hq1.1.le, hq1.2⟩ ⟨hq2.1.le, hq2.2⟩ hmk.symm
    linarith [congrArg Prod.fst h, hq1.1]
  | 2, (), 0, () =>
    rw [cellMap, cellMap, cell_image_eq_target_2, cell_image_eq_target_0, Set.disjoint_left]
    rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩ hmk
    have h := mk_mem_cell_disjoint ⟨hp1.1.le, hp1.2⟩ ⟨hp2.1.le, hp2.2⟩
      ⟨le_rfl, zero_lt_one⟩ ⟨le_rfl, zero_lt_one⟩ hmk
    linarith [congrArg Prod.fst h, hp1.1]
  | 1, b, 2, () =>
    rw [cellMap, cellMap, cell_image_eq_target_1, cell_image_eq_target_2, Set.disjoint_left]
    cases b
    · rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩ ⟨q, ⟨hq1, hq2⟩, hmk⟩
      have h := mk_mem_cell_disjoint (by rw [hp1]; exact ⟨le_rfl, zero_lt_one⟩)
        ⟨hp2.1.le, hp2.2⟩ ⟨hq1.1.le, hq1.2⟩ ⟨hq2.1.le, hq2.2⟩ hmk.symm
      linarith [congrArg Prod.fst h, hq1.1]
    · rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩ ⟨q, ⟨hq1, hq2⟩, hmk⟩
      have h := mk_mem_cell_disjoint ⟨hp1.1.le, hp1.2⟩
        (by rw [hp2]; exact ⟨le_rfl, zero_lt_one⟩) ⟨hq1.1.le, hq1.2⟩ ⟨hq2.1.le, hq2.2⟩ hmk.symm
      linarith [congrArg Prod.snd h, hq2.1]
  | 2, (), 1, b =>
    rw [cellMap, cellMap, cell_image_eq_target_2, cell_image_eq_target_1, Set.disjoint_left]
    cases b
    · rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩ ⟨q, ⟨hq1, hq2⟩, hmk⟩
      have h := mk_mem_cell_disjoint ⟨hp1.1.le, hp1.2⟩ ⟨hp2.1.le, hp2.2⟩
        (by rw [hq1]; exact ⟨le_rfl, zero_lt_one⟩) ⟨hq2.1.le, hq2.2⟩ hmk.symm
      linarith [congrArg Prod.fst h, hp1.1]
    · rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩ ⟨q, ⟨hq1, hq2⟩, hmk⟩
      have h := mk_mem_cell_disjoint ⟨hp1.1.le, hp1.2⟩ ⟨hp2.1.le, hp2.2⟩
        ⟨hq1.1.le, hq1.2⟩ (by rw [hq2]; exact ⟨le_rfl, zero_lt_one⟩) hmk.symm
      linarith [congrArg Prod.snd h, hp2.1]

private theorem cells_mapsTo (n : ℕ) (i : cellType n) :
    ∃ I : ∀ m, Finset (cellType m),
      MapsTo (cellMap n i) (Metric.sphere 0 1)
        (⋃ (m < n) (j ∈ I m), cellMap m j '' Metric.closedBall 0 1) := by
  match n, i with
  | 0, () =>
    refine ⟨fun _ ↦ ∅, fun v hv ↦ ?_⟩
    rw [Metric.mem_sphere, dist_zero_right] at hv
    have : ‖v‖ = 0 := by simp only [Pi.norm_def, Finset.univ_eq_empty,
        Finset.sup_eq_bot_of_isEmpty, bot_eq_zero', NNReal.coe_zero]
    linarith
  | 1, b =>
    refine ⟨fun m ↦ match m with | 0 => {()} | _ + 1 => ∅, fun v hv ↦ ?_⟩
    have hv1 := mem_sphere_zero_iff_norm.mp hv
    have h1 : |v 0| = 1 := le_antisymm
      (by simpa only [Fin.isValue, Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans_eq hv1)
      (by
        rw [← hv1]
        exact (pi_norm_le_iff_of_nonneg (abs_nonneg _)).mpr fun i ↦ by
          fin_cases i; simp only [Fin.zero_eta, Fin.isValue, Real.norm_eq_abs, Std.le_refl])
    refine Set.mem_iUnion₂.mpr ⟨0, Nat.zero_lt_one,
      Set.mem_iUnion₂.mpr ⟨(), Finset.mem_singleton_self (), ?_⟩⟩
    have h0_mem : (0 : Fin 0 → ℝ) ∈ Metric.closedBall (0 : Fin 0 → ℝ) 1 :=
      Metric.mem_closedBall_self zero_le_one
    refine ⟨0, h0_mem, ?_⟩
    rcases (abs_eq zero_le_one).mp h1 with hpos | hneg
    · cases b
      · change mk (0, 0) = mk (0, rescale (v 0))
        exact mk_eq_iff.mpr ⟨⟨0, -1⟩, by
          ext <;> simp [KleinGroup.smul_def, KleinGroup.sign_zero, rescale, hpos]⟩
      · change mk (0, 0) = mk (rescale (v 0), 0)
        exact mk_eq_iff.mpr ⟨⟨-1, 0⟩, by
          ext <;> simp [KleinGroup.smul_def, rescale, hpos]⟩
    · cases b
      · change mk (0, 0) = mk (0, rescale (v 0)); simp only [rescale, Fin.isValue, hneg,
          neg_add_cancel, zero_div]
      · change mk (0, 0) = mk (rescale (v 0), 0); simp only [rescale, Fin.isValue, hneg,
          neg_add_cancel, zero_div]
  | 2, () =>
    refine ⟨fun m ↦ match m with | 0 => {()} | 1 => {false, true} | _ + 2 => ∅, fun v hv ↦ ?_⟩
    have hv1 := mem_sphere_zero_iff_norm.mp hv
    have hle0 : |v 0| ≤ 1 := by
      simpa only [Fin.isValue, Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans_eq hv1
    have hle1 : |v 1| ≤ 1 := by
      simpa only [Fin.isValue, Real.norm_eq_abs] using (norm_le_pi_norm v 1).trans_eq hv1
    have hbdry : |v 0| = 1 ∨ |v 1| = 1 := by
      by_contra h
      push Not at h
      have hlt : ‖v‖ < 1 := (pi_norm_lt_iff zero_lt_one).mpr fun i ↦ by
        fin_cases i
        · exact lt_of_le_of_ne hle0 h.1
        · exact lt_of_le_of_ne hle1 h.2
      linarith
    have hball1 (t : ℝ) (ht : |t| ≤ 1) :
        (fun _ : Fin 1 ↦ t) ∈ Metric.closedBall (0 : Fin 1 → ℝ) 1 := by
      rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg zero_le_one]
      intro _; simpa only [Real.norm_eq_abs] using ht
    rcases hbdry with h0 | h1
    · refine Set.mem_iUnion₂.mpr ⟨1, by omega,
        Set.mem_iUnion₂.mpr ⟨false, by simp, ?_⟩⟩
      rcases (abs_eq zero_le_one).mp h0 with hp0 | hn0
      · refine ⟨fun _ ↦ -v 1, hball1 (-v 1) (by simpa only [Fin.isValue, abs_neg] using hle1), ?_⟩
        change mk (0, rescale (-v 1)) = mk (rescale (v 0), rescale (v 1))
        exact mk_eq_iff.mpr ⟨⟨-1, 1⟩, by
          ext
          · simp only [Int.reduceNeg, rescale, Fin.isValue, hp0, add_self_div_two,
              KleinGroup.smul_def, Int.cast_neg, Int.cast_one, add_neg_cancel]
          · simp [KleinGroup.smul_def, KleinGroup.sign_neg, KleinGroup.sign_one, rescale]; ring⟩
      · refine ⟨fun _ ↦ v 1, hball1 (v 1) hle1, ?_⟩
        change mk (0, rescale (v 1)) = mk (rescale (v 0), rescale (v 1))
        simp only [rescale, Fin.isValue, hn0, neg_add_cancel, zero_div]
    · refine Set.mem_iUnion₂.mpr ⟨1, by omega,
        Set.mem_iUnion₂.mpr ⟨true, by simp, ?_⟩⟩
      rcases (abs_eq zero_le_one).mp h1 with hp1 | hn1
      · refine ⟨fun _ ↦ v 0, hball1 (v 0) hle0, ?_⟩
        change mk (rescale (v 0), 0) = mk (rescale (v 0), rescale (v 1))
        exact mk_eq_iff.mpr ⟨⟨0, -1⟩, by
          ext <;> simp [KleinGroup.smul_def, KleinGroup.sign_zero, rescale, hp1]⟩
      · refine ⟨fun _ ↦ v 0, hball1 (v 0) hle0, ?_⟩
        change mk (rescale (v 0), 0) = mk (rescale (v 0), rescale (v 1))
        simp only [rescale, Fin.isValue, hn1, neg_add_cancel, zero_div]

/-- The Klein bottle is a finite CW-complex (one 0-cell, two 1-cells, one 2-cell). -/
theorem cwComplexSpace : CWComplexSpace KleinBottle := by
  refine ⟨inferInstance, ⟨Topology.CWComplex.mk
    (cell := cellType)
    (map := cellMap)
    (source_eq := fun n i ↦ match n, i with | 0, _ => rfl | 1, _ => rfl | 2, _ => rfl)
    (continuousOn := fun n i ↦ match n, i with
      | 0, _ => continuousOn_const
      | 1, true => (continuous_mk.comp ((continuous_rescale.comp (continuous_apply 0)).prodMk
          continuous_const)).continuousOn
      | 1, false => (continuous_mk.comp (continuous_const.prodMk
          (continuous_rescale.comp (continuous_apply 0)))).continuousOn
      | 2, _ => (continuous_mk.comp ((continuous_rescale.comp (continuous_apply 0)).prodMk
          (continuous_rescale.comp (continuous_apply 1)))).continuousOn)
    (continuousOn_symm := fun n i ↦ match n, i with
      | 0, _ => continuousOn_const
      | 1, b => continuousOn_cell1_symm b
      | 2, _ => continuousOn_cell2_symm)
    (pairwiseDisjoint' := cells_pairwiseDisjoint)
    (mapsTo' := cells_mapsTo)
    (closed' := fun A _ hA ↦ by
      have h2 := hA 2 ()
      change IsClosed (A ∩ cell2 '' Metric.closedBall 0 1) at h2
      rwa [cell2_closedBall_eq_univ, Set.inter_univ] at h2)
    (union' := by
      apply Set.Subset.antisymm (Set.subset_univ _)
      intro z _
      refine Set.mem_iUnion₂.mpr ⟨2, (), ?_⟩
      change z ∈ cell2 '' Metric.closedBall 0 1
      rw [cell2_closedBall_eq_univ]
      exact mem_univ z)⟩⟩

end CWStructure

/-! ### Homogeneity and non-group / non-H-space properties -/

/-- The Klein bottle does not have abelian fundamental group (`ℤ ⋊ ℤ` is non-abelian). -/
theorem not_abelianFundamentalGroupSpace : ¬ AbelianFundamentalGroupSpace KleinBottle := by
  intro hAb
  let x₀ : KleinBottle := mk (0, 0)
  obtain ⟨e⟩ := fundamentalGroupMulEquiv x₀
  let a : FundamentalGroup KleinBottle x₀ := e.symm (MulOpposite.op ⟨1, 0⟩)
  let b : FundamentalGroup KleinBottle x₀ := e.symm (MulOpposite.op ⟨0, 1⟩)
  have hcomm := hAb.out x₀ a b
  have h1 := congrArg (fun u ↦ (MulOpposite.unop (e u)).snd) hcomm
  simp only [a, b, map_mul, e.apply_symm_apply, MulOpposite.unop_mul, MulOpposite.unop_op] at h1
  change (1 : ℤ) + KleinGroup.sign 0 * 0 = 0 + KleinGroup.sign 1 * 1 at h1
  simp only [KleinGroup.sign_zero, mul_zero, add_zero, KleinGroup.sign_one, Int.reduceNeg, mul_one,
      zero_add, reduceCtorEq] at h1

/-- The Klein bottle does not have finite fundamental group (`ℤ ⋊ ℤ` is infinite). -/
theorem not_finiteFundamentalGroupSpace : ¬ FiniteFundamentalGroupSpace KleinBottle := by
  intro hFin
  let x₀ : KleinBottle := mk (0, 0)
  obtain ⟨e⟩ := fundamentalGroupMulEquiv x₀
  have : Finite (FundamentalGroup KleinBottle x₀) := hFin.out x₀
  have hinj : Function.Injective (fun n : ℤ ↦ e.symm (MulOpposite.op ⟨n, 0⟩)) := fun m n h ↦ by
    have h' := congrArg (fun u ↦ (MulOpposite.unop (e u)).fst) h
    simpa only [MulEquiv.apply_symm_apply, MulOpposite.unop_op] using h'
  have : Finite ℤ := Finite.of_injective _ hinj
  exact _root_.not_finite ℤ

/-- The Klein bottle does not admit an H-space structure (its fundamental group is non-abelian). -/
theorem not_admitsHSpaceStructure : ¬ AdmitsHSpaceStructure KleinBottle := fun hH ↦
  not_abelianFundamentalGroupSpace
    (@CWComplexes.pathConnected_admitsHSpaceStructure_abelianFundamentalGroup
      KleinBottle _ inferInstance hH)

/-- The Klein bottle does not admit a topological group structure. -/
theorem not_admitsTopologicalGroupStructure : ¬ AdmitsTopologicalGroupStructure KleinBottle :=
  fun hG ↦ not_admitsHSpaceStructure
    (@CWComplexes.admitsTopologicalGroupStructure_admitsHSpaceStructure KleinBottle _ hG)

private theorem cos_pi_mul_add_int (x : ℝ) (m : ℤ) :
    Real.cos (Real.pi * (x + m)) = (KleinGroup.sign m : ℝ) * Real.cos (Real.pi * x) := by
  unfold KleinGroup.sign
  by_cases hm : Even m
  · obtain ⟨k, rfl⟩ := hm
    have heq : Real.pi * (x + ((k + k : ℤ) : ℝ)) = Real.pi * x + (k : ℤ) * (2 * Real.pi) := by
      push_cast; ring
    rw [ite_eq_left ⟨k, rfl⟩, heq, Real.cos_add_int_mul_two_pi]
    simp only [Int.cast_one, one_mul]
  · have hodd : Odd m := Int.not_even_iff_odd.mp hm
    obtain ⟨k, rfl⟩ := hodd
    have heq : Real.pi * (x + ((2 * k + 1 : ℤ) : ℝ)) =
        (Real.pi * x + Real.pi) + (k : ℤ) * (2 * Real.pi) := by
      push_cast; ring
    rw [ite_eq_right hm, heq, Real.cos_add_int_mul_two_pi, Real.cos_add_pi]
    simp only [Int.reduceNeg, Int.cast_neg, Int.cast_one, neg_mul, one_mul]

/-- Horizontal translation `(x, y) ↦ (x + a, y)` descends to an autohomeomorphism of `KleinBottle`.
-/
private noncomputable def shiftX (a : ℝ) : KleinBottle ≃ₜ KleinBottle :=
  let f : ℝ × ℝ → ℝ × ℝ := fun p ↦ (p.1 + a, p.2)
  have hf_eqv : ∀ (g : KleinGroup) (p : ℝ × ℝ), f (g • p) = g • f p := fun g p ↦ by
    apply Prod.ext
    · change p.1 + (g.fst : ℝ) + a = p.1 + a + (g.fst : ℝ); ring
    · rfl
  let toFun : KleinBottle → KleinBottle :=
    Quotient.lift (fun p ↦ mk (f p)) (fun _ q ⟨g, hg⟩ ↦ by
      rw [← hg, hf_eqv]; exact mk_smul g (f q))
  let invFun : KleinBottle → KleinBottle :=
    Quotient.lift (fun p ↦ mk (p.1 - a, p.2)) (fun _ q ⟨g, hg⟩ ↦ by
      rw [← hg]
      have heq : ((g • q).1 - a, (g • q).2) = g • (q.1 - a, q.2) := by
        apply Prod.ext
        · change q.1 + (g.fst : ℝ) - a = q.1 - a + (g.fst : ℝ); ring
        · rfl
      rw [heq]; exact mk_smul g (q.1 - a, q.2))
  { toFun := toFun
    invFun := invFun
    left_inv := fun z ↦ Quotient.inductionOn z fun p ↦ by
      change mk (p.1 + a - a, p.2) = mk p
      congr 1; exact Prod.ext (by ring) rfl
    right_inv := fun z ↦ Quotient.inductionOn z fun p ↦ by
      change mk (p.1 - a + a, p.2) = mk p
      congr 1; exact Prod.ext (by ring) rfl
    continuous_toFun := continuous_quot_lift _
      (continuous_mk.comp ((continuous_fst.add continuous_const).prodMk continuous_snd))
    continuous_invFun := continuous_quot_lift _
      (continuous_mk.comp ((continuous_fst.sub continuous_const).prodMk continuous_snd)) }

/-- Antiperiodic vertical shear `(x, y) ↦ (x, y + b * cos (π * x))` descends to an
autohomeomorphism of `KleinBottle`. -/
private noncomputable def shearY (b : ℝ) : KleinBottle ≃ₜ KleinBottle :=
  let f : ℝ × ℝ → ℝ × ℝ := fun p ↦ (p.1, p.2 + b * Real.cos (Real.pi * p.1))
  have hf_eqv : ∀ (g : KleinGroup) (p : ℝ × ℝ), f (g • p) = g • f p := fun g p ↦ by
    apply Prod.ext
    · rfl
    · change (KleinGroup.sign g.fst : ℝ) * p.2 + (g.snd : ℝ) +
          b * Real.cos (Real.pi * (p.1 + (g.fst : ℝ))) =
          (KleinGroup.sign g.fst : ℝ) * (p.2 + b * Real.cos (Real.pi * p.1)) + (g.snd : ℝ)
      rw [cos_pi_mul_add_int]; ring
  let ginv : ℝ × ℝ → ℝ × ℝ := fun p ↦ (p.1, p.2 - b * Real.cos (Real.pi * p.1))
  have hginv_eqv : ∀ (g : KleinGroup) (p : ℝ × ℝ), ginv (g • p) = g • ginv p := fun g p ↦ by
    apply Prod.ext
    · rfl
    · change (KleinGroup.sign g.fst : ℝ) * p.2 + (g.snd : ℝ) -
          b * Real.cos (Real.pi * (p.1 + (g.fst : ℝ))) =
          (KleinGroup.sign g.fst : ℝ) * (p.2 - b * Real.cos (Real.pi * p.1)) + (g.snd : ℝ)
      rw [cos_pi_mul_add_int]; ring
  { toFun := Quotient.lift (fun p ↦ mk (f p)) (fun _ q ⟨g, hg⟩ ↦ by
      rw [← hg, hf_eqv]; exact mk_smul g (f q))
    invFun := Quotient.lift (fun p ↦ mk (ginv p)) (fun _ q ⟨g, hg⟩ ↦ by
      rw [← hg, hginv_eqv]; exact mk_smul g (ginv q))
    left_inv := fun z ↦ Quotient.inductionOn z fun p ↦ by
      change mk (p.1, p.2 + b * Real.cos (Real.pi * p.1) - b * Real.cos (Real.pi * p.1)) = mk p
      congr 1; exact Prod.ext rfl (by ring)
    right_inv := fun z ↦ Quotient.inductionOn z fun p ↦ by
      change mk (p.1, p.2 - b * Real.cos (Real.pi * p.1) + b * Real.cos (Real.pi * p.1)) = mk p
      congr 1; exact Prod.ext rfl (by ring)
    continuous_toFun := continuous_quot_lift _ (continuous_mk.comp
      (continuous_fst.prodMk (continuous_snd.add (continuous_const.mul
        (Real.continuous_cos.comp (continuous_const.mul continuous_fst))))))
    continuous_invFun := continuous_quot_lift _ (continuous_mk.comp
      (continuous_fst.prodMk (continuous_snd.sub (continuous_const.mul
        (Real.continuous_cos.comp (continuous_const.mul continuous_fst)))))) }

/-- The Klein bottle is homogeneous: composing horizontal translations `shiftX` with the
antiperiodic vertical shear `shearY` maps any point to any other point. -/
theorem homogeneousSpace : HomogeneousSpace KleinBottle :=
  ⟨fun x y ↦ by
    obtain ⟨p, rfl⟩ := surjective_mk x
    obtain ⟨q, rfl⟩ := surjective_mk y
    refine ⟨((shiftX (-p.1)).trans (shearY (q.2 - p.2))).trans (shiftX q.1), ?_⟩
    change mk (p.1 + -p.1 + q.1, p.2 + (q.2 - p.2) * Real.cos (Real.pi * (p.1 + -p.1))) = mk q
    congr 1
    apply Prod.ext
    · ring
    · simp only [add_neg_cancel, mul_zero, Real.cos_zero, mul_one, add_sub_cancel]⟩

end KleinBottle

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.Presentation.Cone
section _Consolidated_002

/-!
# Mapping cones

Glue the cylinder on the source to the target at height zero and collapse its
top to a point. The height, the source coordinate on the open cylinder and
the projection onto the target away from the apex separate points.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology Filter Function
open scoped unitInterval

namespace TopologyByExample.Presentation

variable {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (f : C(A, B))

/-- Height of a representative. -/
def level : B ⊕ (A × I) → I := Sum.elim (fun _ ↦ 0) Prod.snd

/-- Target coordinate of a representative. -/
def foot : B ⊕ (A × I) → B := Sum.elim id (f ∘ Prod.fst)

/-- The gluing relation on the disjoint union of the target and cylinder. -/
def coneSetoid : Setoid (B ⊕ (A × I)) where
  r x y := level x = level y ∧ (x = y ∨ level x = 0 ∧ foot f x = foot f y ∨ level x = 1)
  iseqv := by
    refine ⟨fun _ ↦ ⟨rfl, Or.inl rfl⟩, ?_, ?_⟩
    · intro x y h
      grind
    · intro x y z h h'
      grind

/-- Mapping cone of a continuous map. -/
def MapCone := Quotient (coneSetoid f)

namespace MapCone

/-- The quotient map defining the cone. -/
def mk (x : B ⊕ (A × I)) : MapCone f := Quotient.mk (coneSetoid f) x

/-- The inclusion of the target. -/
def incl (b : B) : MapCone f := mk f (.inl b)

/-- The cylinder parametrization. -/
def cyl (x : A × I) : MapCone f := mk f (.inr x)

/-- The point at height one. -/
def apex [Nonempty A] : MapCone f := cyl f (Classical.arbitrary A, 1)

@[elab_as_elim]
theorem inductionOn {f : C(A, B)} {motive : MapCone f → Prop} (z : MapCone f)
    (hi : ∀ b, motive (incl f b)) (hc : ∀ x, motive (cyl f x)) : motive z := by
  refine Quotient.inductionOn (s := coneSetoid f) z ?_
  exact Sum.rec hi hc

private theorem mk_eq_iff (x y : B ⊕ (A × I)) :
    mk f x = mk f y ↔ level x = level y ∧
      (x = y ∨ level x = 0 ∧ foot f x = foot f y ∨ level x = 1) :=
  Quotient.eq

theorem incl_injective : Injective (incl f) := by
  intro b c h
  simpa only [level, Sum.elim_inl, Sum.inl.injEq, foot, id_eq, true_and, zero_ne_one, or_false,
      or_self] using (mk_eq_iff f (.inl b) (.inl c)).mp h

theorem cyl_eq_iff (x y : A × I) : cyl f x = cyl f y ↔
    x.2 = y.2 ∧ (x.1 = y.1 ∨ x.2 = 0 ∧ f x.1 = f y.1 ∨ x.2 = 1) := by
  simp only [cyl, mk_eq_iff, level, foot, Sum.elim_inr, Sum.inr.injEq, comp_apply]
  grind

theorem incl_eq_cyl_iff (b : B) (x : A × I) :
    incl f b = cyl f x ↔ x.2 = 0 ∧ b = f x.1 := by
  simp only [incl, cyl, mk_eq_iff, level, Sum.elim_inl, Sum.elim_inr, eq_comm, reduceCtorEq, foot,
      id_eq, comp_apply, true_and, zero_ne_one, or_false, false_or]

@[simp] theorem cyl_zero (a : A) : cyl f (a, 0) = incl f (f a) :=
  ((incl_eq_cyl_iff f _ _).mpr ⟨rfl, rfl⟩).symm

@[simp] theorem cyl_one [Nonempty A] (a : A) : cyl f (a, 1) = apex f :=
  (cyl_eq_iff f _ _).mpr ⟨rfl, .inr (.inr rfl)⟩

theorem incl_ne_apex [Nonempty A] (b : B) : incl f b ≠ apex f :=
  fun h ↦ one_ne_zero ((incl_eq_cyl_iff f b (Classical.arbitrary A, 1)).mp h).1

/-- Cylinder height, with the target included at zero. -/
def height : MapCone f → I :=
  Quotient.lift (s := coneSetoid f) level (fun _ _ h ↦ h.1)

@[simp] theorem height_incl (b : B) : height f (incl f b) = 0 := rfl

@[simp] theorem height_cyl (x : A × I) : height f (cyl f x) = x.2 := rfl

@[simp] theorem height_apex [Nonempty A] : height f (apex f) = 1 := rfl

/-- Cylinder coordinate, assigned an arbitrary value at the ends. -/
def base [Nonempty A] (z : MapCone f) : A :=
  Sum.elim (fun _ ↦ Classical.arbitrary A) Prod.fst (Quotient.out (s := coneSetoid f) z)

theorem base_cyl [Nonempty A] (x : A × I) (h0 : x.2 ≠ 0) (h1 : x.2 ≠ 1) :
    base f (cyl f x) = x.1 := by
  have h := (mk_eq_iff f (.inr x) (Quotient.out (s := coneSetoid f) (cyl f x))).mp
    (Quotient.out_eq _).symm
  have he := h.2.resolve_right (not_or.mpr ⟨fun hn ↦ h0 hn.1, h1⟩)
  rw [base, ← he]
  rfl

/-- Projection towards the target, with an arbitrary value at the apex. -/
def proj (z : MapCone f) : B := foot f (Quotient.out (s := coneSetoid f) z)

private theorem proj_mk (x : B ⊕ (A × I)) (h : level x ≠ 1) :
    proj f (mk f x) = foot f x := by
  have he := (mk_eq_iff f x (Quotient.out (s := coneSetoid f) (mk f x))).mp
    (Quotient.out_eq _).symm
  rcases he.2 with e | ⟨_, e⟩ | e
  · exact congrArg (foot f) e.symm
  · exact e.symm
  · contradiction

@[simp] theorem proj_incl (b : B) : proj f (incl f b) = b :=
  proj_mk f (.inl b) zero_ne_one

theorem proj_cyl (x : A × I) (h : x.2 ≠ 1) : proj f (cyl f x) = f x.1 :=
  proj_mk f (.inr x) h

instance : TopologicalSpace (MapCone f) :=
  inferInstanceAs (TopologicalSpace (Quotient (coneSetoid f)))

instance [CompactSpace A] [CompactSpace B] : CompactSpace (MapCone f) :=
  inferInstanceAs (CompactSpace (Quotient (coneSetoid f)))

theorem quotient_mk : IsQuotientMap (mk f) := isQuotientMap_quotient_mk' (s := coneSetoid f)

@[fun_prop] theorem continuous_incl : Continuous (incl f) :=
  (quotient_mk f).continuous.comp continuous_inl

@[fun_prop] theorem continuous_cyl : Continuous (cyl f) :=
  (quotient_mk f).continuous.comp continuous_inr

theorem continuous_iff {Z : Type*} [TopologicalSpace Z] (g : MapCone f → Z) :
    Continuous g ↔ Continuous (g ∘ incl f) ∧ Continuous (g ∘ cyl f) :=
  (quotient_mk f).continuous_iff.trans continuous_sum_dom

@[fun_prop] theorem continuous_height : Continuous (height f) :=
  (continuous_iff f _).mpr ⟨continuous_const, continuous_snd⟩

/-- The open mapping cylinder, obtained by deleting the apex. -/
def lower : Set (MapCone f) := {z | height f z ≠ 1}

/-- The open cone, obtained by deleting the target. -/
def upper : Set (MapCone f) := {z | height f z ≠ 0}

theorem isOpen_lower : IsOpen (lower f) := isOpen_ne_fun (continuous_height f) continuous_const

theorem isOpen_upper : IsOpen (upper f) := isOpen_ne_fun (continuous_height f) continuous_const

theorem cover : lower f ∪ upper f = univ := by
  refine eq_univ_of_forall fun z ↦ or_iff_not_imp_left.mpr fun h ↦ ?_
  exact fun e ↦ h (fun e' ↦ zero_ne_one (e.symm.trans e'))

theorem continuousOn_base [Nonempty A] :
    ContinuousOn (base f) {z | height f z ≠ 0 ∧ height f z ≠ 1} := by
  apply ((quotient_mk f).continuousOn_isOpen_iff ((isOpen_upper f).inter (isOpen_lower f))).mpr
  have hc : Continuous (Sum.elim (fun _ : B ↦ Classical.arbitrary A) (Prod.fst : A × I → A)) :=
    continuous_sum_dom.mpr ⟨continuous_const, continuous_fst⟩
  refine hc.continuousOn.congr ?_
  rintro (b | x) h
  · exact (h.1 rfl).elim
  · exact base_cyl f x h.1 h.2

theorem continuousOn_proj : ContinuousOn (proj f) (lower f) := by
  apply ((quotient_mk f).continuousOn_isOpen_iff (isOpen_lower f)).mpr
  have hc : Continuous (foot f) :=
    continuous_sum_dom.mpr ⟨continuous_id, f.continuous.comp continuous_fst⟩
  exact hc.continuousOn.congr fun x hx ↦ proj_mk f x hx

theorem eq_incl_of_height_zero {z : MapCone f} (h : height f z = 0) :
    z = incl f (proj f z) := by
  induction z using inductionOn with
  | hi b => simp only [proj_incl]
  | hc x =>
    change x.2 = 0 at h
    rw [proj_cyl f x (by rw [h]; exact zero_ne_one)]
    exact ((incl_eq_cyl_iff f _ x).mpr ⟨h, rfl⟩).symm

theorem eq_apex_of_height_one [Nonempty A] {z : MapCone f} (h : height f z = 1) :
    z = apex f := by
  induction z using inductionOn with
  | hi b => exact (zero_ne_one h).elim
  | hc x =>
    change x.2 = 1 at h
    exact (cyl_eq_iff f x (Classical.arbitrary A, 1)).mpr ⟨h, .inr (.inr h)⟩

theorem cyl_base_height [Nonempty A] {z : MapCone f} (h : height f z ≠ 0) :
    cyl f (base f z, height f z) = z := by
  induction z using inductionOn with
  | hi b => exact (h rfl).elim
  | hc x =>
    refine (cyl_eq_iff f _ _).mpr ⟨rfl, ?_⟩
    by_cases he : x.2 = 1
    · exact .inr (.inr he)
    exact .inl (base_cyl f x h he)

instance [Nonempty A] [T2Space A] [T2Space B] : T2Space (MapCone f) := by
  refine t2Space_iff_disjoint_nhds.mpr fun z w hzw ↦ ?_
  by_cases ht : height f z = height f w
  · by_cases h0 : height f z = 0
    · have h0' := ht.symm.trans h0
      have hne : proj f z ≠ proj f w := fun he ↦ hzw
        ((eq_incl_of_height_zero f h0).trans
          ((congrArg (incl f) he).trans (eq_incl_of_height_zero f h0').symm))
      have hp := continuousOn_proj f
      exact Tendsto.disjoint
        (hp.continuousAt ((isOpen_lower f).mem_nhds (show height f z ≠ 1 by simp [h0])))
        (disjoint_nhds_nhds.mpr hne)
        (hp.continuousAt ((isOpen_lower f).mem_nhds (show height f w ≠ 1 by simp [h0'])))
    have h0' : height f w ≠ 0 := by rwa [← ht]
    have h1 : height f z ≠ 1 := fun he ↦ hzw ((eq_apex_of_height_one f he).trans
      (eq_apex_of_height_one f (ht.symm.trans he)).symm)
    have h1' : height f w ≠ 1 := by rwa [← ht]
    have hne : base f z ≠ base f w := by
      intro he
      exact hzw ((cyl_base_height f h0).symm.trans (by rw [he, ht, cyl_base_height f h0']))
    have ho := (isOpen_upper f).inter (isOpen_lower f)
    have hb := continuousOn_base f
    exact Tendsto.disjoint (hb.continuousAt (ho.mem_nhds ⟨h0, h1⟩))
      (disjoint_nhds_nhds.mpr hne) (hb.continuousAt (ho.mem_nhds ⟨h0', h1'⟩))
  exact Tendsto.disjoint (continuous_height f).continuousAt (disjoint_nhds_nhds.mpr ht)
    (continuous_height f).continuousAt

theorem isClosedEmbedding_incl [Nonempty A] [T2Space A] [T2Space B] [CompactSpace B] :
    IsClosedEmbedding (incl f) :=
  (continuous_incl f).isClosedEmbedding (incl_injective f)

variable {Z : Type*} [TopologicalSpace Z]

/-- Extend a target map over its mapping cone by a specified homotopy to a constant. -/
def lift (g : C(B, Z)) (H : C(A × I, Z)) (h0 : ∀ a, H (a, 0) = g (f a))
    (h1 : ∀ a b, H (a, 1) = H (b, 1)) : C(MapCone f, Z) := by
  let G := Sum.elim (⇑g) (⇑H)
  have hz : ∀ x, level x = 0 → G x = g (foot f x) := by
    rintro (b | ⟨a, t⟩) ht
    · rfl
    · change t = 0 at ht
      subst t
      exact h0 a
  have hr : ∀ x y, (coneSetoid f).r x y → G x = G y := by
    rintro x y ⟨he, h | ⟨h, hc⟩ | h⟩
    · rw [h]
    · rw [hz x h, hz y (he.symm.trans h), hc]
    · have hy := he.symm.trans h
      rcases x with b | ⟨a,t⟩
      · exact (zero_ne_one h).elim
      rcases y with b | ⟨b,u⟩
      · exact (zero_ne_one hy).elim
      change t = 1 at h
      change u = 1 at hy
      subst t u
      exact h1 a b
  exact ⟨Quotient.lift (s := coneSetoid f) G hr,
    (continuous_iff f _).mpr ⟨g.continuous, H.continuous⟩⟩

@[simp] theorem lift_incl (g : C(B, Z)) (H : C(A × I, Z)) (h0 h1) (b : B) :
    lift f g H h0 h1 (incl f b) = g b := rfl

@[simp] theorem lift_cyl (g : C(B, Z)) (H : C(A × I, Z)) (h0 h1) (x : A × I) :
    lift f g H h0 h1 (cyl f x) = H x := rfl

end MapCone

end TopologyByExample.Presentation

end
end _Consolidated_002

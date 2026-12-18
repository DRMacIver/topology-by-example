/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Sphere
import Mathlib.Tactic.Basify
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Echelon.Zsqrtd
import Mathlib.Tactic.Inclusion.Extension.Core.Core
import Mathlib.Tactic.Inclusion.Extension.Interval.BinarySplit
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Exp
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Log
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Sqrt
import Mathlib.Tactic.Inclusion.Extension.IntervalInt.Basic
import Mathlib.Tactic.Inclusion.Extension.IntervalInt.Hypotheses
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.Measurability.Init
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp2900`

Consolidated from 9 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp2900/Coefficients.lean
section _Consolidated_001

/-!
# Speeds for a finite family of points with ordered heights

An extremal coordinate determines a cut between the heights of any two points
realizing the diameter in that coordinate. Counting the cuts gives a bounded
family of speeds for which the lower endpoint moves at least twice as fast.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

private theorem exists_cut {ι : Type*} [Finite ι] [Nonempty ι] (f t : ι → ℝ) :
    ∃ u : ι, (∀ i, f u ≤ f i) ∧ ∀ i, f i = f u → t i ≤ t u := by
  classical
  let _ := Fintype.ofFinite ι
  obtain ⟨a, -, ha⟩ := Finset.univ.exists_min_image f Finset.univ_nonempty
  let M := Finset.univ.filter (fun i => f i = f a)
  have haM : a ∈ M := by simp only [Finset.mem_filter, Finset.mem_univ, and_self, M]
  obtain ⟨u, hu, hut⟩ := M.exists_max_image t ⟨a, haM⟩
  have he : f u = f a := (Finset.mem_filter.mp hu).2
  refine ⟨u, fun i => he ▸ ha i (Finset.mem_univ _), fun i hi => hut i ?_⟩
  simpa [M] using hi.trans he

/-- Speeds bounded in terms of the number of coordinates, doubling across each active pair
of distinct heights and vanishing at the top. -/
theorem exists_velocity {ι L : Type*} [Finite ι] [Nonempty ι] [Fintype L]
    (t : ι → ℝ) (F : L → ι → ℝ) (d : ι → ι → ℝ) (D : ℝ)
    (ht : ∀ i, t i ≤ 1) (hbound : ∀ l i j, F l j - F l i ≤ D)
    (hatt : ∀ i j, d i j = D → ∃ l, |F l i - F l j| = D)
    (horient : ∀ l i j, t i < t j → F l i - F l j < D) :
    ∃ v : ℝ → ℝ, v 1 = 0 ∧
      (∀ s, 0 ≤ v s ∧ v s ≤ (2 : ℝ) ^ (2 * Fintype.card L)) ∧
      (∀ s, s ≠ 1 → 1 ≤ v s) ∧
      ∀ i j, t i < t j → d i j = D → 2 * v (t j) ≤ v (t i) := by
  classical
  choose u hmin hmax using fun l => exists_cut (F l) t
  let ranks (s : ℝ) : Finset (Bool × L) :=
    Finset.univ.filter (fun z => if z.1 then s ≤ t (u z.2) else s < t (u z.2))
  let v (s : ℝ) : ℝ := if s = 1 then 0 else 2 ^ (ranks s).card
  refine ⟨v, by simp only [↓reduceIte, v], ?_, ?_, ?_⟩
  · intro s
    by_cases hs : s = 1
    · simp only [hs, ↓reduceIte, Std.le_refl, Nat.ofNat_nonneg, pow_nonneg, and_self, v]
    · have hc : (ranks s).card ≤ 2 * Fintype.card L := by
        simpa only [Fintype.card_prod, Fintype.card_bool] using Finset.card_le_univ (ranks s)
      simp only [v, ite_eq_right hs]
      exact ⟨by positivity, pow_le_pow_right₀ (by norm_num) hc⟩
  · intro s hs
    simp only [v, ite_eq_right hs]
    exact one_le_pow₀ (by norm_num)
  · intro i j hij hd
    have hi : t i ≠ 1 := ne_of_lt (hij.trans_le (ht j))
    by_cases hj : t j = 1
    · simp only [hj, ↓reduceIte, mul_zero, hi, Nat.ofNat_nonneg, pow_nonneg, v]
    obtain ⟨l, hl⟩ := hatt i j hd
    have hjump : F l j - F l i = D := by
      rcases le_total 0 (F l i - F l j) with hp | hn
      · rw [abs_of_nonneg hp] at hl
        exact ((horient l i j hij).ne hl).elim
      · rw [abs_of_nonpos hn] at hl
        linarith
    have hmin_i : F l i = F l (u l) :=
      le_antisymm (by linarith [hbound l (u l) j]) (hmin l i)
    have hcut_i := hmax l i hmin_i
    have hcut_j : t (u l) ≤ t j := by
      by_contra! h
      linarith [horient l j (u l) h]
    have hsub : ranks (t j) ⊆ ranks (t i) := by
      rintro ⟨b, k⟩ hb
      cases b <;> simp [ranks] at hb ⊢ <;> linarith
    have hproper : ranks (t j) ⊂ ranks (t i) := by
      apply (Finset.ssubset_iff_of_subset hsub).2
      rcases lt_or_eq_of_le hcut_j with h | h
      · exact ⟨(true, l), by simpa [ranks] using hcut_i, by simpa [ranks] using h⟩
      · exact ⟨(false, l), by simpa [ranks, h] using hij, by simp [ranks, h]⟩
    have hc := Finset.card_lt_card hproper
    simp only [v, ite_eq_right hi, ite_eq_right hj]
    calc
      2 * (2 : ℝ) ^ (ranks (t j)).card = 2 ^ ((ranks (t j)).card + 1) := by ring
      _ ≤ _ := pow_le_pow_right₀ (by norm_num) hc

end TopologyByExample.OpenProblems.Solutions.TbeOp2900

end
end _Consolidated_001

-- Source: TbeOp2900/Model.lean
section _Consolidated_002

/-!
# A finite-coordinate metric on a suspension

The two signs in every coordinate record the sum of the vertical distance and the sup distance
between the scaled horizontal coordinates. All coordinates lie in the unit ball at every stage.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

/-- Radius of a latitude at height `t`. -/
def radius (t : I) : ℝ := min (t : ℝ) (1 - t)

/-- A point of the suspension in signed coordinates. -/
def liftPoint {J : Type} (l : ℝ) (t : I) (x : J → ℝ) : (Bool × J) → ℝ :=
  fun k ↦ (t : ℝ) + (if k.1 then 1 else -1) * l * radius t * x k.2

/-- The set traced out by the latitudes of a suspension. -/
def susp {J : Type} (l : ℝ) (S : Set (J → ℝ)) : Set ((Bool × J) → ℝ) :=
  {p | ∃ t : I, ∃ x ∈ S, p = liftPoint l t x}

/-- A two-point model for the zero-dimensional sphere. -/
def base : Set (Unit → ℝ) := {x | x () = 0 ∨ x () = 1}

/-- A uniform linear bound on the displacements needed to shrink each finite configuration. -/
def Shrinks {J : Type} [Fintype J] (S : Set (J → ℝ)) (C : ℝ) : Prop :=
  ∀ (a : Type) [Fintype a] [Nonempty a] (p : a → S) (D : ℝ), 0 < D →
    (∀ i j, dist (p i) (p j) ≤ D) →
      ∀ᶠ h in 𝓝[>] (0 : ℝ), ∃ q : a → S, (∀ i, dist (q i) (p i) ≤ C * h) ∧
        ∀ i j, dist (q i) (q j) ≤ D - h

/-- All base coordinates have absolute value at most one. -/
def BoundedCoords {J : Type} (S : Set (J → ℝ)) : Prop := ∀ x ∈ S, ∀ j, |x j| ≤ 1

/-- The radius is nonnegative. -/
theorem radius_nonneg (t : I) : 0 ≤ radius t := le_min t.property.1 (sub_nonneg.mpr t.property.2)

/-- The radius changes by at most the height displacement. -/
theorem radius_lipschitz (s t : I) : |radius s - radius t| ≤ |(s : ℝ) - t| := by
  dsimp only [radius]
  rcases le_total (s : ℝ) (1 - s) with hs | hs <;>
    rcases le_total (t : ℝ) (1 - t) with ht | ht <;>
    simp only [min_eq_left, min_eq_right, hs, ht, abs_le, le_abs_self] <;>
    grind [abs_le, le_abs_self, neg_le_abs]

/-- The signed coordinate bounds persist through a suspension with a small horizontal weight. -/
theorem bounded_susp {J : Type} {S : Set (J → ℝ)} (hS : BoundedCoords S)
    {l : ℝ} (hl : 0 ≤ l) (hl' : l ≤ 1) : BoundedCoords (susp l S) := by
  rintro _ ⟨t, x, hx, rfl⟩ ⟨b, j⟩
  have hb := hS x hx j
  have hr := radius_nonneg t
  have ha : |l * radius t * x j| ≤ radius t :=
    calc
      _ = l * radius t * |x j| := by rw [abs_mul, abs_of_nonneg (mul_nonneg hl hr)]
      _ ≤ l * radius t := mul_le_of_le_one_right (mul_nonneg hl hr) hb
      _ ≤ 1 * radius t := mul_le_mul_of_nonneg_right hl' hr
      _ = _ := one_mul _
  have h1 := min_le_left (t : ℝ) (1 - t)
  have h2 := min_le_right (t : ℝ) (1 - t)
  change radius t ≤ (t : ℝ) at h1
  change radius t ≤ 1 - (t : ℝ) at h2
  rw [abs_le] at ha ⊢
  cases b <;> simp [liftPoint] <;> constructor <;> linarith [t.property.1]

variable {J : Type} [Fintype J] [Nonempty J]

/-- A sup distance of finite vectors is attained by some coordinate. -/
theorem dist_attained (u v : J → ℝ) : ∃ j, |u j - v j| = dist u v := by
  by_cases h : 0 < dist u v
  · obtain ⟨j, hj⟩ := ((dist_pi_eq_iff h).mp (rfl : dist u v = _)).1
    exact ⟨j, hj⟩
  · obtain rfl := dist_eq_zero.mp (le_antisymm (not_lt.mp h) dist_nonneg)
    exact ⟨Classical.arbitrary J, by simp only [sub_self, abs_zero, dist_self]⟩

/-- The horizontal vector before its two signs are introduced. -/
def horizontal (l : ℝ) (t : I) (x : J → ℝ) : J → ℝ := fun j ↦ l * radius t * x j

/-- The signed model realizes the sum of the vertical and horizontal distances. -/
theorem dist_lift (l : ℝ) (s t : I) (x y : J → ℝ) :
    dist (liftPoint l s x) (liftPoint l t y) =
      |(s : ℝ) - t| + dist (horizontal l s x) (horizontal l t y) := by
  let A := (s : ℝ) - t
  let B (j : J) := horizontal l s x j - horizontal l t y j
  have hpos (j : J) :
      liftPoint l s x (true, j) - liftPoint l t y (true, j) = A + B j := by
    simp only [liftPoint, ↓reduceIte, one_mul, horizontal, A, B]
    ring
  have hneg (j : J) :
      liftPoint l s x (false, j) - liftPoint l t y (false, j) = A - B j := by
    simp only [liftPoint, Bool.false_eq_true, ↓reduceIte, neg_mul, one_mul, horizontal, A, B]
    ring
  apply le_antisymm
  · apply (dist_pi_le_iff (add_nonneg (abs_nonneg _) dist_nonneg)).2
    rintro ⟨b, j⟩
    have hj : |B j| ≤ _ := dist_le_pi_dist (horizontal l s x) (horizontal l t y) j
    cases b
    · rw [Real.dist_eq, hneg]
      exact (abs_sub _ _).trans (add_le_add_right hj _)
    · rw [Real.dist_eq, hpos]
      exact (abs_add_le _ _).trans (add_le_add_right hj _)
  · obtain ⟨j, hj⟩ := dist_attained (horizontal l s x) (horizontal l t y)
    have h1 := dist_le_pi_dist (liftPoint l s x) (liftPoint l t y) (true, j)
    have h2 := dist_le_pi_dist (liftPoint l s x) (liftPoint l t y) (false, j)
    rw [Real.dist_eq, hpos] at h1
    rw [Real.dist_eq, hneg] at h2
    change |B j| = _ at hj
    change |A| + _ ≤ _
    rw [← hj]
    grind [abs_le, abs_of_nonneg, abs_of_nonpos, le_abs_self, neg_le_abs]

/-- The horizontal metric on a single latitude is a scalar multiple of the base metric. -/
theorem same_height (l : ℝ) (hl : 0 ≤ l) (t : I) (x y : J → ℝ) :
    dist (liftPoint l t x) (liftPoint l t y) = l * radius t * dist x y := by
  rw [dist_lift]
  change |(t : ℝ) - t| + dist ((l * radius t) • x) ((l * radius t) • y) = _
  simp only [sub_self, abs_zero, dist_smul₀, norm_mul, Real.norm_eq_abs, abs_of_nonneg hl,
      abs_of_nonneg (radius_nonneg t), zero_add]

end TopologyByExample.OpenProblems.Solutions.TbeOp2900

end
end _Consolidated_002

-- Source: TbeOp2900/RoundSuspension.lean
section _Consolidated_003

/-!
# A latitude parametrization of spheres

The map from the cylinder over the round sphere onto the next round sphere identifies
the entire top and bottom separately. All its other fibers are singletons.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Metric
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

private abbrev Vec (k : ℕ) := EuclideanSpace ℝ (Fin k)

/-- The unit sphere of dimension n in Euclidean (n+1)-space. -/
abbrev Round (n : ℕ) := sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1

private def consVec {k : ℕ} (z : ℝ) (v : Vec k) : Vec (k + 1) :=
  WithLp.toLp 2 (Fin.cons z fun i => v i)

private lemma cons_norm {k : ℕ} (z : ℝ) (v : Vec k) :
    ‖consVec z v‖ ^ 2 = z ^ 2 + ‖v‖ ^ 2 := by
  rw [EuclideanSpace.real_norm_sq_eq, Fin.sum_univ_succ, EuclideanSpace.real_norm_sq_eq]
  rfl

private lemma cont_cons {k : ℕ} : Continuous (fun p : ℝ × Vec k => consVec p.1 p.2) := by
  apply (PiLp.continuous_toLp _ _).comp
  apply continuous_pi
  intro i
  refine Fin.cases ?_ (fun j => ?_) i
  · exact continuous_fst
  · exact (PiLp.continuous_apply _ _ j).comp continuous_snd

private def level (t : I) := 2 * (t : ℝ) - 1

private def width (t : I) := Real.sqrt (1 - level t ^ 2)

private lemma sq_width (t : I) : width t ^ 2 = 1 - level t ^ 2 := by
  apply Real.sq_sqrt
  dsimp only [level]
  nlinarith [mul_nonneg t.prop.1 (sub_nonneg.mpr t.prop.2)]

private lemma width_zero_iff (t : I) : width t = 0 ↔ t = 0 ∨ t = 1 := by
  constructor
  · intro h
    have he := sq_width t
    rw [h, zero_pow (by decide : 2 ≠ 0), level] at he
    have hh : (t : ℝ) * ((t : ℝ) - 1) = 0 := by nlinarith
    rcases mul_eq_zero.mp hh with h0 | h1
    · exact Or.inl (Subtype.ext h0)
    · exact Or.inr (Subtype.ext (sub_eq_zero.mp h1))
  · rintro (rfl | rfl) <;> norm_num [width, level]

/-- Parametrization of the next sphere by height and direction within each latitude. -/
def latitude (n : ℕ) (p : I × Round n) : Round (n + 1) := by
  refine ⟨consVec (level p.1) (width p.1 • p.2.val), ?_⟩
  rw [mem_sphere_zero_iff_norm]
  have h := cons_norm (level p.1) (width p.1 • p.2.val)
  rw [norm_smul, norm_eq_of_mem_sphere p.2, mul_one, Real.norm_eq_abs,
    abs_of_nonneg (show 0 ≤ width p.1 from Real.sqrt_nonneg _), sq_width] at h
  nlinarith [norm_nonneg (consVec (level p.1) (width p.1 • p.2.val))]

/-- The latitude parametrization is continuous at the poles as well. -/
theorem continuous_latitude (n : ℕ) : Continuous (latitude n) := by
  have hl : Continuous level :=
    (continuous_const.mul continuous_subtypeVal).sub continuous_const
  have hw : Continuous width := (continuous_const.sub (hl.pow 2)).sqrt
  exact ((cont_cons (k := n + 1)).comp <|
    (hl.comp continuous_fst).prodMk ((hw.comp continuous_fst).smul
          (continuous_subtypeVal.comp continuous_snd))).subtype_mk _

/-- Latitude and direction determine a unique point, with precisely the two pole
identifications. -/
theorem latitude_eq_iff (n : ℕ) (p q : I × Round n) :
    latitude n p = latitude n q ↔
      p.1 = q.1 ∧ (p.1 = 0 ∨ p.1 = 1 ∨ p.2 = q.2) := by
  rcases p with ⟨t, x⟩
  rcases q with ⟨s, y⟩
  constructor
  · intro h
    have hlevel : level t = level s := congrArg (fun v : Round (n + 1) => v.val 0) h
    have ht : t = s := Subtype.ext (by dsimp only [level] at hlevel; linarith)
    subst s
    refine ⟨rfl, ?_⟩
    by_cases hw : width t = 0
    · exact ((width_zero_iff t).mp hw).imp_right Or.inl
    · right; right
      apply Subtype.ext
      ext i
      have hi := congrArg (fun v : Round (n + 1) => v.val i.succ) h
      change width t * x.val i = width t * y.val i at hi
      exact mul_left_cancel₀ hw hi
  · rintro ⟨rfl, ht | ht | rfl⟩
    · apply Subtype.ext
      change consVec (level t) (width t • _) = consVec (level t) (width t • _)
      rw [(width_zero_iff t).mpr (Or.inl ht), zero_smul, zero_smul]
    · apply Subtype.ext
      change consVec (level t) (width t • _) = consVec (level t) (width t • _)
      rw [(width_zero_iff t).mpr (Or.inr ht), zero_smul, zero_smul]
    · rfl

/-- Every point of the round sphere has a latitude representation. -/
theorem surjective_latitude (n : ℕ) : Function.Surjective (latitude n) := by
  classical
  intro u
  let z := u.val 0
  let w : Vec (n + 1) := WithLp.toLp 2 (fun i => u.val i.succ)
  have hcons : consVec z w = u.val := by
    ext i
    exact Fin.cases rfl (fun _ => rfl) i
  have hz := cons_norm z w
  rw [hcons, norm_eq_of_mem_sphere u] at hz
  let t : I := ⟨(z + 1) / 2, by
    constructor <;> nlinarith [sq_nonneg ‖w‖, sq_nonneg (z - 1), sq_nonneg (z + 1)]⟩
  have ht : level t = z := by dsimp only [level, t]; ring
  have hw : width t = ‖w‖ := by
    have hs := sq_width t
    rw [ht] at hs
    apply (sq_eq_sq₀ (show 0 ≤ width t from Real.sqrt_nonneg _) (norm_nonneg w)).mp
    linarith
  have ex : ∃ x : Round n, width t • x.val = w := by
    by_cases h0 : w = 0
    · let b : Vec (n + 1) := EuclideanSpace.single 0 1
      refine ⟨⟨b, by simp only [mem_sphere_iff_norm, sub_zero, PiLp.norm_single, norm_one, b]⟩, ?_⟩
      rw [hw, h0, norm_zero, zero_smul]
    · have hn := norm_ne_zero_iff.mpr h0
      refine ⟨⟨‖w‖⁻¹ • w, ?_⟩, ?_⟩
      · simp only [mem_sphere_iff_norm, sub_zero, norm_smul, norm_inv, norm_norm, ne_eq, hn,
          not_false_eq_true, inv_mul_cancel₀]
      · simp only [hw, smul_smul, ne_eq, hn, not_false_eq_true, mul_inv_cancel₀, one_smul]
  obtain ⟨x, hx⟩ := ex
  refine ⟨(t, x), Subtype.ext ?_⟩
  change consVec (level t) (width t • x.val) = u.val
  rw [ht, hx, hcons]

/-- The round sphere has its usual one-point compactification model. -/
def roundHomeo (n : ℕ) : OnePoint (Fin n → ℝ) ≃ₜ Round n :=
  onePointEquivSphereOfFinrankEq (by simp)

end TopologyByExample.OpenProblems.Solutions.TbeOp2900

end
end _Consolidated_003

-- Source: TbeOp2900/BaseCircle.lean
section _Consolidated_004

/-!
# Shrinking the two-point suspension at a diametral latitude

A pair at equal height realizing a positive diameter must use both labels. All other
points then lie on the same latitude, since vertical displacement costs more than the
possible decrease in the distance between labels. Moving this latitude toward the nearer
pole shrinks its diameter.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

/-- The horizontal weight used for the circle. -/
abbrev circleWeight : ℝ := 1 / 256

private theorem dist_unit (x y : Unit → ℝ) : dist x y = |x () - y ()| := by
  obtain ⟨⟨⟩, h⟩ := dist_attained x y
  exact h.symm

private theorem dist_circle (s t : I) (x y : Unit → ℝ) :
    dist (liftPoint circleWeight s x) (liftPoint circleWeight t y) =
      |(s : ℝ) - t| + |circleWeight * radius s * x () - circleWeight * radius t * y ()| := by
  rw [dist_lift, dist_unit]
  rfl

/-- The two-point model satisfies the coordinate bound used for suspensions. -/
theorem bounded_base : BoundedCoords base := by
  rintro x (h | h) ⟨⟩ <;> simp [h]

private theorem homogeneous_latitude {a : Type} (t : a → I) (x : a → base) (D : ℝ)
    (hD : 0 < D) (hd : ∀ i j, dist (liftPoint circleWeight (t i) (x i).val)
      (liftPoint circleWeight (t j) (x j).val) ≤ D) {i j : a} (he : t j = t i)
    (hij : D ≤ dist (liftPoint circleWeight (t i) (x i).val)
      (liftPoint circleWeight (t j) (x j).val)) :
    D = circleWeight * radius (t i) ∧ ∀ k, t k = t i := by
  rw [he, same_height _ (by norm_num [circleWeight]), dist_unit] at hij
  have hex := hd i j
  rw [he, same_height _ (by norm_num [circleWeight]), dist_unit] at hex
  have heq : D = circleWeight * radius (t i) := by
    rcases (x i).property with h | h <;> rcases (x j).property with h' | h' <;>
      norm_num [h, h', circleWeight] at hij hex ⊢ <;> linarith
  refine ⟨heq, fun k => ?_⟩
  by_contra! hne
  have hs : 0 < |(t k : ℝ) - t i| := abs_pos.mpr (sub_ne_zero.mpr (Subtype.coe_ne_coe.mpr hne))
  have ha := hd k i
  have hb := hd k j
  rw [dist_circle] at ha hb
  rw [he] at hb
  have hr := radius_lipschitz (t k) (t i)
  have hc := neg_le_abs (radius (t k) - radius (t i))
  have hl := radius_nonneg (t k)
  have hm := radius_nonneg (t i)
  rcases (x i).property with hi | hi <;> rcases (x j).property with hj | hj <;>
    rcases (x k).property with hk | hk <;>
    norm_num [hi, hj, hk, circleWeight, abs_of_nonneg hl, abs_of_nonneg hm, abs_mul]
      at ha hb hij heq <;>
    linarith

private theorem lower_radius (s : I) {u : ℝ} (hu : 0 ≤ u) (hus : u ≤ radius s) :
    ∃ s' : I, |(s' : ℝ) - s| = u ∧ radius s' = radius s - u := by
  unfold radius at *
  rcases le_total (s : ℝ) (1 - s) with hs | hs
  · rw [min_eq_left hs] at hus ⊢
    let s' : I := ⟨(s : ℝ) - u, by constructor <;> linarith [s.property.2]⟩
    refine ⟨s', ?_, ?_⟩
    · change |(s : ℝ) - u - s| = u
      rw [show (s : ℝ) - u - s = -u by ring, abs_neg, abs_of_nonneg hu]
    · exact min_eq_left (by change (s : ℝ) - u ≤ 1 - (s - u); linarith)
  · rw [min_eq_right hs] at hus ⊢
    let s' : I := ⟨(s : ℝ) + u, by constructor <;> linarith [s.property.1]⟩
    refine ⟨s', ?_, ?_⟩
    · change |(s : ℝ) + u - s| = u
      rw [show (s : ℝ) + u - s = u by ring, abs_of_nonneg hu]
    · change min ((s : ℝ) + u) (1 - (s + u)) = 1 - s - u
      rw [min_eq_right (by linarith)]
      ring

/-- If a diametral pair is contained in one latitude, move the entire configuration toward
the nearer pole. -/
theorem shrink_circle_latitude {a : Type} (t : a → I) (x : a → base) (D : ℝ)
    (hD : 0 < D) (hd : ∀ i j, dist (liftPoint circleWeight (t i) (x i).val)
      (liftPoint circleWeight (t j) (x j).val) ≤ D)
    {i j : a} (he : t i = t j)
    (hij : D ≤ dist (liftPoint circleWeight (t i) (x i).val)
      (liftPoint circleWeight (t j) (x j).val)) :
    ∀ᶠ h in 𝓝[>] (0 : ℝ), ∃ q : a → susp circleWeight base,
      (∀ k, dist (q k).val (liftPoint circleWeight (t k) (x k).val) ≤ 257 * h) ∧
      ∀ k m, dist (q k) (q m) ≤ D - h := by
  obtain ⟨hdiam, hall⟩ := homogeneous_latitude t x D hD hd he.symm hij
  filter_upwards [self_mem_nhdsWithin, eventually_nhdsWithin_of_eventually_nhds
    (gt_mem_nhds hD)] with h hh hsmall
  have hp : 0 < h := hh
  have hsmall' : h < D := hsmall
  obtain ⟨s', hmove, hr⟩ := lower_radius (t i) (u := 256 * h) (by positivity)
    (by dsimp only [circleWeight] at hdiam; linarith)
  let q (k : a) : susp circleWeight base :=
    ⟨liftPoint circleWeight s' (x k).val, ⟨s', (x k).val, (x k).property, rfl⟩⟩
  refine ⟨q, fun k => ?_, fun k m => ?_⟩
  · change dist (liftPoint circleWeight s' (x k).val)
      (liftPoint circleWeight (t k) (x k).val) ≤ 257 * h
    rw [dist_circle, hall k, hmove, hr]
    rcases (x k).property with hk | hk
    · simp only [one_div, hk, mul_zero, sub_self, abs_zero, add_zero]
      linarith
    · simp only [hk, mul_one]
      rw [show circleWeight * (radius (t i) - 256 * h) - circleWeight * radius (t i) = -h by
        dsimp only [circleWeight]; ring, abs_neg, abs_of_pos hp]
      linarith
  · change dist (liftPoint circleWeight s' (x k).val) (liftPoint circleWeight s' (x m).val) ≤ D - h
    rw [same_height _ (by norm_num [circleWeight]), dist_unit, hr]
    rcases (x k).property with hk | hk <;> rcases (x m).property with hm | hm <;>
      norm_num [hk, hm, circleWeight] at hdiam ⊢ <;> linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp2900

end
end _Consolidated_004

-- Source: TbeOp2900/Motion.lean
section _Consolidated_005

/-!
# Moving active pairs at distinct heights

A finite family of signed coordinates supplies bounded vertical speeds which at least double
between the higher and lower ends of every active pair. This drop absorbs small horizontal
displacements. Pairs strictly below the diameter threshold stay below it for small times.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

/-- Bound on the speed of a point in the double cone. -/
def motionBound (J : Type) [Fintype J] (B : ℝ) := 5 * (B * 2 ^ (2 * Fintype.card (Bool × J)))

/-- Move upward at four times the prescribed speed, clipping to the interval. -/
noncomputable def advance (t : I) (v h : ℝ) : I :=
  projIcc 0 1 zero_le_one ((t : ℝ) + 4 * v * h)

/-- For a nonnegative speed vanishing at the top, no clipping occurs for small positive times. -/
theorem advance_eq (t : I) {v : ℝ} (hv : 0 ≤ v) (ht : t = 1 → v = 0) :
    ∀ᶠ h in 𝓝[>] (0 : ℝ), (advance t v h : ℝ) = (t : ℝ) + 4 * v * h := by
  by_cases he : t = 1
  · simp only [advance, ht he, mul_zero, zero_mul, add_zero, projIcc_val, eventually_true]
  have ht' : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 (fun h ↦ he (Subtype.ext h))
  have hb : ∀ᶠ h in 𝓝 (0 : ℝ), (t : ℝ) + 4 * v * h < 1 := by
    apply IsOpen.mem_nhds (isOpen_lt (by fun_prop) continuous_const)
    simpa only [mem_ofPred_eq, mul_zero, add_zero, unitInterval.coe_lt_one] using ht'
  filter_upwards [mem_nhdsWithin_of_mem_nhds hb, self_mem_nhdsWithin] with h h1 hh
  have h0 : 0 < h := hh
  exact congrArg Subtype.val (projIcc_of_mem zero_le_one
    (show (t : ℝ) + 4 * v * h ∈ I from ⟨by nlinarith [t.property.1, mul_nonneg hv h0.le], h1.le⟩))

variable {J : Type} [Fintype J] [Nonempty J] {S : Set (J → ℝ)}

omit [Nonempty J] in
/-- For fixed angular coordinate the horizontal vector varies at speed at most the weight. -/
theorem horizontal_height {l : ℝ} (hl : 0 ≤ l) (hS : BoundedCoords S) (s t : I) (x : S) :
    dist (horizontal l s x.val) (horizontal l t x.val) ≤ l * |(s : ℝ) - t| := by
  apply (dist_pi_le_iff (mul_nonneg hl (abs_nonneg _))).2
  intro j
  rw [Real.dist_eq]
  change |l * radius s * x.val j - l * radius t * x.val j| ≤ _
  rw [show l * radius s * x.val j - l * radius t * x.val j =
    l * (radius s - radius t) * x.val j by ring, abs_mul, abs_mul, abs_of_nonneg hl]
  exact (mul_le_of_le_one_right (mul_nonneg hl (abs_nonneg _)) (hS _ x.property _)).trans
    (mul_le_mul_of_nonneg_left (radius_lipschitz s t) hl)

/-- Any coordinate witnessing the full diameter with increasing height takes its larger value
at the higher end. -/
theorem lift_orientation (l : ℝ) (s t : I) (x y : J → ℝ) (hs : s < t) (j : Bool × J) :
    liftPoint l s x j - liftPoint l t y j < dist (liftPoint l s x) (liftPoint l t y) := by
  rw [dist_lift, abs_of_neg (sub_neg.mpr (show (s : ℝ) < t from hs))]
  have h := dist_le_pi_dist (horizontal l s x) (horizontal l t y) j.2
  rw [Real.dist_eq, abs_le] at h
  rcases j with ⟨b, j⟩
  cases b <;> simp [liftPoint, horizontal] at * <;> linarith [show (s : ℝ) < t from hs]

variable {a : Type} [Finite a] [Nonempty a]

/-- A change of angular coordinates with suitably small horizontal motion and strict decrease
on the active pairs in each latitude suffices to shrink the entire configuration. -/
theorem shrink_by_motion {l B : ℝ} (hB : 1 ≤ B) (t : a → I) (x : a → S) (D : ℝ)
    (hd : ∀ i j, dist (liftPoint l (t i) (x i).val) (liftPoint l (t j) (x j).val) ≤ D)
    (localStep : ∀ v : I → ℝ, v 1 = 0 → (∀ s, 0 ≤ v s) → (∀ s, s ≠ 1 → B ≤ v s) →
      ∀ᶠ h in 𝓝[>] (0 : ℝ), ∃ y : a → S,
        (∀ i, dist (horizontal l (advance (t i) (v (t i)) h) (y i).val)
          (horizontal l (t i) (x i).val) ≤ v (t i) * h / 2) ∧
        ∀ i j, t i = t j →
          dist (liftPoint l (t i) (x i).val) (liftPoint l (t j) (x j).val) = D →
          dist (liftPoint l (advance (t i) (v (t i)) h) (y i).val)
            (liftPoint l (advance (t j) (v (t j)) h) (y j).val) ≤ D - h) :
    ∀ᶠ h in 𝓝[>] (0 : ℝ), ∃ q : a → susp l S,
      (∀ i, dist (q i).val (liftPoint l (t i) (x i).val) ≤ motionBound J B * h) ∧
        ∀ i j, dist (q i) (q j) ≤ D - h := by
  let p (i : a) := liftPoint l (t i) (x i).val
  obtain ⟨w, hw1, hw, hpos, hw2⟩ := exists_velocity (fun i ↦ (t i : ℝ))
    (fun k i ↦ p i k) (fun i j ↦ dist (p i) (p j)) D (fun i ↦ (t i).property.2)
    (fun k i j ↦ (le_abs_self _).trans <| (dist_le_pi_dist (p j) (p i) k).trans (hd j i))
    (fun i j h ↦ h ▸ dist_attained (p i) (p j))
    (fun k i j h ↦ (lift_orientation l _ _ _ _ h k).trans_le (hd i j))
  let v (s : I) := B * w s
  have hv1 : v 1 = 0 := by simp only [Icc.coe_one, hw1, mul_zero, v]
  have hv (s : I) : 0 ≤ v s := mul_nonneg (by linarith) (hw s).1
  have hvlow (s : I) (hs : s ≠ 1) : B ≤ v s :=
    le_mul_of_one_le_right (by linarith) (hpos _ (fun h ↦ hs (Subtype.ext h)))
  have hvmax (s : I) : 5 * v s ≤ motionBound J B := by
    dsimp only [motionBound, v]
    gcongr
    exact (hw s).2
  have he := Filter.eventually_all.mpr (fun i : a ↦ advance_eq (t i) (hv _) (fun h ↦ h ▸ hv1))
  have he' : ∀ᶠ h in 𝓝[>] (0 : ℝ), ∀ i j, t i < t j →
      (t i : ℝ) + 4 * v (t i) * h < (t j : ℝ) + 4 * v (t j) * h := by
    apply Filter.eventually_all.mpr
    intro i
    apply Filter.eventually_all.mpr
    intro j
    by_cases hij : t i < t j
    · filter_upwards [mem_nhdsWithin_of_mem_nhds
        ((isOpen_lt (f := fun h : ℝ ↦ (t i : ℝ) + 4 * v (t i) * h)
          (g := fun h : ℝ ↦ (t j : ℝ) + 4 * v (t j) * h) (by fun_prop) (by fun_prop)).mem_nhds
          (show (t i : ℝ) + 4 * v (t i) * 0 < (t j : ℝ) + 4 * v (t j) * 0 by simpa using hij))]
        with h hh using fun _ ↦ hh
    · exact Filter.Eventually.of_forall fun _ h ↦ (hij h).elim
  have slack : ∀ᶠ h in 𝓝[>] (0 : ℝ), ∀ i j, dist (p i) (p j) < D →
      dist (p i) (p j) + (2 * motionBound J B + 1) * h < D := by
    apply Filter.eventually_all.mpr
    intro i
    apply Filter.eventually_all.mpr
    intro j
    by_cases hij : dist (p i) (p j) < D
    · filter_upwards [mem_nhdsWithin_of_mem_nhds
        ((isOpen_lt (f := fun h : ℝ ↦ dist (p i) (p j) + (2 * motionBound J B + 1) * h)
          (by fun_prop) continuous_const).mem_nhds
          (show dist (p i) (p j) + (2 * motionBound J B + 1) * 0 < D by simpa using hij))]
        with h hh using fun _ ↦ hh
    · exact Filter.Eventually.of_forall fun _ h ↦ (hij h).elim
  filter_upwards [he, he', slack, localStep v hv1 hv hvlow, self_mem_nhdsWithin] with h e e' sl y hh
  obtain ⟨y, hy, heq⟩ := y
  have hh' : 0 ≤ h := (show 0 < h from hh).le
  let T (i : a) := advance (t i) (v (t i)) h
  let q (i : a) : susp l S := ⟨liftPoint l (T i) (y i).val, T i, y i, (y i).property, rfl⟩
  have hmove (i : a) : dist (q i).val (p i) ≤ motionBound J B * h := by
    change dist (liftPoint _ _ _) (liftPoint _ _ _) ≤ _
    rw [dist_lift, show (T i : ℝ) = _ from e i]
    rw [show (t i : ℝ) + 4 * v (t i) * h - t i = 4 * v (t i) * h by ring,
      abs_of_nonneg (by positivity [hv (t i)])]
    nlinarith [hy i, mul_le_mul_of_nonneg_right (hvmax (t i)) hh', mul_nonneg (hv (t i)) hh']
  refine ⟨q, hmove, fun i j ↦ ?_⟩
  rcases (hd i j).lt_or_eq with lt | eq
  · have htri := dist_triangle4_right (q i).val (q j).val (p i) (p j)
    change dist (q i).val (q j).val ≤ _
    linarith [sl i j lt, hmove i, hmove j]
  have step (u z : a) (hlt : t u < t z) (huz : dist (p u) (p z) = D) :
      dist (q u) (q z) ≤ D - h := by
    have hov := mul_le_mul_of_nonneg_left (hw2 u z hlt huz) (show 0 ≤ B by linarith)
    have hvuz : 2 * v (t z) ≤ v (t u) := by dsimp only [v]; linarith
    have hlow := hvlow (t u) (ne_of_lt (hlt.trans_le (t z).property.2))
    have htu : (T u : ℝ) < T z := by
      rw [show (T u : ℝ) = _ from e u, show (T z : ℝ) = _ from e z]
      exact e' _ _ hlt
    have tri := dist_triangle4_right (horizontal l (T u) (y u).val) (horizontal l (T z) (y z).val)
      (horizontal l (t u) (x u).val) (horizontal l (t z) (x z).val)
    change dist (q u).val (q z).val ≤ _
    change dist (liftPoint l (T u) (y u).val) (liftPoint l (T z) (y z).val) ≤ _
    rw [dist_lift, abs_of_neg (sub_neg.mpr htu)]
    change dist (liftPoint _ _ _) (liftPoint _ _ _) = D at huz
    rw [dist_lift, abs_of_neg (sub_neg.mpr (show (t u : ℝ) < t z from hlt))] at huz
    rw [show (T u : ℝ) = _ from e u, show (T z : ℝ) = _ from e z]
    nlinarith [hy u, hy z, mul_le_mul_of_nonneg_right hvuz hh',
      mul_le_mul_of_nonneg_right (hB.trans hlow) hh']
  rcases lt_trichotomy (t i) (t j) with hlt | hsame | hlt
  · exact step i j hlt eq
  · exact heq _ _ hsame eq
  · rw [dist_comm]
    exact step j i hlt ((dist_comm (p j) (p i)).trans eq)

/-- If no pair on a common latitude attains the threshold, vertical motion alone suffices. -/
theorem shrink_separated (hS : BoundedCoords S) {l : ℝ} (hl : 0 < l) (hl' : l ≤ 1 / 128)
    (t : a → I) (x : a → S) (D : ℝ) (_hD : 0 < D)
    (hd : ∀ i j, dist (liftPoint l (t i) (x i).val) (liftPoint l (t j) (x j).val) ≤ D)
    (hs : ∀ i j, t i = t j → dist (liftPoint l (t i) (x i).val) (liftPoint l (t j) (x j).val) < D) :
    ∀ᶠ h in 𝓝[>] (0 : ℝ), ∃ q : a → susp l S,
      (∀ i, dist (q i).val (liftPoint l (t i) (x i).val) ≤ motionBound J 1 * h) ∧
        ∀ i j, dist (q i) (q j) ≤ D - h := by
  apply shrink_by_motion le_rfl t x D hd
  intro v hv1 hv _
  have he := Filter.eventually_all.mpr (fun i : a ↦ advance_eq (t i) (hv _) (fun h ↦ h ▸ hv1))
  filter_upwards [he, self_mem_nhdsWithin] with h he hh
  have hp : 0 < h := hh
  refine ⟨x, fun i ↦ ?_, fun i j ht eq ↦ ((hs i j ht).ne eq).elim⟩
  apply (horizontal_height hl.le hS _ _ _).trans
  rw [he i, add_sub_cancel_left, abs_of_nonneg (by positivity [hv (t i)])]
  nlinarith [mul_le_mul_of_nonneg_right hl' (mul_nonneg (hv (t i)) hp.le),
    mul_nonneg (hv (t i)) hp.le]

end TopologyByExample.OpenProblems.Solutions.TbeOp2900

end
end _Consolidated_005

-- Source: TbeOp2900/SphereTopology.lean
section _Consolidated_006

/-!
# Connectedness and local connectedness of the sphere models

Local connectedness follows from the latitude quotient and induction from the two-point sphere.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

/-- The compactification of positive-dimensional Euclidean space is connected. -/
theorem sphereConnected (n : ℕ) : ConnectedSpace (OnePoint (Fin (n + 1) → ℝ)) := by
  infer_instance

private theorem roundLocallyConnected (n : ℕ) : LocallyConnectedSpace (Round n) := by
  induction n with
  | zero =>
    have : Finite (OnePoint (Fin 0 → ℝ)) := inferInstanceAs (Finite (Option (Fin 0 → ℝ)))
    have : Finite (Round 0) := Finite.of_injective _ (roundHomeo 0).symm.injective
    infer_instance
  | succ n ih =>
    have : LocallyPathConnectedSpace unitInterval :=
      (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
    exact (IsQuotientMap.of_surjective_continuous (surjective_latitude n)
      (continuous_latitude n)).isCoinducing.locallyConnectedSpace

/-- Every one-point compactification model of a finite-dimensional sphere is locally connected. -/
theorem sphereLocallyConnected (n : ℕ) : LocallyConnectedSpace (OnePoint (Fin n → ℝ)) := by
  have := roundLocallyConnected n
  exact (roundHomeo n).isOpenEmbedding.locallyConnectedSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp2900

end
end _Consolidated_006

-- Source: TbeOp2900/SuspensionHomeo.lean
section _Consolidated_007

/-!
# The signed-coordinate suspension is a sphere

The signed-coordinate parametrization and the round latitude parametrization have the same
fibers. The quotient property identifies their ranges as compact Hausdorff spaces.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Filter Topology Function
open scoped unitInterval OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

/-- The starting pair of points is the one-point compactification of zero-dimensional
Euclidean space. -/
def baseHomeo : base ≃ₜ OnePoint (Fin 0 → ℝ) := by
  classical
  let b0 : base := ⟨fun _ => 0, Or.inl rfl⟩
  let b1 : base := ⟨fun _ => 1, Or.inr rfl⟩
  have hne : b0 ≠ b1 := fun he =>
    zero_ne_one (α := ℝ) (congrArg (fun x : base => x.val ()) he)
  let f (p : OnePoint (Fin 0 → ℝ)) := p.elim b0 fun _ => b1
  have hf : Bijective f := by
    constructor
    · intro x y h
      induction x using OnePoint.rec <;> induction y using OnePoint.rec
      · rfl
      · exact (hne h).elim
      · exact (hne h.symm).elim
      · congr 1
        apply Subsingleton.elim
    · intro x
      rcases x.prop with h | h
      · exact ⟨∞, Subtype.ext (funext fun i => by cases i; exact h.symm)⟩
      · exact ⟨(0 : Fin 0 → ℝ), Subtype.ext (funext fun i => by cases i; exact h.symm)⟩
  have : Finite (OnePoint (Fin 0 → ℝ)) := inferInstanceAs (Finite (Option (Fin 0 → ℝ)))
  exact ((Equiv.ofBijective f hf).toHomeomorphOfContinuousClosed continuous_of_discreteTopology
    (continuous_of_discreteTopology (f := f)).isClosedMap).symm

private lemma lift_fibers {J : Type} [Finite J] [Nonempty J] {l : ℝ} (hl : 0 < l)
    (t s : I) (x y : J → ℝ) : liftPoint l t x = liftPoint l s y ↔
      t = s ∧ (t = 0 ∨ t = 1 ∨ x = y) := by
  let := Fintype.ofFinite J
  constructor
  · intro he
    have hd : dist (liftPoint l t x) (liftPoint l s y) = 0 := dist_eq_zero.mpr he
    rw [dist_lift] at hd
    have hts : (t : ℝ) = s := sub_eq_zero.mp (abs_eq_zero.mp
      (by linarith [dist_nonneg (x := horizontal l t x) (y := horizontal l s y),
        abs_nonneg ((t : ℝ) - s)]))
    have ht : t = s := Subtype.ext hts
    subst s
    refine ⟨rfl, ?_⟩
    by_cases ht0 : t = 0
    · exact Or.inl ht0
    by_cases ht1 : t = 1
    · exact Or.inr (Or.inl ht1)
    have hp : (0 : I) < t := (show (0 : I) ≤ t from bot_le).lt_of_ne (Ne.symm ht0)
    have hq : t < (1 : I) := (show t ≤ (1 : I) from le_top).lt_of_ne ht1
    have hr : 0 < radius t := lt_min (show (0 : ℝ) < t from hp) (sub_pos.mpr hq)
    have h := same_height l hl.le t x y
    rw [he, dist_self] at h
    have hd₀ := (mul_eq_zero.mp h.symm).resolve_left (mul_pos hl hr).ne'
    exact Or.inr (Or.inr (dist_eq_zero.mp hd₀))
  · rintro ⟨rfl, h | h | h⟩
    · funext k
      simp only [liftPoint, h, Icc.coe_zero, ite_mul, one_mul, neg_mul, radius, sub_zero,
          zero_le_one, inf_of_le_left, mul_zero, zero_mul, add_zero]
    · funext k
      simp only [liftPoint, h, Icc.coe_one, ite_mul, one_mul, neg_mul, radius, sub_self,
          zero_le_one, inf_of_le_right, mul_zero, zero_mul, add_zero]
    · rw [h]

/-- Suspending any sphere model in the signed coordinates yields the next sphere. -/
def suspHomeo {J : Type} [Finite J] [Nonempty J] {l : ℝ} (hl : 0 < l)
    {S : Set (J → ℝ)} {n : ℕ} (e : S ≃ₜ OnePoint (Fin n → ℝ)) :
    susp l S ≃ₜ OnePoint (Fin (n + 1) → ℝ) := by
  classical
  let H := e.trans (roundHomeo n)
  let f (p : I × Round n) : susp l S := ⟨liftPoint l p.1 (H.symm p.2).val,
    p.1, (H.symm p.2).val, (H.symm p.2).prop, rfl⟩
  have cf : Continuous f := by
    apply Continuous.subtype_mk
    apply continuous_pi
    rintro ⟨b, j⟩
    change Continuous (fun p : I × Round n =>
      (p.1 : ℝ) + (if b then 1 else -1) * l * radius p.1 * (H.symm p.2).val j)
    have hr : Continuous radius :=
      continuous_subtypeVal.min (continuous_const.sub continuous_subtypeVal)
    exact (continuous_subtypeVal.comp continuous_fst).add <|
      (continuous_const.mul (hr.comp continuous_fst)).mul <|
        (continuous_apply j).comp
          (continuous_subtypeVal.comp (H.symm.continuous.comp continuous_snd))
  have sf : Surjective f := by
    rintro ⟨_, t, x, hx, rfl⟩
    exact ⟨(t, H ⟨x, hx⟩), Subtype.ext (by simp only [Homeomorph.symm_apply_apply, f])⟩
  have hker (p q : I × Round n) : f p = f q ↔ latitude n p = latitude n q := by
    rw [← Subtype.coe_inj, latitude_eq_iff]
    change liftPoint l _ _ = liftPoint l _ _ ↔ _
    rw [lift_fibers hl]
    simp only [Subtype.coe_inj, H.symm.injective.eq_iff]
  let g := f ∘ surjInv (surjective_latitude n)
  have hgf (p : I × Round n) : g (latitude n p) = f p :=
    (hker ..).mpr (surjInv_eq (surjective_latitude n) _)
  have cg : Continuous g := by
    apply (IsQuotientMap.of_surjective_continuous (surjective_latitude n)
      (continuous_latitude n)).continuous_iff.mpr
    rw [show g ∘ latitude n = f from funext hgf]
    exact cf
  have bg : Bijective g := by
    constructor
    · intro a b hab
      obtain ⟨p, rfl⟩ := surjective_latitude n a
      obtain ⟨q, rfl⟩ := surjective_latitude n b
      exact (hker ..).mp (by simpa only [hgf] using hab)
    · intro y
      obtain ⟨p, rfl⟩ := sf y
      exact ⟨_, hgf p⟩
  exact ((Equiv.ofBijective g bg).toHomeomorphOfContinuousClosed cg cg.isClosedMap).symm.trans
    (roundHomeo (n + 1)).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp2900

end
end _Consolidated_007

-- Source: TbeOp2900/CircleShrinks.lean
section _Consolidated_008

/-!
# Linear shrinking on the base circle

A configuration either contains a pair on a diametral latitude or can be shrunk by
vertical motion at distinct heights.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

/-- Finite subsets of the suspension of the two-point space can lower their diameter by
`h` while moving each point by at most `257 * h`. -/
theorem circle_shrinks : Shrinks (susp circleWeight base) 257 := by
  intro a _ _ p D hD hd
  choose t y hy he using fun i => (p i).property
  let x (i : a) : base := ⟨y i, hy i⟩
  have heq (i : a) : (p i).val = liftPoint circleWeight (t i) (x i).val := he i
  have hb (i j : a) :
      dist (liftPoint circleWeight (t i) (x i).val) (liftPoint circleWeight (t j) (x j).val) ≤ D :=
    (heq i) ▸ (heq j) ▸ hd i j
  by_cases hs : ∀ i j, t i = t j →
      dist (liftPoint circleWeight (t i) (x i).val) (liftPoint circleWeight (t j) (x j).val) < D
  · have h := shrink_separated bounded_base (l := circleWeight) (by norm_num [circleWeight])
      (by norm_num [circleWeight]) t x D hD hb hs
    have hbound : motionBound Unit 1 ≤ 257 := by norm_num [motionBound]
    filter_upwards [h, self_mem_nhdsWithin] with u hu hu'
    obtain ⟨q, hq, hsmall⟩ := hu
    refine ⟨q, fun i => ?_, hsmall⟩
    change dist (q i).val (p i).val ≤ _
    rw [heq i]
    exact (hq i).trans (mul_le_mul_of_nonneg_right hbound (le_of_lt hu'))
  · push Not at hs
    obtain ⟨i, j, hh, hmax⟩ := hs
    filter_upwards [shrink_circle_latitude t x D hD hb hh hmax] with u hu
    obtain ⟨q, hq, hsmall⟩ := hu
    refine ⟨q, fun k => ?_, hsmall⟩
    change dist (q k).val (p k).val ≤ _
    simpa only [heq] using hq k

end TopologyByExample.OpenProblems.Solutions.TbeOp2900

end
end _Consolidated_008

-- Source: TbeOp2900/Latitudes.lean
section _Consolidated_009

/-!
# Quantitative shrinking under suspension

Within each latitude apply the base-space perturbation at a rate that pays for the latitude's
possible increase in radius. A sufficiently small horizontal weight keeps the cost of all such
angular changes below the allowance in the vertical motion estimate.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

variable {J : Type} [Fintype J] [Nonempty J] {S : Set (J → ℝ)}

private theorem horizontal_same (l : ℝ) (hl : 0 ≤ l) (s : I) (x y : J → ℝ) :
    dist (horizontal l s x) (horizontal l s y) = l * radius s * dist x y := by
  simpa only [dist_lift, sub_self, abs_zero, zero_add] using same_height l hl s x y

omit [Nonempty J] in
private theorem base_dist_le (hS : BoundedCoords S) (u v : S) : dist u v ≤ 2 := by
  change dist u.val v.val ≤ 2
  apply (dist_pi_le_iff (by norm_num)).2
  intro j
  change |u.val j - v.val j| ≤ 2
  rw [abs_le]
  obtain ⟨hu₁, hu₂⟩ := abs_le.mp (hS _ u.property j)
  obtain ⟨hv₁, hv₂⟩ := abs_le.mp (hS _ v.property j)
  constructor <;> linarith

private theorem speed_cost {C l v : ℝ} (hC : 0 ≤ C) (hl : 0 < l)
    (hl' : l * (C + 1) ≤ 1 / 128) (hv : 8 * (C + 1) ≤ v) :
    4 * l * v + C * (1 + 8 * l * v) ≤ v / 2 := by
  have hv' : 0 ≤ v := by linarith
  nlinarith [mul_le_mul_of_nonneg_right hl' hv', mul_nonneg hl.le hv']

variable {a : Type} [Finite a] [Nonempty a]

private theorem move_one_group (hS : BoundedCoords S) {C l D : ℝ} (hC : 0 ≤ C)
    (hg : Shrinks S C) (hl : 0 < l) (hl' : l * (C + 1) ≤ 1 / 128) (hD : 0 < D)
    (s : I) (w : ℝ) (hw : 0 ≤ w) (hwt : s = 1 → w = 0)
    (hslow : s ≠ 1 → 8 * (C + 1) ≤ w) (u : a → S)
    (hd : ∀ i j, dist (liftPoint l s (u i).val) (liftPoint l s (u j).val) ≤ D) :
    ∀ᶠ h in 𝓝[>] (0 : ℝ), ∃ y : a → S,
      (∀ i, dist (horizontal l (advance s w h) (y i).val) (horizontal l s (u i).val)
        ≤ w * h / 2) ∧
      ∀ i j, dist (liftPoint l (advance s w h) (y i).val)
        (liftPoint l (advance s w h) (y j).val) ≤ D - h := by
  classical
  let _ := Fintype.ofFinite a
  have hl0 : l ≤ 1 / 128 := by nlinarith [mul_nonneg hl.le hC]
  have he := advance_eq s hw hwt
  have ha : ∀ᶠ h in 𝓝[>] (0 : ℝ), |(advance s w h : ℝ) - s| = 4 * w * h := by
    filter_upwards [he, self_mem_nhdsWithin] with h e hh
    rw [e, add_sub_cancel_left, abs_of_nonneg (mul_nonneg (by linarith) (show 0 < h from hh).le)]
  by_cases hr : radius s = 0
  · have hc : ∀ᶠ h in 𝓝[>] (0 : ℝ), (8 * l * w + 1) * h < D := by
      apply mem_nhdsWithin_of_mem_nhds
      apply (isOpen_lt (by fun_prop) continuous_const).mem_nhds
      simpa only [mem_ofPred_eq, mul_zero] using hD
    filter_upwards [ha, hc, self_mem_nhdsWithin] with h h1 h2 hh
    have wh : 0 ≤ w * h := mul_nonneg hw (show 0 < h from hh).le
    refine ⟨u, fun i ↦ ?_, fun i j ↦ ?_⟩
    · apply (horizontal_height hl.le hS _ _ (u i)).trans
      rw [h1]
      nlinarith [mul_le_mul_of_nonneg_right hl0 wh]
    · have hrad := radius_lipschitz (advance s w h) s
      rw [hr, sub_zero, abs_of_nonneg (radius_nonneg _), h1] at hrad
      rw [same_height l hl.le]
      have hb := mul_le_mul_of_nonneg_left (base_dist_le hS (u i) (u j))
        (mul_nonneg hl.le (radius_nonneg (advance s w h)))
      change l * radius (advance s w h) * dist (u i).val (u j).val ≤ D - h
      change l * radius (advance s w h) * dist (u i).val (u j).val ≤ _ at hb
      nlinarith [mul_le_mul_of_nonneg_left hrad hl.le]
  have hr' : 0 < radius s := (radius_nonneg s).lt_of_ne' hr
  have htop : s ≠ 1 := fun h ↦ hr (by simp [h, radius])
  let c := l * radius s
  have hcoef : 0 < c := mul_pos hl hr'
  let k := (1 + 8 * l * w) / c
  have hk : 0 < k := div_pos (by positivity) hcoef
  have hck : c * k = 1 + 8 * l * w := by dsimp only [k]; field_simp
  have hd' (i j : a) : dist (u i) (u j) ≤ D / c := by
    apply (le_div_iff₀ hcoef).2
    rw [mul_comm]
    change l * radius s * dist (u i).val (u j).val ≤ D
    rw [← same_height l hl.le]
    exact hd i j
  have ht := eventually_nhdsGT_zero_mul_left hk (hg a u (D / c) (div_pos hD hcoef) hd')
  filter_upwards [ht, ha, self_mem_nhdsWithin] with h hres hmove hh
  obtain ⟨y, hy, hdiam⟩ := hres
  have hh' : 0 ≤ h := (show 0 < h from hh).le
  refine ⟨y, fun i ↦ ?_, fun i j ↦ ?_⟩
  · have hb := dist_triangle (horizontal l (advance s w h) (y i).val)
      (horizontal l s (y i).val) (horizontal l s (u i).val)
    rw [horizontal_same l hl.le] at hb
    have h₁ := horizontal_height hl.le hS (advance s w h) s (y i)
    rw [hmove] at h₁
    have h₂ := mul_le_mul_of_nonneg_left (hy i) hcoef.le
    change c * dist (y i).val (u i).val ≤ _ at h₂
    change _ ≤ _ + c * dist (y i).val (u i).val at hb
    have hprod : c * (C * (k * h)) = C * (1 + 8 * l * w) * h := by rw [← hck]; ring
    rw [hprod] at h₂
    nlinarith [mul_le_mul_of_nonneg_right (speed_cost hC hl hl' (hslow htop)) hh']
  · have hold := mul_le_mul_of_nonneg_left (hdiam i j) hcoef.le
    rw [mul_sub, mul_div_cancel₀ _ hcoef.ne', ← mul_assoc, hck] at hold
    have hrad := (le_abs_self _).trans (radius_lipschitz (advance s w h) s)
    rw [hmove] at hrad
    have hnew : l * (radius (advance s w h) - radius s) * dist (y i) (y j) ≤
        8 * l * w * h := by
      have h₁ := mul_le_mul_of_nonneg_left hrad hl.le
      have h₂ := mul_le_mul_of_nonneg_right h₁ (dist_nonneg (x := y i) (y := y j))
      have h₃ := mul_le_mul_of_nonneg_left (base_dist_le hS (y i) (y j))
        (show 0 ≤ l * (4 * w * h) by positivity)
      linarith
    rw [same_height l hl.le]
    change l * radius (advance s w h) * dist (y i) (y j) ≤ _
    dsimp only [c] at hold
    linarith

/-- A sufficiently small horizontal weight preserves the quantitative shrinking property. -/
theorem shrinks_susp {C l : ℝ} (hC : 0 ≤ C) (hS : BoundedCoords S)
    (hg : Shrinks S C) (hl : 0 < l) (hl' : l * (C + 1) ≤ 1 / 128) :
    Shrinks (susp l S) (motionBound J (8 * (C + 1))) := by
  classical
  intro a _ _ p D hD hd
  choose t u hu he using fun i : a ↦ (p i).property
  let x (i : a) : S := ⟨u i, hu i⟩
  have hd' (i j : a) : dist (liftPoint l (t i) (x i).val) (liftPoint l (t j) (x j).val) ≤ D := by
    simpa only [← he, x, Subtype.dist_eq] using hd i j
  change ∀ᶠ h in _, ∃ q : a → susp l S, (∀ i, dist (q i).val (p i).val ≤ _) ∧ _
  simp_rw [he]
  apply shrink_by_motion (by linarith : 1 ≤ 8 * (C + 1)) t x D hd'
  intro v hv1 hv hslow
  have hg' (s : range t) : ∀ᶠ h in 𝓝[>] (0 : ℝ), ∃ y : a → S,
      (∀ i, t i = s.val → dist (horizontal l (advance s.val (v s.val) h) (y i).val)
        (horizontal l s.val (x i).val) ≤ v s.val * h / 2) ∧
      ∀ i j, t i = s.val → t j = s.val → dist (liftPoint l (advance s.val (v s.val) h) (y i).val)
        (liftPoint l (advance s.val (v s.val) h) (y j).val) ≤ D - h := by
    obtain ⟨k, hk⟩ := s.property
    let idx (i : a) := if t i = s.val then i else k
    have hs (i : a) : t (idx i) = s.val := by dsimp [idx]; split <;> assumption
    have hd'' (i j : a) := hd' (idx i) (idx j)
    simp_rw [hs] at hd''
    filter_upwards [move_one_group hS hC hg hl hl' hD s.val (v s.val) (hv _)
      (fun h ↦ h ▸ hv1) (hslow _) (fun i ↦ x (idx i)) hd''] with h hh
    rcases hh with ⟨y, hy, heq⟩
    exact ⟨y, fun i hi ↦ by simpa only [hi, ↓reduceIte, idx] using hy i, fun i j _ _ ↦ heq i j⟩
  filter_upwards [Filter.eventually_all.mpr hg'] with h hh
  choose g hmove hdiam using hh
  let s (i : a) : range t := ⟨t i, mem_range_self _⟩
  refine ⟨fun i ↦ g (s i) i, fun i ↦ hmove (s i) i rfl, fun i j hij _ ↦ ?_⟩
  have hij' : s j = s i := Subtype.ext hij.symm
  dsimp only
  rw [hij', ← hij]
  exact hdiam (s i) i j rfl hij.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp2900

end
end _Consolidated_009

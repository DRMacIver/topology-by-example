/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CantorOrbit.Chain

/-!
# Contractions of products of cross-polytope hemispheres

Each hemisphere is supported on an initial segment of coordinates, with its last
coordinate nonnegative. Interpolating towards that last positive vertex preserves
the ℓ¹ norm. In the supremum metric, the interpolation is nonexpansive at a fixed
time and has speed at most two.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

variable {n : ℕ}

/-- Membership in the product of the hemispheres specified by the multi-index. -/
def Good (I : Degree n) (x : Block n) : Prop :=
  ∀ (j : Fin n) (i : Fin (2 ^ j.val + 1)),
    (I j < i.val → (x j).val i = 0) ∧ (I j = i.val → 0 ≤ (x j).val i)

/-- The zeroth hemisphere product contains the product of the zeroth positive poles. -/
theorem good_zero : Good (0 : Degree n) (default : Block n) := by
  intro j i
  change (0 < i.val → (pole 0 : Sphere (2 ^ j.val)).val i = 0) ∧
    (0 = i.val → 0 ≤ (pole 0 : Sphere (2 ^ j.val)).val i)
  constructor
  · intro hi
    have hne : (0 : Fin (2 ^ j.val + 1)) ≠ i := by
      intro e
      have h := congrArg Fin.val e
      simp at h
      omega
    simp [pole, hne]
  · intro _
    simp only [pole]
    split <;> norm_num

/-- Both signs of a lower-dimensional hemisphere lie in the next hemisphere. -/
theorem good_step {I : Degree n} {j : Fin n} (hj : 0 < I j) {x : Block n}
    (hx : Good (dec I j) x) : Good I x ∧ Good I (flip j x) := by
  have hbelow : dec I j j < I j := by simp [dec]; omega
  have hz (i : Fin (2 ^ j.val + 1)) (hi : I j ≤ i.val) : (x j).val i = 0 :=
    (hx j i).1 (hbelow.trans_le hi)
  constructor
  · intro k i
    by_cases hk : k = j
    · subst k
      exact ⟨fun hi ↦ hz i hi.le, fun hi ↦ (hz i hi.le).symm ▸ le_rfl⟩
    · simpa [dec, hk] using hx k i
  · intro k i
    by_cases hk : k = j
    · subst k
      constructor
      · intro hi
        simp [flip, antipode, hz i hi.le]
      · intro hi
        simp [flip, antipode, hz i hi.le]
    · simpa [dec, flip, hk] using hx k i

/-- A coordinate reflection preserves distance. -/
theorem dist_flip (j : Fin n) (x y : Block n) : dist (flip j x) (flip j y) = dist x y := by
  have hcoord (i : Fin n) : dist (flip j x i) (flip j y i) = dist (x i) (y i) := by
    by_cases hi : i = j
    · simp [flip, hi, Subtype.dist_eq, antipode]
    · simp [flip, hi]
  exact le_antisymm ((dist_pi_le_iff dist_nonneg).mpr fun i ↦
    (hcoord i).trans_le ((dist_pi_le_iff dist_nonneg).mp le_rfl i))
    ((dist_pi_le_iff dist_nonneg).mpr fun i ↦
      (hcoord i).symm.trans_le ((dist_pi_le_iff dist_nonneg).mp le_rfl i))

private def slide {d : ℕ} (p : Fin (d + 1)) (r : ℝ) (hr : r ∈ Icc 0 1)
    (x : Sphere d) (hx : 0 ≤ x.val p) : Sphere d :=
  ⟨fun i ↦ (1 - r) * x.val i + r * (pole p).val i, by
    have habs (i : Fin (d + 1)) :
        |(1 - r) * x.val i + r * (pole p).val i| =
          (1 - r) * |x.val i| + r * |(pole p).val i| := by
      by_cases hi : p = i
      · subst i
        have h₀ := mul_nonneg (sub_nonneg.mpr hr.2) hx
        simp [pole, abs_of_nonneg hx, abs_of_nonneg (add_nonneg h₀ hr.1)]
      · simp [pole, hi, abs_mul, abs_of_nonneg (sub_nonneg.mpr hr.2)]
    simp_rw [habs]
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, x.property, (pole p).property]
    ring⟩

private theorem abs_sphere_apply_le_one {d : ℕ} (x : Sphere d) (i : Fin (d + 1)) :
    |x.val i| ≤ 1 := by
  calc
    |x.val i| ≤ ∑ j, |x.val j| :=
      Finset.single_le_sum (fun j _ ↦ abs_nonneg (x.val j)) (Finset.mem_univ i)
    _ = 1 := x.property

/-- A hemisphere product contracts to its last positive poles in K discrete time steps.
At adjacent steps the change in distance is at most 2 / K. -/
theorem exists_move (I : Degree n) (hb : ∀ j, I j ≤ 2 ^ j.val) (K : ℕ) (hk : 0 < K) :
    ∃ (H : ℕ → Block n → Block n) (v : Block n),
      H 0 = id ∧ H K = (fun _ ↦ v) ∧ Good I v ∧
      (∀ t ≤ K, ∀ x, Good I x → Good I (H t x)) ∧
      (∀ t < K, ∀ a b : ℕ, t ≤ a → a ≤ t + 1 → t ≤ b → b ≤ t + 1 →
        ∀ x y, Good I x → Good I y →
          dist (H a x) (H b y) ≤ dist x y + 2 / (K : ℝ)) := by
  classical
  have hk' : (0 : ℝ) < K := by exact_mod_cast hk
  let p (j : Fin n) : Fin (2 ^ j.val + 1) := ⟨I j, Nat.lt_succ_of_le (hb j)⟩
  let v : Block n := fun j ↦ pole (p j)
  let r (t : ℕ) := (t : ℝ) / (K : ℝ)
  have hr (t : ℕ) (ht : t ≤ K) : r t ∈ Icc 0 1 :=
    ⟨by dsimp [r]; positivity, (div_le_one hk').mpr (by exact_mod_cast ht)⟩
  let H (t : ℕ) (x : Block n) : Block n :=
    if t = 0 then x else if t = K then v else
      if ht : t ≤ K ∧ Good I x then
        fun j ↦ slide (p j) (r t) (hr t ht.1) (x j) ((ht.2 j (p j)).2 rfl)
      else v
  have hH (t : ℕ) (ht : t ≤ K) (x : Block n) (hx : Good I x)
      (j : Fin n) (i : Fin (2 ^ j.val + 1)) :
      (H t x j).val i = (1 - r t) * (x j).val i + r t * (v j).val i := by
    by_cases h₀ : t = 0
    · subst t
      simp [H, r]
    by_cases hK : t = K
    · subst t
      simp [H, r, hk.ne', hk'.ne']
    simp [H, h₀, hK, ht, hx, slide, v]
  have hv : Good I v := by
    intro j i
    constructor
    · intro hi
      have hne : p j ≠ i := fun e ↦ hi.ne (congrArg Fin.val e)
      simp [v, pole, hne]
    · intro _
      simp only [v, pole]
      split <;> norm_num
  refine ⟨H, v, ?_, ?_, hv, ?_, ?_⟩
  · funext x
    simp [H]
  · funext x
    simp [H, hk.ne']
  · intro t ht x hx j i
    rw [hH t ht x hx]
    constructor
    · intro hi
      rw [(hx j i).1 hi, (hv j i).1 hi]
      ring
    · intro hi
      exact add_nonneg (mul_nonneg (sub_nonneg.mpr (hr t ht).2) ((hx j i).2 hi))
        (mul_nonneg (hr t ht).1 ((hv j i).2 hi))
  · intro t ht a b hta hat htb hbt x y hx hy
    have haK : a ≤ K := hat.trans (Nat.succ_le_of_lt ht)
    have hbK : b ≤ K := hbt.trans (Nat.succ_le_of_lt ht)
    have hab : |r a - r b| ≤ 1 / (K : ℝ) := by
      dsimp only [r]
      rw [← sub_div, abs_div, abs_of_pos hk']
      apply (div_le_div_iff_of_pos_right hk').mpr
      have ha₁ : (t : ℝ) ≤ a := by exact_mod_cast hta
      have ha₂ : (a : ℝ) ≤ (t : ℝ) + 1 := by exact_mod_cast hat
      have hb₁ : (t : ℝ) ≤ b := by exact_mod_cast htb
      have hb₂ : (b : ℝ) ≤ (t : ℝ) + 1 := by exact_mod_cast hbt
      exact abs_le.mpr ⟨by linarith, by linarith⟩
    have hnonneg : 0 ≤ dist x y + 2 / (K : ℝ) := by positivity
    apply (dist_pi_le_iff hnonneg).mpr
    intro j
    rw [Subtype.dist_eq]
    apply (dist_pi_le_iff hnonneg).mpr
    intro i
    have hxy : |(x j).val i - (y j).val i| ≤ dist x y := by
      have hf : dist (x j) (y j) ≤ dist x y :=
        (dist_pi_le_iff dist_nonneg).mp le_rfl j
      exact (Real.dist_eq _ _ ▸
        (dist_pi_le_iff dist_nonneg).mp (le_rfl : dist (x j).val (y j).val ≤ _) i).trans hf
    have hvy : |(v j).val i - (y j).val i| ≤ 2 :=
      (abs_sub _ _).trans (by linarith [abs_sphere_apply_le_one (v j) i,
        abs_sphere_apply_le_one (y j) i])
    rw [Real.dist_eq, hH a haK x hx, hH b hbK y hy]
    rw [show (1 - r a) * (x j).val i + r a * (v j).val i -
        ((1 - r b) * (y j).val i + r b * (v j).val i) =
        (1 - r a) * ((x j).val i - (y j).val i) +
          (r a - r b) * ((v j).val i - (y j).val i) by ring]
    calc
      _ ≤ |(1 - r a) * ((x j).val i - (y j).val i)| +
          |(r a - r b) * ((v j).val i - (y j).val i)| := abs_add_le _ _
      _ = (1 - r a) * |(x j).val i - (y j).val i| +
          |r a - r b| * |(v j).val i - (y j).val i| := by
        rw [abs_mul, abs_mul, abs_of_nonneg (sub_nonneg.mpr (hr a haK).2)]
      _ ≤ dist x y + (1 / (K : ℝ)) * 2 := by
        apply add_le_add
        · exact (mul_le_of_le_one_left (abs_nonneg _) (by linarith [(hr a haK).1])).trans hxy
        · exact mul_le_mul hab hvy (abs_nonneg _) (by positivity)
      _ = dist x y + 2 / (K : ℝ) := by ring

end TopologyByExample.OpenProblems.Solutions.CantorOrbit

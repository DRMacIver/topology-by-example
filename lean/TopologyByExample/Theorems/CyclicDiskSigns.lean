/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CyclicDiskBounds
import all TopologyByExample.Theorems.CyclicDiskBounds
import all TopologyByExample.Theorems.CyclicDiskTensor
import all TopologyByExample.Theorems.CyclicDisk

/-!
# Signed permutations of disk factors

The sign is the parity of inversions among the edge coordinates. Changing
the parity in a single position changes this sign by the two Koszul signs
of that position, before and after the permutation. This proves compatibility
both with composition and with the cellular boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Function

namespace TopologyByExample.CWComplexes.CyclicChains.Disk

open Cell

variable {G I H : Type*} [Group G] [MulAction G I] [CommGroup H]

/-- Rotation labels for a group action permuting the factors. -/
structure Rotation (G I H : Type*) [Group G] [MulAction G I] [CommGroup H] where
  /-- The multiplier in the factor moving from `i` to `g • i`. -/
  val : G → I → H
  /-- The identity does not rotate any factor. -/
  one : ∀ i, val 1 i = 1
  /-- Successive rotations multiply. -/
  mul : ∀ g h i, val (g * h) i = val g (h • i) * val h i

namespace Rotation

variable (r : Rotation G I H)

/-- Permute the coordinates and rotate the polygons. -/
def act (g : G) (x : I → Cell H) (i : I) : Cell H :=
  rotate (r.val g (g⁻¹ • i)) (x (g⁻¹ • i))

/-- Read the rotated cell at the image of its index. -/
theorem act_smul (g : G) (x : I → Cell H) (i : I) :
    r.act g x (g • i) = rotate (r.val g i) (x i) := by
  simp [act]

/-- Multiplication acts by composition on tuples. -/
theorem act_mul (g h : G) (x : I → Cell H) :
    r.act (g * h) x = r.act g (r.act h x) := by
  funext i
  simp [act, mul_smul, r.mul, rotate_mul]

/-- The identity fixes every tuple. -/
theorem act_one (x : I → Cell H) : r.act 1 x = x := by
  funext i
  simp [act, r.one, rotate_one]

variable [Fintype I] [LinearOrder I]

omit [Fintype I] in
/-- Updating one factor before the action updates its image by the rotated cell. -/
theorem act_update (g : G) (x : I → Cell H) (i : I) (b : Cell H) :
    r.act g (update x i b) = update (r.act g x) (g • i) (rotate (r.val g i) b) := by
  ext j
  obtain ⟨k, rfl⟩ := (MulAction.toPerm g).surjective j
  change r.act g (update x i b) (g • k) =
    update (r.act g x) (g • i) (rotate (r.val g i) b) (g • k)
  by_cases he : k = i
  · subst k; rw [act_smul, update_self, update_self]
  rw [act_smul, update_of_ne he,
    update_of_ne (show g • k ≠ g • i from (MulAction.toPerm g).injective.ne he), act_smul]

omit [LinearOrder I] in
/-- The action preserves total degree. -/
theorem grade_act (g : G) (x : I → Cell H) : grade (r.act g x) = grade x := by
  unfold grade
  rw [← Equiv.sum_comp (MulAction.toPerm g) (fun i ↦ deg (r.act g x i))]
  exact Finset.sum_congr rfl fun i _ ↦ by
    change deg (r.act g x (g • i)) = _
    rw [act_smul, deg_rotate]

end Rotation

variable [Fintype I] [LinearOrder I]

private def factor (g : G) (x : I → Cell H) (i j : I) : ℤ :=
  if i < j ∧ g • j < g • i then parity (x j) else 1

private def pairSign (g : G) (x : I → Cell H) (i j : I) : ℤ :=
  if deg (x i) = 1 then factor g x i j else 1

/-- Product of signs from inversions among the edge coordinates. -/
def koszul (g : G) (x : I → Cell H) : ℤ := ∏ i, ∏ j, pairSign g x i j

omit [CommGroup H] in
/-- Fixing every edge index gives positive sign. -/
theorem koszul_fixed (g : G) (x : I → Cell H)
    (h : ∀ i, deg (x i) = 1 → g • i = i) : koszul g x = 1 := by
  refine Finset.prod_eq_one fun i _ ↦ Finset.prod_eq_one fun j _ ↦ ?_
  by_cases hi : deg (x i) = 1
  · by_cases hj : deg (x j) = 1
    · have he : ¬ (i < j ∧ g • j < g • i) := by
        rw [h i hi, h j hj]
        exact fun hs ↦ hs.1.not_gt hs.2
      simp [pairSign, factor, he]
    have he : parity (x j) = 1 := by cases h : x j <;> simp [h, deg, parity] at hj ⊢
    simp [pairSign, factor, he]
  simp [pairSign, hi]

omit [Fintype I] [CommGroup H] in
private theorem pair_update (g : G) (x : I → Cell H) (k i j : I)
    (b : Cell H) (hb : parity b = -parity (x k)) :
    pairSign g (update x k b) i j =
      pairSign g x i j * (if i = k then factor g x k j else 1) *
        (if j = k then (if i < k ∧ g • k < g • i then parity (x i) else 1) else 1) := by
  by_cases hi : i = k
  · subst i
    by_cases hj : j = k
    · subst j; simp [pairSign, factor]
    have hf : deg b = 1 ↔ deg (x k) ≠ 1 := by
      cases hx : x k <;> cases b <;> simp [hx, parity, deg] at hb ⊢
    by_cases hd : deg (x k) = 1 <;> by_cases ht : k < j ∧ g • j < g • k <;>
      simp [pairSign, factor, hj, ht, hf, hd, parity_sq]
  by_cases hj : j = k
  · subst j
    have hp : parity (x i) = if deg (x i) = 1 then -1 else 1 := by
      cases x i <;> simp [parity, deg]
    by_cases hd : deg (x i) = 1 <;> by_cases ht : i < k ∧ g • k < g • i <;>
      simp [pairSign, factor, hi, ht, hp, hb, hd]
  simp [pairSign, factor, hi, hj]

variable (r : Rotation G I H)

private theorem before_after (g : G) (x : I → Cell H) (k : I) :
    (∏ j, factor g x k j) *
      (∏ i, if i < k ∧ g • k < g • i then parity (x i) else 1) =
        sign k x * sign (g • k) (r.act g x) := by
  unfold sign
  rw [← Equiv.prod_comp (MulAction.toPerm g)
    (fun j ↦ if j < g • k then parity (r.act g x j) else 1), ← Finset.prod_mul_distrib,
    ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun j _ ↦ ?_
  change _ = _ * (if g • j < g • k then parity (r.act g x (g • j)) else 1)
  have hp : parity (r.act g x (g • j)) = parity (x j) := by
    rw [r.act_smul, parity, parity, deg_rotate]
  rw [hp]
  rcases lt_trichotomy j k with hj | rfl | hj
  · have hn : g • j ≠ g • k := (MulAction.toPerm g).injective.ne hj.ne
    rcases lt_or_gt_of_ne hn with h | h <;> simp [factor, hj, hj.not_gt, h, h.not_gt, parity_sq]
  · simp [factor]
  simp [factor, hj, hj.not_gt]

/-- A parity change contributes one coordinate sign before and one after permutation. -/
theorem koszul_update (g : G) (x : I → Cell H) (k : I) (b : Cell H)
    (hb : parity b = -parity (x k)) :
    koszul g (update x k b) = koszul g x * (sign k x * sign (g • k) (r.act g x)) := by
  rw [← before_after r]
  simp only [koszul, pair_update g x k _ _ b hb, Finset.prod_mul_distrib,
    Finset.prod_ite_eq', Finset.mem_univ, ↓reduceIte]
  rw [Finset.prod_comm (f := fun i j ↦ if i = k then factor g x k j else 1)]
  simp [mul_assoc]

namespace Rotation

/-- The signs of successive permutations multiply. -/
theorem koszul_mul (g h : G) (x : I → Cell H) :
    koszul (g * h) x = koszul g (r.act h x) * koszul h x := by
  suffices aux : ∀ (s : Finset I) (x : I → Cell H), (∀ i, deg (x i) = 1 → i ∈ s) →
      koszul (g * h) x = koszul g (r.act h x) * koszul h x from
    aux Finset.univ x (fun _ _ ↦ Finset.mem_univ _)
  intro s
  induction s using Finset.induction_on with
  | empty =>
    intro y hy
    have he (i : I) (hi : deg (y i) = 1) : False := Finset.notMem_empty _ (hy i hi)
    rw [koszul_fixed _ _ (fun i hi ↦ (he i hi).elim), koszul_fixed _ _ ?_,
      koszul_fixed _ _ (fun i hi ↦ (he i hi).elim), one_mul]
    intro i hi
    exact (he _ (by simpa [act] using hi : deg (y (h⁻¹ • i)) = 1)).elim
  | @insert i s hi ih =>
    intro y hy
    by_cases hd : deg (y i) = 1
    · let z := update y i (vertex 1)
      have hz (j : I) (hj : deg (z j) = 1) : j ∈ s := by
        by_cases he : j = i
        · subst j; simp [z, deg] at hj
        exact (Finset.mem_insert.mp (hy j (by simpa [z, he] using hj))).resolve_left he
      have hf : parity (y i) = -parity (z i) := by rw [parity, hd]; simp [z, parity, deg]
      have hr : parity (rotate (r.val h i) (y i)) = -parity (r.act h z (h • i)) := by
        rw [act_smul, parity, parity, deg_rotate, deg_rotate]
        exact hf
      have he := ih z hz
      have heq : y = update z i (y i) := by simp [z, update_eq_self]
      rw [heq, koszul_update r _ _ _ _ hf, act_update r h z i (y i), koszul_update r _ _ _ _ hr,
        koszul_update r _ _ _ _ hf, he, mul_smul, act_mul]
      generalize hsign : sign (h • i) (r.act h z) = t
      have ht : t * t = 1 := hsign ▸ sign_sq (h • i) (r.act h z)
      linear_combination -koszul g (r.act h z) * koszul h z * sign i z *
        sign (g • h • i) (r.act g (r.act h z)) * ht
    exact ih y fun j hj ↦
      (Finset.mem_insert.mp (hy j hj)).resolve_left fun e ↦ hd (e ▸ hj)

/-- Signed action on integral chains. -/
def action (g : G) : Module.End ℤ (Vec (I → Cell H)) :=
  lin fun x ↦ koszul g x • η (r.act g x)

/-- The signed action on a basis vector. -/
@[simp] theorem action_η (g : G) (x : I → Cell H) :
    r.action g (η x) = koszul g x • η (r.act g x) := lin_η _ _

/-- The signed operators compose according to the group multiplication. -/
theorem action_mul (g h : G) (z : Vec (I → Cell H)) :
    r.action (g * h) z = r.action g (r.action h z) := by
  induction z using vec_induction with
  | zero => simp
  | add _ _ hx hy => simp only [map_add, hx, hy]
  | smul _ _ hx => simp only [map_smul, hx]
  | single x =>
    rw [action_η, action_η r h, map_smul, action_η, smul_smul, r.act_mul, r.koszul_mul,
      mul_comm]

/-- The identity acts trivially on chains. -/
theorem action_one (z : Vec (I → Cell H)) : r.action 1 z = z := by
  induction z using vec_induction with
  | zero => simp
  | add _ _ hx hy => simp only [map_add, hx, hy]
  | smul _ _ hx => simp only [map_smul, hx]
  | single x =>
    rw [action_η, koszul_fixed 1 _ (fun i _ ↦ one_smul _ _), r.act_one, one_smul]

/-- The signed action preserves the count in every degree. -/
theorem count_action (n : ℕ) (g : G) (z : Vec (I → Cell H)) :
    count n (r.action g z) = count n z := by
  induction z using vec_induction with
  | zero => simp
  | add _ _ hx hy => simp only [map_add, hx, hy]
  | smul _ _ hx => simp only [map_smul, hx]
  | single x =>
    have he : (∀ i, deg (r.act g x i) ≠ 1) ↔ ∀ i, deg (x i) ≠ 1 := by
      constructor
      · intro h i; simpa [act_smul] using h (g • i)
      intro h i; simpa [act] using h (g⁻¹ • i)
    rw [action_η, map_smul, count_η, count_η, weight, weight, grade_act]
    simp only [he]
    by_cases h : ∀ i, deg (x i) ≠ 1
    · rw [koszul_fixed _ _ (fun i hi ↦ (h i hi).elim), one_smul]
    simp [h]

/-- The action preserves homogeneous chains in the whole product. -/
theorem action_mem {a : I → H} {n : ℕ} {z : Vec (I → Cell H)}
    (g : G) (hz : z ∈ part a Finset.univ n) :
    r.action g z ∈ part a Finset.univ n := by
  refine map_supp _ hz fun x hx ↦ ?_
  rw [action_η]
  exact Submodule.smul_mem _ _ (η_mem ⟨(grade_act _ _ _).trans hx.1, fun i hi ↦
    (hi (Finset.mem_univ i)).elim⟩)

private theorem action_put (g : G) (x : I → Cell H) (i : I) {v : Vec (Cell H)}
    (hv : v ∈ supp (fun b ↦ parity b = -parity (x i))) :
    sign i x • r.action g (put x i v) =
      koszul g x • sign (g • i) (r.act g x) •
        put (r.act g x) (g • i) (project (rotate (r.val g i)) v) := by
  refine supp_induction (Q := fun v ↦ sign i x • r.action g (put x i v) =
    koszul g x • sign (g • i) (r.act g x) •
      put (r.act g x) (g • i) (project (rotate (r.val g i)) v)) hv ?_ ?_ ?_ ?_
  · simp
  · intro _ _ hu hw; simp only [map_add, smul_add, hu, hw]
  · intro m _ hu
    rw [map_smul, map_smul, map_smul, map_smul, smul_comm (sign i x) m,
      smul_comm (sign (g • i) (r.act g x)) m, smul_comm (koszul g x) m, hu]
  intro b hb
  rw [put_η, action_η, koszul_update r _ _ _ _ hb, act_update, project_η, put_η,
    smul_smul, smul_smul]
  congr 1
  calc
    _ = (sign i x * sign i x) * (koszul g x * sign (g • i) (r.act g x)) := by ring
    _ = _ := by rw [sign_sq, one_mul]

/-- The signed action commutes with the tensor boundary. -/
theorem action_boundary [Fintype H] (t : H) (g : G) (z : Vec (I → Cell H)) :
    r.action g (boundary t z) = boundary t (r.action g z) := by
  induction z using vec_induction with
  | zero => simp
  | add _ _ hx hy => simp only [map_add, hx, hy]
  | smul _ _ hx => simp only [map_smul, hx]
  | single x =>
    rw [boundary, LinearMap.sum_apply, map_sum, LinearMap.sum_apply,
      ← Equiv.sum_comp (MulAction.toPerm g) (fun j ↦ op j (bd t) (r.action g (η x)))]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    change r.action g (op i (bd t) (η x)) = op (g • i) (bd t) (r.action g (η x))
    rw [op_η, map_smul, action_put _ _ _ _ (bd_odd _ _), action_η, map_smul, op_η,
      act_smul, bd_rotate]

end Rotation

end TopologyByExample.CWComplexes.CyclicChains.Disk

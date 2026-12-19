/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CyclicDisk
import all TopologyByExample.Theorems.CyclicDisk

/-!
# The tensor boundary on a product of cyclic disks

Insert a chain operation in a single coordinate. For odd operations the
sign from the preceding coordinates gives anticommutation in distinct
coordinates. This proves that the total boundary squares to zero and
that a contraction on any one factor lifts to a chain homotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Function

namespace TopologyByExample.CWComplexes.CyclicChains.Disk

variable {I H : Type*} [Fintype I] [LinearOrder I]

/-- Integral sign from the degree of one cell. -/
def parity (a : Cell H) : ℤ := (-1) ^ deg a

/-- The parity sign is its own inverse. -/
theorem parity_sq (a : Cell H) : parity a * parity a = 1 := by
  cases a <;> norm_num [parity, deg]

/-- Koszul sign for an odd operation on coordinate `i`. -/
def sign (i : I) (x : I → Cell H) : ℤ :=
  ∏ j, if j < i then parity (x j) else 1

/-- The sign of an odd operation is its own inverse. -/
theorem sign_sq (i : I) (x : I → Cell H) : sign i x * sign i x = 1 := by
  unfold sign
  rw [← Finset.prod_mul_distrib]
  exact Finset.prod_eq_one fun j _ ↦ by split <;> simp [parity_sq]

/-- A parity change reverses the sign exactly at later coordinates. -/
theorem sign_update (i j : I) (x : I → Cell H) (b : Cell H)
    (hb : parity b = -parity (x j)) :
    sign i (update x j b) = (if j < i then -1 else 1) * sign i x := by
  have he : (if j < i then (-1 : ℤ) else 1) =
      ∏ k, if k = j then (if j < i then -1 else 1) else 1 := by simp
  unfold sign
  rw [he, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun k _ ↦ ?_
  by_cases hk : k = j
  · subst k
    by_cases hl : j < i <;> simp [hb, hl]
  simp [hk]

/-- The sign at a coordinate is independent of the cell there. -/
theorem sign_same (i : I) (x : I → Cell H) (b : Cell H) :
    sign i (update x i b) = sign i x := by
  refine Finset.prod_congr rfl fun j _ ↦ ?_
  by_cases hj : j = i
  · subst j; simp
  simp [hj]

/-- An operation supported in the opposite parity. -/
def OddOp (f : Module.End ℤ (Vec (Cell H))) : Prop :=
  ∀ c, f (η c) ∈ supp (fun b ↦ parity b = -parity c)

omit [Fintype I] in
/-- Insert one varying coordinate into a fixed tuple. -/
def put (x : I → Cell H) (i : I) : Vec (Cell H) →ₗ[ℤ] Vec (I → Cell H) :=
  project (update x i)

omit [Fintype I] in
/-- Inserting a basis vector gives the updated tuple. -/
@[simp] theorem put_η (x : I → Cell H) (i : I) (b : Cell H) :
    put x i (η b) = η (update x i b) := project_η _ _

/-- A signed operation applied to one coordinate. -/
def op (i : I) (f : Module.End ℤ (Vec (Cell H))) : Module.End ℤ (Vec (I → Cell H)) :=
  lin fun x ↦ sign i x • put x i (f (η (x i)))

/-- Evaluate the signed operation on a basis tuple. -/
@[simp] theorem op_η (i : I) (f : Module.End ℤ (Vec (Cell H))) (x : I → Cell H) :
    op i f (η x) = sign i x • put x i (f (η (x i))) := lin_η _ _

private theorem op_same (i : I) (f : Module.End ℤ (Vec (Cell H))) (x : I → Cell H)
    (z : Vec (Cell H)) : op i f (put x i z) = sign i x • put x i (f z) := by
  induction z using vec_induction with
  | zero => simp
  | add _ _ hx hy => simp only [map_add, hx, hy, smul_add]
  | smul r _ hx => simp only [map_smul, hx, smul_comm r (sign i x)]
  | single b =>
    rw [put_η, op_η, sign_same, update_self]
    have he : put (update x i b) i = put x i := by
      unfold put
      congr 1
      exact funext fun _ ↦ update_idem _ _ _
    rw [he]

/-- The signs cancel for two successive operations at the same coordinate. -/
theorem op_op_same (i : I) (f k : Module.End ℤ (Vec (Cell H))) (x : I → Cell H) :
    op i f (op i k (η x)) = put x i (f (k (η (x i)))) := by
  rw [op_η, map_smul, op_same, smul_smul, sign_sq, one_smul]

omit [Fintype I] in
private theorem put_swap (x : I → Cell H) {i j : I} (hij : i ≠ j)
    (v w : Vec (Cell H)) :
    lin (fun b ↦ put (update x j b) i v) w =
      lin (fun a ↦ put (update x i a) j w) v := by
  induction v using vec_induction with
  | zero => simp [lin, Finsupp.sum]
  | add _ _ hx hy =>
    rw [map_add, ← hx, ← hy]
    clear hx hy
    induction w using vec_induction with
    | zero => simp
    | add _ _ hu ht => rw [map_add, hu, ht, map_add, map_add, add_add_add_comm]
    | smul _ _ hu => rw [map_smul, hu, smul_add, map_smul, map_smul]
    | single _ => simp
  | smul _ _ hx =>
    rw [map_smul, ← hx]
    clear hx
    induction w using vec_induction with
    | zero => simp
    | add _ _ hu ht => simp only [map_add, hu, ht, smul_add]
    | smul _ _ hu => rw [map_smul, hu, map_smul, smul_comm]
    | single _ => simp
  | single b =>
    rw [lin_η]
    induction w using vec_induction with
    | zero => simp
    | add _ _ hu ht => simp only [map_add, hu, ht]
    | smul _ _ hu => simp only [map_smul, hu]
    | single a => simp [update_comm hij]

private theorem op_put {i j : I} (hij : i ≠ j)
    (f : Module.End ℤ (Vec (Cell H))) (x : I → Cell H)
    (w : Vec (Cell H)) (hw : w ∈ supp (fun b ↦ parity b = -parity (x j))) :
    op i f (put x j w) = ((if j < i then -1 else 1) * sign i x) •
      lin (fun b ↦ put (update x j b) i (f (η (x i)))) w := by
  refine supp_induction (Q := fun z ↦ op i f (put x j z) = _ •
    lin (fun b ↦ put (update x j b) i (f (η (x i)))) z) hw ?_ ?_ ?_ ?_
  · simp
  · intro a b ha hb; simp only [map_add, ha, hb, smul_add]
  · intro r a ha; simp only [map_smul, ha]; rw [smul_comm]
  · intro b hb; rw [put_η, op_η, sign_update i j x b hb, update_of_ne hij, lin_η]

/-- Signed odd operations in distinct coordinates anticommute. -/
theorem op_anti {i j : I} (hij : i ≠ j) {f k : Module.End ℤ (Vec (Cell H))}
    (hf : OddOp f) (hk : OddOp k) (z : Vec (I → Cell H)) :
    op i f (op j k z) + op j k (op i f z) = 0 := by
  induction z using vec_induction with
  | zero => simp
  | add _ _ ha hb => simp only [map_add]; rw [add_add_add_comm, ha, hb, zero_add]
  | smul r _ ha => simp only [map_smul, ← smul_add, ha, smul_zero]
  | single x =>
    rw [op_η j, op_η i f x, map_smul, map_smul, op_put hij _ _ _ (hk _),
      op_put hij.symm _ _ _ (hf _), put_swap x hij, smul_smul, smul_smul, ← add_smul]
    rcases hij.lt_or_gt with h | h
    · simp [h, h.not_gt, mul_comm]
    simp [h, h.not_gt, mul_comm]

variable [CommGroup H] [Fintype H]

/-- The boundary changes parity. -/
theorem bd_odd (g : H) : OddOp (bd g) := by
  intro c
  refine Finsupp.supported_mono (R := ℤ) (s := {b | deg b + 1 = deg c}) ?_ (bd_deg g c)
  intro b hb
  change parity b = -parity c
  change deg b + 1 = deg c at hb
  simp [parity, ← hb, pow_succ]

/-- The contraction changes parity. -/
theorem hom_odd (g a : H) : OddOp (hom g a) := by
  intro c
  refine Finsupp.supported_mono (R := ℤ) (s := {b | deg b = deg c + 1}) ?_ (hom_deg g a c)
  intro b hb
  change parity b = -parity c
  change deg b = deg c + 1 at hb
  simp [parity, hb, pow_succ]

/-- Total tensor boundary. -/
def boundary (g : H) : Module.End ℤ (Vec (I → Cell H)) := ∑ i, op i (bd g)

/-- The tensor boundary squares to zero. -/
theorem boundary_boundary (g : H) (z : Vec (I → Cell H)) :
    boundary g (boundary g z) = 0 := by
  have h (i j : I) : op i (bd g) (op j (bd g) z) + op j (bd g) (op i (bd g) z) = 0 := by
    rcases eq_or_ne i j with rfl | hij
    · have he : op i (bd g) (op i (bd g) z) = 0 := by
        induction z using vec_induction with
        | zero => simp
        | add _ _ hx hy => simp only [map_add, hx, hy, add_zero]
        | smul _ _ hx => simp only [map_smul, hx, smul_zero]
        | single x => rw [op_op_same, bd_bd, map_zero]
      rw [he, zero_add]
    exact op_anti hij (bd_odd g) (bd_odd g) z
  have hsum := Finset.sum_congr (s₁ := Finset.univ) rfl fun i _ ↦
    Finset.sum_congr (s₁ := Finset.univ) rfl fun j _ ↦ h i j
  simp only [Finset.sum_add_distrib, Finset.sum_const_zero] at hsum
  rw [Finset.sum_comm (f := fun i j ↦ op i (bd g) (op j (bd g) z))] at hsum
  apply nsmul_right_injective (show (2 : ℕ) ≠ 0 by decide)
  simpa only [boundary, LinearMap.sum_apply, map_sum, two_smul, add_zero] using hsum

/-- Collapse a single factor to its prescribed vertex. -/
def collapse (i : I) (a : H) : Module.End ℤ (Vec (I → Cell H)) :=
  lin fun x ↦ put x i (reset a (η (x i)))

/-- Homotopy to the collapse on one coordinate. -/
theorem contraction {g : H} (hg : ∀ t : H, t ∈ Submonoid.powers g)
    (a : H) (i : I) (z : Vec (I → Cell H)) :
    boundary g (op i (hom g a) z) + op i (hom g a) (boundary g z) =
      z - collapse i a z := by
  have he (j : I) (_ : j ∈ Finset.univ) (hj : j ≠ i) :
      op j (bd g) (op i (hom g a) z) + op i (hom g a) (op j (bd g) z) = 0 :=
    op_anti hj (bd_odd g) (hom_odd g a) z
  simp only [boundary, LinearMap.sum_apply, map_sum, ← Finset.sum_add_distrib]
  rw [Finset.sum_eq_single i he (by simp)]
  clear he
  induction z using vec_induction with
  | zero => simp
  | add _ _ hx hy =>
    simp only [map_add]
    rw [add_add_add_comm, hx, hy]
    abel
  | smul _ _ hx => simp only [map_smul, ← smul_add, hx, smul_sub]
  | single x =>
    rw [op_op_same, op_op_same, ← map_add, contract hg, map_sub, put_η, update_eq_self,
      collapse, lin_η]

end TopologyByExample.CWComplexes.CyclicChains.Disk

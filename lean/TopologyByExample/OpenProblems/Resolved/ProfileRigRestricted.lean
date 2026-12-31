/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileRigRows
import Mathlib.Tactic

/-!
# Restricted products and their pairing

Along the tail the vectors lie in the diagonal and the acting elements
belong to the kernel. The sum of the local forms therefore has only
finitely many nonzero terms.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Rigidity

@[expose] public noncomputable section


namespace Family

variable (F : Family)

/-- Restricted product of vectors along the diagonals. -/
def L : AddSubgroup (∀ i, Row (F.X i)) where
  carrier := {v | ∀ᶠ i in atTop, (v i).1 = (v i).2}
  zero_mem' := Eventually.of_forall (fun _ ↦ rfl)
  add_mem' := by
    intro a b ha hb
    filter_upwards [ha, hb] with i hi hi'
    exact congrArg₂ (· + ·) hi hi'
  neg_mem' := by
    intro a ha
    filter_upwards [ha] with i hi
    exact congrArg Neg.neg hi

/-- Restricted product of acting groups along the kernels. -/
def D : Subgroup F.P where
  carrier := {h | ∀ᶠ i in atTop, h i ∈ F.K i}
  one_mem' := Eventually.of_forall fun i ↦ (F.K i).one_mem
  mul_mem' := by
    intro a b ha hb
    filter_upwards [ha, hb] with i hi hi'
    exact (F.K i).mul_mem hi hi'
  inv_mem' := by
    intro a ha
    filter_upwards [ha] with i hi
    exact (F.K i).inv_mem hi

variable {F}

/-- The coordinate action. -/
def actRow (a : F.D) (u : F.L) : F.L := by
  refine ⟨fun i ↦ move (a.val i) (u.val i), ?_⟩
  have ha : ∀ᶠ i in atTop, a.val i ∈ F.K i := a.property
  have hu : ∀ᶠ i in atTop, (u.val i).1 = (u.val i).2 := u.property
  change ∀ᶠ i in atTop, (move _ _).1 = (move _ _).2
  filter_upwards [ha, hu] with i hi hi'
  rwa [move_eq hi]

@[simp] theorem actRow_val (a : F.D) (u : F.L) (i : ℕ) :
    (actRow a u).val i = move (a.val i) (u.val i) := rfl

@[simp] theorem actRow_zero (a : F.D) : actRow a 0 = 0 :=
  Subtype.ext (funext fun _ ↦ move_zero _)

@[simp] theorem actRow_one (u : F.L) : actRow 1 u = u :=
  Subtype.ext (funext fun _ ↦ move_one (H := F.H _) _)

theorem actRow_mul (a b : F.D) (u : F.L) :
    actRow (a * b) u = actRow a (actRow b u) :=
  Subtype.ext (funext fun _ ↦ move_mul _ _ _)

theorem actRow_add (a : F.D) (u v : F.L) :
    actRow a (u + v) = actRow a u + actRow a v :=
  Subtype.ext (funext fun _ ↦ move_add _ _ _)

@[simp] theorem actRow_inv (a : F.D) (u : F.L) : actRow a⁻¹ (actRow a u) = u := by
  rw [← actRow_mul, inv_mul_cancel, actRow_one]

@[simp] theorem actRow_cancel (a : F.D) (u : F.L) : actRow a (actRow a⁻¹ u) = u := by
  rw [← actRow_mul, mul_inv_cancel, actRow_one]

theorem actRow_fix {a : F.D} (h : ∀ i, a.val i ∈ F.K i) (v : F.L) : actRow a v = v :=
  Subtype.ext (funext fun i ↦ move_eq (h i) _)

/-- Sum of the forms. -/
def pair (u v : F.L) : ZMod 2 := ∑ᶠ i, form (u.val i) (v.val i)

private theorem support_pair (u v : F.L) :
    HasFiniteSupport (fun i ↦ form (u.val i) (v.val i)) := by
  have hu : ∀ᶠ i in atTop, (u.val i).1 = (u.val i).2 := u.property
  have hv : ∀ᶠ i in atTop, (v.val i).1 = (v.val i).2 := v.property
  obtain ⟨n, hn⟩ := eventually_atTop.mp (hu.and hv)
  exact (finite_lt_nat n).subset fun i hi ↦ not_le.mp fun h ↦ hi
    (form_diag (hn i h).1 (hn i h).2)

@[simp] theorem pair_zero (u : F.L) : pair u 0 = 0 := by simp [pair]

@[simp] theorem zero_pair (u : F.L) : pair 0 u = 0 := by simp [pair]

theorem pair_add (u v w : F.L) : pair u (v + w) = pair u v + pair u w := by
  simp only [pair, AddSubgroup.coe_add, Pi.add_apply, form_add]
  exact finsum_add_distrib (support_pair u v) (support_pair u w)

theorem add_pair (u v w : F.L) : pair (u + v) w = pair u w + pair v w := by
  simp only [pair, AddSubgroup.coe_add, Pi.add_apply, add_form]
  exact finsum_add_distrib (support_pair u w) (support_pair v w)

@[simp] theorem neg_pair (u v : F.L) : pair (-u) v = -pair u v :=
  eq_neg_of_add_eq_zero_left (by rw [← add_pair, neg_add_cancel, zero_pair])

@[simp] theorem pair_actRow (a : F.D) (u v : F.L) :
    pair (actRow a u) (actRow a v) = pair u v := by simp [pair]

theorem pair_vanish {u v : F.L} (h : ∀ i, form (u.val i) (v.val i) = 0) :
    pair u v = 0 := by simp [pair, h]

theorem pair_diag {u v : F.L} (hu : ∀ i, (u.val i).1 = (u.val i).2)
    (hv : ∀ i, (v.val i).1 = (v.val i).2) : pair u v = 0 :=
  pair_vanish fun i ↦ form_diag (hu i) (hv i)

/-- Embed a group element in a single column. -/
def axis (i : ℕ) (a : F.H i) : F.D := by
  refine ⟨Pi.mulSingle i a, ?_⟩
  change ∀ᶠ j in atTop, Pi.mulSingle i a j ∈ F.K j
  filter_upwards [eventually_gt_atTop i] with j hj
  rw [Pi.mulSingle_eq_of_ne hj.ne']
  exact (F.K j).one_mem

@[simp] theorem axis_eq (i : ℕ) (a : F.H i) : (axis (F := F) i a).val i = a :=
  Pi.mulSingle_eq_same _ _

@[simp] theorem axis_ne {i j : ℕ} (h : j ≠ i) (a : F.H i) : (axis (F := F) i a).val j = 1 :=
  Pi.mulSingle_eq_of_ne h _

end Family

end

end TopologyByExample.OpenProblems.Resolved.Rigidity

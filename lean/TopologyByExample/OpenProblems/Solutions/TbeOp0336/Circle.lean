/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0502.Crooked
public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import Mathlib.Analysis.Normed.Group.AddCircle

/-!
# An even-degree bonding map and its natural extension

For Heath's example we use the real scalar perturbation from TbeOp0502 before
folding. On a circle of length two it has degree two. On the same domain it
also gives a lift to the double cover of that circle.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open TreeLike SequentialInverseLimit TbeOp0502

scoped instance twoPos : Fact (0 < (2 : ℝ)) := ⟨by norm_num⟩
scoped instance fourPos : Fact (0 < (4 : ℝ)) := ⟨by norm_num⟩

/-- Circle of length two. -/
abbrev Circ := AddCircle (2 : ℝ)

/-- Its double cover. -/
abbrev Doub := AddCircle (4 : ℝ)

/-- Quotient modulo two. -/
abbrev p (t : ℝ) : Circ := t

/-- Quotient modulo four. -/
abbrev q (t : ℝ) : Doub := t

theorem cp : Continuous p := AddCircle.continuous_mk' _
theorem cq : Continuous q := AddCircle.continuous_mk' _

theorem addTwo (t : ℝ) : p (t + 2) = p t := AddCircle.coe_add_period _ _
theorem addFour (t : ℝ) : q (t + 4) = q t := AddCircle.coe_add_period _ _

theorem two_gap {a b : ℝ} (he : p a = p b) (h : |a - b| < 2) : a = b := by
  have hh : p (a - b) = 0 := by rw [p, AddCircle.coe_sub, sub_eq_zero]; exact he
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff _).mp hh
  rw [zsmul_eq_mul] at hn
  rw [← hn, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at h
  have lt : |(n : ℝ)| < 1 := by linarith
  have z : n = 0 := by
    have : |n| < 1 := by exact_mod_cast lt
    rw [abs_lt] at this
    omega
  rw [z] at hn
  simpa [eq_comm, sub_eq_zero] using hn

variable (v : Scalar)

theorem step (t : ℝ) : v.u (t + 2) = v.u t + 4 := by
  have h := v.period 1 t
  norm_num at h
  rwa [add_comm, add_comm (v.u t)]

theorem per : Periodic (p ∘ v.u) 2 := fun t => by
  simp only [comp_apply, step, show v.u t + 4 = v.u t + 2 + 2 by ring, addTwo]

theorem per4 : Periodic (q ∘ v.u) 2 := fun t => by
  simp only [comp_apply, step, addFour]

/-- The degree-two circle map. -/
def bond : C(Circ, Circ) :=
  ⟨(per v).lift, (QuotientAddGroup.isQuotientMap_mk _).continuous_iff.mpr (cp.comp v.cont)⟩

/-- The map into the double cover induced by the same real lift. -/
def up : C(Circ, Doub) :=
  ⟨(per4 v).lift, (QuotientAddGroup.isQuotientMap_mk _).continuous_iff.mpr (cq.comp v.cont)⟩

theorem bond_p (x : ℝ) : bond v (p x) = p (v.u x) := rfl
theorem up_p (x : ℝ) : up v (p x) = q (v.u x) := rfl

theorem bond_onto : Surjective (bond v) := by
  intro x
  obtain ⟨a, ha, rfl⟩ := AddCircle.eq_coe_Ico x
  have hu : v.u 0 = 0 := by
    have ho := v.odd 0
    simp only [neg_zero] at ho
    linarith
  have hb := step v 0
  rw [zero_add, hu] at hb
  obtain ⟨t, _, ht⟩ := intermediate_value_Icc (by norm_num : (0 : ℝ) ≤ 2)
    v.cont.continuousOn (show a ∈ Icc (v.u 0) (v.u 2) from
      ⟨hu.symm ▸ ha.1, by linarith [ha.2]⟩)
  exact ⟨p t, by rw [bond_p, ht]⟩

/-- Natural extension of the circle map. -/
abbrev Sol := natExt (bond v)

/-- Its coordinate projections. -/
abbrev coord (n : ℕ) := proj (bond v) n

theorem onto (n : ℕ) : Surjective (coord v n) :=
  surjective_projection (X := fun _ => Circ) (constSys (bond v)) (fun _ => bond_onto v) n

theorem metric : IsMetricContinuum (Sol v) :=
  ⟨⟨(onto v 0).nontrivial, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩

theorem projection_cover {ι : Type} (W : ι → Set (Sol v)) (ho : ∀ i, IsOpen (W i))
    (hc : ⋃ i, W i = univ) :
    ∃ (n : ℕ) (V : ι → Set Circ), (∀ i, IsOpen (V i)) ∧ (⋃ i, V i = univ) ∧
      ∀ i, coord v n ⁻¹' V i ⊆ W i :=
  exists_projection_refinement (X := fun _ => Circ) (constSys (bond v))
    (fun _ => bond_onto v) W ho hc

theorem iter_coe (t : ℝ) (n : ℕ) :
    (bond v : Circ → Circ)^[n] (p t) = p (v.u^[n] t) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', ih, bond_p, iterate_succ_apply']

theorem iter_coord (m n : ℕ) (x : Sol v) :
    (bond v : Circ → Circ)^[n] (coord v (m + n) x) = coord v m x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [iterate_succ_apply, Nat.add_succ, coord, proj_succ]
    exact ih

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

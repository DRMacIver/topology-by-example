/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumFaces
import TopologyByExample.Spaces.CWConnectedSumParameters
import all TopologyByExample.Spaces.CWDihedralCells
import Mathlib.Tactic.DeriveFintype

/-!
# A seven-cell structure on the connected sum

Take one vertex on each end and join them by the line in the chosen
corner direction. The lower skeleta contribute cells of dimensions one,
two and three. The part of the open cylinder off this line is the open
four-cell. Distinguishing the cells by coordinates makes it possible to
check all the attaching and disjointness conditions at once.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.CWConnectedSum.Projective

open CWComplexes CWManifolds ComplexPlane

attribute [local instance] plane_t2

private inductive Cell
  | projective | vertex | loop | two | sphere | segment | interior
  deriving Fintype

private abbrev dim : Cell → ℕ
  | .projective | .vertex => 0
  | .loop | .segment => 1
  | .two => 2
  | .sphere => 3
  | .interior => 4

open Classical in
private def label (z : M) : Cell :=
  if z.val.2 = b.center then
    if z.val.1 = p.val then .projective else .two
  else if z.val.1 = a.center then
    if z.val.2.1 = euclSphereSouthPole 1 then
      if z.val.2.2 = euclSphereSouthPole 3 then .vertex else .sphere
    else .loop
  else if ∃ t, tube (corner, t) = z then .segment else .interior

open Classical in
private theorem labelA (x : A) :
    label (putA x) = if x = p then .projective else .two := by
  rw [label, ite_eq_left (show (putA x).val.2 = b.center from rfl)]
  congr 1
  exact propext Subtype.ext_iff.symm

open Classical in
private theorem labelB (y : axes 1 3) :
    label (putB y) =
      if y.val.1 = euclSphereSouthPole 1 then
        if y.val.2 = euclSphereSouthPole 3 then .vertex else .sphere
      else .loop := by
  have h : y.val ≠ b.center := fun he ↦ b.center_mem_compl (he ▸ y.property)
  rw [label, ite_eq_right (show (putB y).val.2 ≠ b.center from h),
    ite_eq_left (show (putB y).val.1 = a.center from rfl)]
  rfl

private theorem label_p : label (putA p) = .projective := by simp [labelA]

private theorem label_q : label (putB q) = .vertex := by simp [labelB, q]

private theorem label_circle {x : EuclSphere 1} (h : x ≠ euclSphereSouthPole 1) :
    label (circle x) = .loop := by
  exact (labelB ⟨(x, euclSphereSouthPole 3), Or.inr rfl⟩).trans (ite_eq_right h)

private theorem label_three {x : EuclSphere 3} (h : x ≠ euclSphereSouthPole 3) :
    label (three x) = .sphere := by
  exact (labelB ⟨(euclSphereSouthPole 1, x), Or.inl rfl⟩).trans
    ((ite_eq_left rfl).trans (ite_eq_right h))

open Classical in
private theorem label_tube (u : Boundary 4) {t : I} (h₀ : t ≠ 0) (h₁ : t ≠ 1) :
    label (tube (u, t)) = if u = corner then .segment else .interior := by
  have hx : (tube (u, t)).val.1 ≠ a.center := (ray_eq_center_iff a u t).not.mpr h₀
  have hy : (tube (u, t)).val.2 ≠ b.center := by
    apply (ray_eq_center_iff b u (unitInterval.symm t)).not.mpr
    exact fun h ↦ h₁ (unitInterval.symm_inj.mp (h.trans unitInterval.symm_one.symm))
  rw [label, ite_eq_right hy, ite_eq_right hx]
  by_cases hu : u = corner
  · subst u
    rw [ite_eq_left (show ∃ r, tube (corner, r) = tube (corner, t) from ⟨t, rfl⟩), ite_eq_left rfl]
  · have hn : ¬∃ r, tube (corner, r) = tube (u, t) := by
      rintro ⟨r, hr⟩
      exact hu (congrArg Prod.fst (tube_inj h₀ h₁ hr.symm))
    rw [ite_eq_right hn, ite_eq_right hu]

private def lowerCell := sphereCell line p

private def outerCell := sphereCell (piSphereHomeomorphEuclSphere 3) corner

private def param : (i : Cell) → (Fin (dim i) → ℝ) → M
  | .projective, _ => putA p
  | .vertex, _ => putB q
  | .loop, v => circle ((standardCell 1).param v)
  | .two, v => putA (lowerCell.param v)
  | .sphere, v => three ((standardCell 3).param v)
  | .segment, v => tube (corner, time v)
  | .interior, v => tube (tubeParam outerCell v)

private theorem param_cont (i : Cell) : ContinuousOn (param i) (closedBall 0 1) := by
  cases i
  · exact continuousOn_const
  · exact continuousOn_const
  · exact circle.continuous.comp_continuousOn (standardCell 1).cont
  · exact putA.continuous.comp_continuousOn lowerCell.cont
  · exact three.continuous.comp_continuousOn (standardCell 3).cont
  · exact (tube.continuous.comp (continuous_const.prodMk continuous_time)).continuousOn
  · exact tube.continuous.comp_continuousOn (continuousOn_tubeParam outerCell)

private theorem param_inj (i : Cell) : InjOn (param i) (ball 0 1) := by
  cases i
  · exact (Function.injective_of_subsingleton _).injOn
  · exact (Function.injective_of_subsingleton _).injOn
  · exact fun _ h _ k he ↦ (standardCell 1).bij.injOn h k (toCircle_circle.injective he)
  · exact fun _ h _ k he ↦ lowerCell.bij.injOn h k
      (Subtype.ext (congrArg (fun z : M ↦ z.val.1) he))
  · exact fun _ h _ k he ↦ (standardCell 3).bij.injOn h k (toThree_three.injective he)
  · intro v hv w hw he
    obtain ⟨h₀, h₁⟩ := time_interior hv
    exact time_inj hv hw (congrArg Prod.snd
      (tube_inj (z := (corner, time v)) (w := (corner, time w)) h₀ h₁ he))
  · intro v hv w hw he
    obtain ⟨_, h₀, h₁⟩ := tubeParam_open outerCell hv
    exact tubeParam_inj outerCell hv hw (tube_inj h₀ h₁ he)

private theorem label_param (i : Cell) (v : Fin (dim i) → ℝ) (hv : v ∈ ball 0 1) :
    label (param i v) = i := by
  cases i
  · exact label_p
  · exact label_q
  · exact label_circle ((standardCell 1).bij.mapsTo hv)
  · exact (labelA _).trans (ite_eq_right (show lowerCell.param v ≠ p from lowerCell.bij.mapsTo hv))
  · exact label_three ((standardCell 3).bij.mapsTo hv)
  · exact (label_tube corner (time_interior hv).1 (time_interior hv).2).trans (ite_eq_left rfl)
  · obtain ⟨h, h₀, h₁⟩ := tubeParam_open outerCell hv
    exact (label_tube _ h₀ h₁).trans (ite_eq_right h)

private theorem param_onto (x : M) : ∃ i v, v ∈ ball 0 1 ∧ param i v = x := by
  rcases pieces x with ⟨y, rfl⟩ | ⟨⟨⟨y, z⟩, h⟩, rfl⟩ | ⟨u, t, h₀, h₁, rfl⟩
  · by_cases h : y = p
    · subst y
      exact ⟨.projective, 0, mem_ball_self zero_lt_one, rfl⟩
    obtain ⟨v, hv, rfl⟩ := lowerCell.bij.surjOn h
    exact ⟨.two, v, hv, rfl⟩
  · change y = euclSphereSouthPole 1 ∨ z = euclSphereSouthPole 3 at h
    by_cases hy : y = euclSphereSouthPole 1
    · subst y
      by_cases hz : z = euclSphereSouthPole 3
      · subst z
        exact ⟨.vertex, 0, mem_ball_self zero_lt_one, rfl⟩
      obtain ⟨v, hv, rfl⟩ := (standardCell 3).bij.surjOn hz
      exact ⟨.sphere, v, hv, rfl⟩
    obtain rfl := h.resolve_left hy
    obtain ⟨v, hv, rfl⟩ := (standardCell 1).bij.surjOn hy
    exact ⟨.loop, v, hv, rfl⟩
  · by_cases h : u = corner
    · subst u
      obtain ⟨v, hv, rfl⟩ := time_onto h₀ h₁
      exact ⟨.segment, v, hv, rfl⟩
    obtain ⟨v, hv, he⟩ := tubeParam_onto outerCell h h₀ h₁
    exact ⟨.interior, v, hv, congrArg tube he⟩

private theorem label_end (u : Boundary 4) {t : I} (h : u = corner ∨ t = 0 ∨ t = 1) :
    dim (label (tube (u, t))) < 4 := by
  by_cases h₀ : t = 0
  · subst t
    rw [tube_zero, labelB]
    split <;> [split; skip] <;> decide
  by_cases h₁ : t = 1
  · subst t
    rw [tube_one, labelA]
    split <;> decide
  obtain rfl := h.resolve_right (not_or.mpr ⟨h₀, h₁⟩)
  rw [label_tube _ h₀ h₁, ite_eq_left rfl]
  decide

private theorem boundary (i : Cell) (v : Fin (dim i) → ℝ) (hv : v ∈ sphere 0 1) :
    dim (label (param i v)) < dim i := by
  cases i
  · have h : v = 0 := Subsingleton.elim _ _
    rw [h, mem_sphere, dist_self] at hv
    exact (zero_ne_one hv).elim
  · have h : v = 0 := Subsingleton.elim _ _
    rw [h, mem_sphere, dist_self] at hv
    exact (zero_ne_one hv).elim
  · rw [param, (standardCell 1).bdry hv, circle_south, label_q]
    decide
  · rw [param, lowerCell.bdry hv, label_p]
    decide
  · rw [param, (standardCell 3).bdry hv, three_south, label_q]
    decide
  · rcases time_boundary hv with h | h
    · rw [param, h, corner_zero, label_q]
      decide
    · rw [param, h, tube_one]
      exact show dim (label (putA p)) < 1 by rw [label_p]; decide
  · exact label_end _ (tubeParam_boundary outerCell hv)

/-- A finite CW structure with two vertices, two edges, one two-cell, one
three-cell and one four-cell. -/
public theorem cw : CWComplexSpace M := by
  refine ⟨inferInstance, ⟨CWDihedral.assemble dim param param_cont param_inj ?_ param_onto ?_⟩⟩
  · intro i j v w hv hw he
    exact (label_param i v hv).symm.trans ((congrArg label he).trans (label_param j w hw))
  · intro i j v w hv hw he
    have h := boundary i v hv
    rw [he, label_param j w hw] at h
    exact h

end TopologyByExample.CWConnectedSum.Projective

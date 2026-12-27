/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.ConeFamily.Wedge
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.PresentationMoves.Relators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Topology.Homeomorph.Quotient

/-!
# Sphere summands from redundant relations

First identify the suspension of any round sphere with the sphere
one dimension higher. Then a redundant attaching word gives a sphere
summand and obstructs asphericity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationMoves

/-! ## The unreduced suspension of a round sphere

The first coordinate records the latitude parameter, and the remaining
coordinates are scaled by the radius at this latitude. The resulting
quotient identifies exactly each of the two cylinder ends.
-/

section

open Function Topology

open scoped unitInterval

namespace Latitude

/-- The first coordinate in the suspension model. -/
def height (t : I) : ℝ := 2 * t.val - 1

/-- The radius of the parallel at a given height. -/
def radius (t : I) : ℝ := Real.sqrt (1 - height t ^ 2)

theorem rsq (t : I) : radius t ^ 2 = 1 - height t ^ 2 := by
  unfold radius
  apply Real.sq_sqrt
  unfold height
  nlinarith [mul_nonneg t.property.1 (sub_nonneg.mpr t.property.2)]

theorem radius_zero (t : I) : radius t = 0 ↔ t = 0 ∨ t = 1 := by
  rw [← sq_eq_zero_iff, rsq, sub_eq_zero, eq_comm, sq_eq_one_iff, or_comm]
  constructor
  · unfold height
    rintro (h | h)
    · left
      exact Subtype.ext (show t.val = 0 by linarith)
    right
    exact Subtype.ext (show t.val = 1 by linarith)
  rintro (rfl | rfl) <;> norm_num [height]

variable {n : ℕ}

/-- The parametrization of the sphere as a suspension. -/
def point (x : EuclSphere n) (t : I) : EuclSphere (n + 1) :=
  ⟨WithLp.toLp 2 (Fin.cons (height t) (fun i ↦ radius t * x.val i)), by
    rw [euclSphere_mem_iff, Fin.sum_univ_succ]
    simp only [Fin.cons_zero, Fin.cons_succ, mul_pow, ← Finset.mul_sum]
    rw [euclSphere_norm_sq, rsq]
    ring⟩

@[simp] theorem point_zero (x : EuclSphere n) (t : I) : (point x t).val 0 = height t := rfl

@[simp] theorem point_succ (x : EuclSphere n) (t : I) (i : Fin (n + 1)) :
    (point x t).val i.succ = radius t * x.val i := by
  simp [point]

/-- The suspension quotient represented by a continuous map. -/
def cylinder (n : ℕ) : C(EuclSphere n × I, EuclSphere (n + 1)) where
  toFun z := point z.1 z.2
  continuous_toFun := by
    refine Continuous.subtype_mk ((PiLp.continuous_toLp 2 _).comp (continuous_pi ?_)) _
    intro i
    cases i using Fin.cases with
    | zero =>
      change Continuous fun z : EuclSphere n × I ↦ height z.2
      unfold height
      fun_prop
    | succ i =>
      simp only [Fin.cons_succ]
      exact (show Continuous fun z : EuclSphere n × I ↦ radius z.2 by
        unfold radius height
        fun_prop).mul ((PiLp.continuous_apply 2 _ i).comp
          (continuous_subtypeVal.comp continuous_fst))

theorem eq_iff (x y : EuclSphere n) (t u : I) :
    cylinder n (x, t) = cylinder n (y, u) ↔ t = u ∧ (t = 0 ∨ t = 1 ∨ x = y) := by
  change point x t = point y u ↔ _
  constructor
  · intro h
    have hh := congrArg (fun z : EuclSphere (n + 1) ↦ z.val 0) h
    simp only [point_zero, height] at hh
    have : t = u := Subtype.ext (by linarith)
    subst u
    refine ⟨rfl, ?_⟩
    rw [← or_assoc, ← radius_zero]
    refine or_iff_not_imp_left.mpr fun r ↦ ?_
    apply Subtype.ext
    ext i
    have he := congrArg (fun z : EuclSphere (n + 1) ↦ z.val i.succ) h
    simp only [point_succ] at he
    exact mul_left_cancel₀ r he
  rintro ⟨rfl, h⟩
  rw [← or_assoc, ← radius_zero] at h
  rcases h with h | rfl
  · apply Subtype.ext
    ext i
    cases i using Fin.cases <;> simp [h]
  rfl

theorem onto (n : ℕ) : Surjective (cylinder n) := by
  intro y
  have hs := euclSphere_norm_sq y
  rw [Fin.sum_univ_succ] at hs
  have hn : 0 ≤ ∑ i : Fin (n + 1), y.val i.succ ^ 2 :=
    Finset.sum_nonneg fun i _ ↦ sq_nonneg _
  let t : I := ⟨(y.val 0 + 1) / 2, by
    constructor <;> nlinarith [sq_nonneg (y.val 0 + 1), sq_nonneg (y.val 0 - 1)]⟩
  have ht : height t = y.val 0 := by simp only [height, t]; ring
  have hr : ∑ i : Fin (n + 1), y.val i.succ ^ 2 = radius t ^ 2 := by
    rw [rsq, ht]
    linarith
  suffices h : ∃ x : EuclSphere n, ∀ i : Fin (n + 1), radius t * x.val i = y.val i.succ by
    obtain ⟨x, hx⟩ := h
    refine ⟨(x, t), Subtype.ext ?_⟩
    change (point x t).val = y.val
    ext i
    cases i using Fin.cases <;> simp [ht, hx]
  by_cases hr' : radius t = 0
  · obtain ⟨x, hx⟩ := NormedSpace.sphere_nonempty
      (E := EuclideanSpace ℝ (Fin (n + 1))) (x := 0) |>.mpr zero_le_one
    refine ⟨⟨x, hx⟩, fun i ↦ ?_⟩
    have hi := Finset.single_le_sum (f := fun i : Fin (n + 1) ↦ y.val i.succ ^ 2)
      (fun _ _ ↦ sq_nonneg _) (Finset.mem_univ i)
    rw [hr', zero_mul]
    rw [hr, hr'] at hi
    nlinarith
  let v : EuclideanSpace ℝ (Fin (n + 1)) :=
    WithLp.toLp 2 fun i ↦ y.val i.succ / radius t
  have hv : ∑ i, v i ^ 2 = 1 := by
    change ∑ i : Fin (n + 1), (y.val i.succ / radius t) ^ 2 = 1
    simp only [div_pow, ← Finset.sum_div, hr, div_self (pow_ne_zero 2 hr')]
  exact ⟨⟨v, (euclSphere_mem_iff _).mpr hv⟩, fun _ ↦ mul_div_cancel₀ _ hr'⟩

theorem quotient (n : ℕ) : IsQuotientMap (cylinder n) :=
  IsQuotientMap.of_surjective_continuous (onto n) (cylinder n).continuous

/-- The suspension of an n-sphere is an (n+1)-sphere. -/
def sphere (n : ℕ) : CWSuspension (EuclSphere n) ≃ₜ EuclSphere (n + 1) := by
  let q : C(EuclSphere n × I, CWSuspension (EuclSphere n)) :=
    ⟨CWSuspension.q, CWSuspension.continuous_q⟩
  have hq : IsQuotientMap q := CWSuspension.quotient
  have he (x y : EuclSphere n × I) : Setoid.ker q x y ↔ Setoid.ker (cylinder n) x y :=
    (CWSuspension.eq_iff x.1 y.1 x.2 y.2).trans (eq_iff _ _ _ _).symm
  let d := Homeomorph.Quotient.congr (rX := Setoid.ker q) (rY := Setoid.ker (cylinder n))
    (Homeomorph.refl _) he
  exact hq.homeomorph.symm.trans (d.trans (quotient n).homeomorph)

end Latitude

open ConeFamily
open scoped ContinuousMap

/-- Convert from additive to round coordinates. -/
def round : UnitAddCircle ≃ₜ EuclSphere 1 :=
  (AddCircle.homeomorphCircle one_ne_zero).trans circleHomeomorphEuclSphereOne

/-- The pole at which a sphere summand is attached. -/
def south : EuclSphere 2 := Latitude.point (round 0) 0

variable {X : Type*} [TopologicalSpace X]

/-- A constant disk is a wedge with the round two-sphere. -/
def constantSphere (x : X) :
    Single (ContinuousMap.const UnitAddCircle x) ≃ₜ WedgeAt X (EuclSphere 2) x south :=
  (reparam (fun _ : Unit ↦ ContinuousMap.const (EuclSphere 1) x) (fun _ ↦ round)).trans
    (wedgeOfEnds (Latitude.cylinder 1) (Latitude.quotient 1) Latitude.eq_iff x (round 0))

/-- A disk attached by a null loop splits off a round two-sphere. -/
theorem null_sphere {f : C(UnitAddCircle, X)} {x : X}
    (h : f.Homotopic (.const UnitAddCircle x)) :
    Nonempty (Single f ≃ₕ WedgeAt X (EuclSphere 2) x south) := by
  obtain ⟨e⟩ := equivalent (fun _ : Unit ↦ h)
  exact ⟨e.trans (constantSphere x).toHomotopyEquiv⟩

end

/-! ## A redundant relation splits off a sphere

When a word follows from the other words it becomes nullhomotopic in
the complex obtained by attaching their disks. The remaining disk then
gives a wedge summand, and the sphere retract rules out asphericity.
-/

section

open Function

open scoped ContinuousMap

variable {X G J : Type*} [TopologicalSpace X] {x : X}
  (a : G → Path x x) (r : J → FreeGroup G)

/-- Redundancy is membership in the normal closure of the remaining
relators, with labels retained. -/
def Redundant (j : J) := r j ∈ Subgroup.normalClosure (Set.range (omitAt r j))

theorem redundant_iff (j : J) : Redundant r j ↔ impose (omitAt r j) (r j) = 1 :=
  PresentedGroup.mk_eq_one_iff.symm

/-- Drop one redundant word and keep a round sphere summand. -/
theorem split_sphere {j : J} (h : Redundant r j) :
    Nonempty (Attach a r ≃ₕ WedgeAt (Attach a (omitAt r j)) (EuclSphere 2)
      (inclusion a (omitAt r j) x) south) := by
  obtain ⟨e⟩ := null_sphere (imposed_null a _ ((redundant_iff r j).mp h))
  exact ⟨(last a r j).toHomotopyEquiv.trans e⟩

theorem wedge_not_aspherical (x : X) :
    ¬ AsphericalSpace (WedgeAt X (EuclSphere 2) x south) := by
  intro _
  let W := WedgeAt X (EuclSphere 2) x south
  let i : C(EuclSphere 2, W) := ⟨WedgeAt.inr, WedgeAt.continuous_inr⟩
  let f : C(W, EuclSphere 2) := ⟨WedgeAt.retractRight, WedgeAt.continuous_retractRight⟩
  exact CWManifolds.sphere_not_aspherical (asphericalSpace_of_retract i f WedgeAt.retractRight_inr)

theorem not_aspherical {j : J} (h : Redundant r j) : ¬ AsphericalSpace (Attach a r) := by
  obtain ⟨e⟩ := split_sphere a r h
  exact fun he ↦ wedge_not_aspherical _
    ((CWComplexes.asphericalSpace_iff_of_homotopyEquiv e).mp he)

/-- No presentation complex with a redundant word is aspherical. -/
theorem complex_not_aspherical {j : J} (h : Redundant r j) : ¬ AsphericalSpace (Complex r) :=
  not_aspherical Bouquet.generator r h

theorem trivial_redundant {j : J} (h : r j = 1) : Redundant r j := by
  rw [redundant_iff, h, map_one]

theorem duplicate_redundant {j i : J} (hi : i ≠ j) (h : r j = r i) : Redundant r j := by
  rw [redundant_iff, h]
  exact impose_one (omitAt r j) ⟨i, hi⟩

/-- A defining word trivial in the group presented by the other
words may be discarded at the cost of a two-sphere. -/
theorem complex_split {j : J} (h : impose (omitAt r j) (r j) = 1) :
    Nonempty (Complex r ≃ₕ WedgeAt (Complex (omitAt r j)) (EuclSphere 2)
      (inclusion Bouquet.generator (omitAt r j) (Bouquet.vertex G)) south) :=
  split_sphere Bouquet.generator r ((redundant_iff r j).mpr h)

end

end TopologyByExample.PresentationMoves

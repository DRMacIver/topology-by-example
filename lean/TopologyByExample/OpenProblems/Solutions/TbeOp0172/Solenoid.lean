/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Topology.Homotopy.Lifting
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Threads
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

/-!
# Lifting a circle map relative to a coordinate

Suppose a map to the circle admits a path over the standard real parameter.
Let another circle map have small oscillation along each fiber. Lift the second
map on the path, then correct the lift by the small angle comparing the given
point with the corresponding point of the path. At the two ends of the period
the corrected lifts differ by the same integral number of turns on every fiber
point. Subtracting the corresponding multiple of the parameter gives a lift
relative to that power of the first map.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Real

namespace Solenoid

/-- A short arc of the unit circle about the identity. -/
def short : Set Circle :=
  {z | (z : ℂ) ∈ Complex.slitPlane ∧ Complex.arg z ∈ Ioo (-(π / 4)) (π / 4)}

theorem open_short : IsOpen short :=
  (Complex.continuousOn_arg.isOpen_inter_preimage Complex.isOpen_slitPlane isOpen_Ioo).preimage
    continuous_subtypeVal

theorem one_mem_short : (1 : Circle) ∈ short := by
  have hp : 0 < π / 4 := by positivity
  simp [short, Complex.one_mem_slitPlane, hp]

theorem at_ends : Circle.exp (-π) = Circle.exp π := by
  convert Circle.exp_sub_two_pi π using 2
  ring

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- Continuity descends from a closed interval of angles when the two ends agree. -/
theorem continuous_arg_section (j : X → Circle) (hj : Continuous j) (A : X → ℝ → ℝ)
    (ha : ∀ x t, Circle.exp t = j x → ContinuousAt (uncurry A) (x, t))
    (hends : ∀ x, j x = Circle.exp π → A x (-π) = A x π) :
    Continuous (fun x ↦ A x (Complex.arg (j x))) := by
  let K : Set (X × ℝ) := (Set.univ ×ˢ Icc (-π) π) ∩ {p | Circle.exp p.2 = j p.1}
  have hc : IsCompact K := (isCompact_univ.prod isCompact_Icc).inter_right
    (isClosed_eq (Circle.exp.continuous.comp continuous_snd) (hj.comp continuous_fst))
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  let q (p : K) := p.val.1
  have hq : Continuous q := continuous_fst.comp continuous_subtypeVal
  have hs : Surjective q := by
    intro x
    exact ⟨⟨(x, Complex.arg (j x)), ⟨mem_univ _, (Complex.neg_pi_lt_arg _).le,
      Complex.arg_le_pi _⟩, Circle.exp_arg _⟩, rfl⟩
  have he (x : X) (t : ℝ) (ht : t ∈ Icc (-π) π) (hx : Circle.exp t = j x) :
      A x (Complex.arg (j x)) = A x t := by
    have hi := Circle.exp_injOn_Ioc (a := -π) (b := π) (by linarith)
    have harg : Complex.arg (j x) ∈ Ioc (-π) π :=
      ⟨Complex.neg_pi_lt_arg _, Complex.arg_le_pi _⟩
    rcases ht.1.eq_or_lt with h | h
    · subst t
      have he' := hx.symm.trans at_ends
      have hπ : π ∈ Ioc (-π) π := ⟨by linarith [pi_pos], le_rfl⟩
      rw [hi harg hπ ((Circle.exp_arg _).trans he'), hends x he']
    · rw [hi harg ⟨h, ht.2⟩ ((Circle.exp_arg _).trans hx.symm)]
  apply (hq.isClosedMap.isQuotientMap hq hs).continuous_iff.mpr
  rw [show (fun x ↦ A x (Complex.arg (j x))) ∘ q = uncurry A ∘ Subtype.val from
    funext fun p ↦ he _ _ p.property.1.2 p.property.2]
  exact continuous_iff_continuousAt.mpr fun p ↦
    (ha _ _ p.property.2).comp (f := (Subtype.val : K → X × ℝ)) continuous_subtypeVal.continuousAt

/-- A circle map of small oscillation on fibers equals a power of the base coordinate
times the exponential of a continuous real function. -/
theorem degree (j : X → Circle) (hj : Continuous j)
    (s : ℝ → X) (hs : Continuous s) (hjs : ∀ t, j (s t) = Circle.exp t)
    (f : X → Circle) (hf : Continuous f)
    (hsmall : ∀ x y, j x = j y → f x / f y ∈ short) :
    ∃ (k : ℤ) (F : X → ℝ), Continuous F ∧ ∀ x, Circle.exp (F x) = f x / j x ^ k := by
  let path : C(ℝ, Circle) := ⟨f ∘ s, hf.comp hs⟩
  obtain ⟨L, ⟨-, hl⟩, -⟩ := Circle.isCoveringMap_exp.existsUnique_continuousMap_lifts
    path 0 _ (Circle.exp_arg _)
  have he (t : ℝ) : Circle.exp (L t) = f (s t) := congrFun hl t
  let d (x : X) (t : ℝ) := Complex.arg (f x / f (s t) : Circle)
  have hd (x : X) (t : ℝ) : Circle.exp (d x t) = f x / f (s t) := Circle.exp_arg _
  let e := d (s π) (-π)
  have hk : Circle.exp (L π - L (-π) - e) = 1 := by
    simp only [e, Circle.exp_sub, he, hd, div_self']
  obtain ⟨k, hk⟩ := Circle.exp_eq_one.mp hk
  have hends (x : X) (hx : j x = Circle.exp π) : d x (-π) = d x π + e := by
    have h₁ : d x (-π) ∈ Ioo (-(π / 4)) (π / 4) :=
      (hsmall x (s (-π)) (by rw [hx, hjs, at_ends])).2
    have h₂ : d x π ∈ Ioo (-(π / 4)) (π / 4) := (hsmall x (s π) (by rw [hx, hjs])).2
    have h₃ : e ∈ Ioo (-(π / 4)) (π / 4) := (hsmall (s π) (s (-π)) (by rw [hjs, hjs, at_ends])).2
    apply Circle.exp_injOn_Icc (a := -(π / 2)) (b := π / 2) (by linarith [pi_pos])
    · exact ⟨by linarith [h₁.1, pi_pos], by linarith [h₁.2, pi_pos]⟩
    · exact ⟨by linarith [h₂.1, h₃.1], by linarith [h₂.2, h₃.2]⟩
    · rw [Circle.exp_add, hd, hd, show Circle.exp e = _ from hd _ _, div_mul_div_cancel]
  let A (x : X) (t : ℝ) := L t + d x t - k • t
  refine ⟨k, _, continuous_arg_section j hj A ?_ ?_, ?_⟩
  · intro x t h
    let w (p : X × ℝ) := f p.1 / f (s p.2)
    have hw : Continuous w :=
      (hf.comp continuous_fst).div' (hf.comp (hs.comp continuous_snd))
    have hsl : (w (x, t) : ℂ) ∈ Complex.slitPlane :=
      (hsmall x (s t) (by rw [hjs, h])).1
    have hdc : ContinuousAt (uncurry d) (x, t) :=
      (Complex.continuousAt_arg hsl).comp (f := fun p ↦ (w p : ℂ))
        (continuous_subtypeVal.comp hw).continuousAt
    exact ((L.continuous.comp continuous_snd).continuousAt.add hdc).sub
      (continuous_snd.const_smul k).continuousAt
  · intro x hx
    simp only [A, hends x hx, zsmul_eq_mul]
    linarith
  · intro x
    simp only [A, Circle.exp_sub, Circle.exp_add, Circle.exp_zsmul, he, hd, Circle.exp_arg]
    rw [mul_comm, div_mul_cancel]

end Solenoid

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

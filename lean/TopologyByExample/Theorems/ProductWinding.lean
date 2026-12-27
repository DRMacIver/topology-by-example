/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ContinuousLogarithms
import Mathlib.Tactic.Linarith

/-!
# A two-dimensional intermediate value theorem for continua

On the product of two connected spaces, with the second compact, a
complex function pointing outwards on the four distinguished sides has
a zero. A product logarithm would force incompatible changes of argument
on the two sides of the branch cut. The same proof works with three
sides, one of which is the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous logarithm for functions avoiding the nonnegative real axis. -/
theorem HasContinuousLog.of_neg_slit {f : X → ℂ} (hf : Continuous f)
    (h : ∀ x, -f x ∈ Complex.slitPlane) : HasContinuousLog f := by
  refine ⟨fun x ↦ Complex.log (-f x) + Real.pi * Complex.I, (hf.neg.clog h).add
    continuous_const, fun x ↦ ?_⟩
  rw [Complex.exp_add, Complex.exp_log (Complex.slitPlane_ne_zero (h x)), Complex.exp_pi_mul_I]
  simp

namespace ProductWinding

variable [PreconnectedSpace X] [PreconnectedSpace Y] [CompactSpace Y]

/-- An obstruction to avoiding zero. The left side crosses the negative real
axis, but its endpoints also lie in a connected set avoiding that half-axis. -/
theorem no_turn {f : X × Y → ℂ} (hf : Continuous f) (hn : ∀ z, f z ≠ 0)
    (a : X) (b c : Y) (hl : ∀ y, -f (a, y) ∈ Complex.slitPlane)
    (hb : ∀ x, f (x, b) ∈ Complex.slitPlane)
    (hneg : (f (a, b)).im < 0) (hpos : 0 < (f (a, c)).im)
    {S : Set (X × Y)} (hs : IsPreconnected S) (hp : (a, b) ∈ S) (hq : (a, c) ∈ S)
    (hu : ∀ z ∈ S, f z ∈ Complex.slitPlane) : False := by
  have hleft : Continuous (fun y ↦ f (a, y)) := hf.comp (continuous_const.prodMk continuous_id)
  have hbot : Continuous (fun x ↦ f (x, b)) := hf.comp (continuous_id.prodMk continuous_const)
  obtain ⟨g, hg, he⟩ := HasContinuousLog.product hf hn a b
    (HasContinuousLog.of_neg_slit hleft hl) (HasContinuousLog.of_slit hbot hb)
  have hlift (y : Y) :
      Complex.exp (g (a, y)) = Complex.exp (Complex.log (-f (a, y)) + Real.pi * Complex.I) := by
    rw [he, Complex.exp_add, Complex.exp_log (Complex.slitPlane_ne_zero (hl y)),
      Complex.exp_pi_mul_I]
    simp
  have h₁ := congrArg Complex.im (HasContinuousLog.sub_const
    (hg.comp (continuous_const.prodMk continuous_id))
    ((hleft.neg.clog hl).add continuous_const) hlift b c)
  have : PreconnectedSpace S := Subtype.preconnectedSpace hs
  have h₂ := congrArg Complex.im (HasContinuousLog.sub_const
    (hg.comp continuous_subtypeVal)
    ((hf.comp continuous_subtypeVal).clog (fun z : S ↦ hu z z.property))
    (fun z ↦ (he z.val).trans (Complex.exp_log
      (Complex.slitPlane_ne_zero (hu _ z.property))).symm)
    ⟨(a, b), hp⟩ ⟨(a, c), hq⟩)
  simp only [Function.comp_apply, id_eq, Pi.add_apply, Pi.neg_apply, Complex.sub_im,
    Complex.add_im, Complex.log_im, Complex.arg_neg_eq_arg_add_pi_of_im_neg hneg,
    Complex.arg_neg_eq_arg_sub_pi_of_im_pos hpos] at h₁ h₂
  linarith only [h₁, h₂, Real.pi_pos]

/-- A complex function with outward signs on four sides of a product
of connected spaces, the second compact, must vanish somewhere. -/
theorem square {f : X × Y → ℂ} (hf : Continuous f)
    (p q : X) (r s : Y) (hl : ∀ y, (f (p, y)).re < 0) (hr : ∀ y, 0 < (f (q, y)).re)
    (hb : ∀ x, (f (x, r)).im < 0) (ht : ∀ x, 0 < (f (x, s)).im) :
    ∃ z, f z = 0 := by
  by_contra! hn
  have hc (a : Y) : IsPreconnected (range fun x : X ↦ (x, a)) :=
    isPreconnected_range (continuous_id.prodMk continuous_const)
  have hv : IsPreconnected (range fun y : Y ↦ (q, y)) :=
    isPreconnected_range (continuous_const.prodMk continuous_id)
  have hu := (hc r).union (q, r) (mem_range_self q) (mem_range_self r) hv
  have hs := hu.union (q, s) (Or.inr (mem_range_self s)) (mem_range_self q) (hc s)
  refine no_turn hf hn p r s (fun y ↦ Or.inl (by simpa using hl y))
    (fun x ↦ Or.inr (hb x).ne) (hb p) (ht p) hs
    (Or.inl (Or.inl (mem_range_self p))) (Or.inr (mem_range_self p)) ?_
  rintro _ ((⟨x, rfl⟩ | ⟨y, rfl⟩) | ⟨x, rfl⟩)
  · exact Or.inr (hb x).ne
  · exact Or.inl (hr y)
  exact Or.inr (ht x).ne'

end ProductWinding

end TopologyByExample

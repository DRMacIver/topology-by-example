/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UrysohnSphere.Continuity.DenseModel
public import TopologyByExample.Theorems.UrysohnSphere.Continuity.Strict
import Mathlib.Topology.Algebra.Ring.Real

/-!
# The Steinhaus property for the Urysohn sphere

A symmetric countably left syndetic subset of the isometry group has a power containing
the pointwise stabilizer of a finite set. Take an element of the subset moving that set to
a copy in strict position. A short product of the two pointwise stabilizers contains every
isometry moving the original points sufficiently little.

This gives the bounded Urysohn case of the Steinhaus theorem of M. Sabok,
*Automatic continuity for isometry groups*, assuming the finite extension property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open scoped Pointwise

namespace TopologyByExample.Urysohn

variable {U I J : Type} [MetricSpace U]

/-- If `b` is in strict position relative to `a`, we can place an isometric copy of `b`
simultaneously relative to `a` and to any sufficiently small perturbation of `a`,
preserving all the original cross distances on both sides. -/
theorem Sphere.place_twice [Finite I] [Finite J] (h : Sphere U) {a : I → U} {b : J → U}
    (hs : StrictMixed a b) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ c : I → U, (∀ i, dist (c i) (a i) < δ) →
      ∃ t : U ≃ᵢ U, (∀ i j, dist (a i) (t (b j)) = dist (a i) (b j)) ∧
        ∀ i j, dist (c i) (t (b j)) = dist (a i) (b j) := by
  let := Fintype.ofFinite I
  let F := fun (c : I → U) (i : Bool × I) ↦ if i.1 then c i.2 else a i.2
  let r := fun (i : Bool × I) (j : J) ↦ dist (a i.2) (b j)
  let V := {c : I → U | ∀ i k j, dist (F c i) (F c k) < r i j + r k j ∧
    (i.2 ≠ k.2 → r i j < dist (F c i) (F c k) + r k j)}
  have hc (i : Bool × I) : Continuous (fun c ↦ F c i) := by
    rcases i with ⟨_ | _, i⟩
    · exact continuous_const
    · exact continuous_apply i
  have hV : IsOpen V := by
    simp only [V, Set.ofPred_forall, Set.ofPred_and]
    refine isOpen_iInter_of_finite fun i ↦ isOpen_iInter_of_finite fun k ↦
      isOpen_iInter_of_finite fun j ↦ IsOpen.inter ?_ ?_
    · exact isOpen_lt ((hc i).dist (hc k)) continuous_const
    · exact isOpen_iInter_of_finite fun _ ↦
        isOpen_lt continuous_const (((hc i).dist (hc k)).add continuous_const)
  have ha : a ∈ V := by
    intro i k j
    simp only [F, ite_self]
    exact hs i.2 k.2 j
  obtain ⟨δ, hδ, hδV⟩ := Metric.mem_nhds_iff.mp (hV.mem_nhds ha)
  refine ⟨δ, hδ, fun c hca ↦ ?_⟩
  have hgood : c ∈ V := hδV (Metric.mem_ball.mpr ((dist_pi_lt_iff hδ).mpr hca))
  have hcross : CrossDistances (F c) b r := {
    bound i j := h.2.2.1 _ _
    left i k j := by
      by_cases heq : i.2 = k.2
      · have hr : r i j = r k j := by simp only [r, heq]
        rw [hr]
        exact le_add_of_nonneg_left dist_nonneg
      · exact ((hgood i k j).2 heq).le
    right i j k := by
      change dist (a i.2) (b j) ≤ dist (b j) (b k) + dist (a i.2) (b k)
      rw [dist_comm (a i.2) (b j)]
      exact dist_triangle_right _ _ _
    left_sum i k j := (hgood i k j).1.le
    right_sum i j k := dist_triangle_left _ _ _ }
  obtain ⟨t, ht⟩ := h.glue hcross
  exact ⟨t, fun i j ↦ ht (false, i) j, fun i j ↦ ht (true, i) j⟩

/-- For `H` the pointwise stabilizer of `A`, the product `H (w H w⁻¹) H` contains
a neighbourhood of the identity whenever `w` moves `A` into strict position. -/
theorem Sphere.factor_small (h : Sphere U) (A : Finset U) {w : U ≃ᵢ U}
    (hw : StrictMixed (Subtype.val : A → U) (fun x : A ↦ w x)) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ p : U ≃ᵢ U, (∀ u ∈ A, dist (p u) u < δ) →
      ∃ s z u : U ≃ᵢ U, Fixes A s ∧ Fixes A z ∧ Fixes A u ∧ p = s * w * z * w⁻¹ * u := by
  obtain ⟨δ, hδ, hm⟩ := h.place_twice hw
  refine ⟨δ, hδ, fun p hp ↦ ?_⟩
  let a := fun x : A ↦ x.val
  let b := fun x : A ↦ w x
  let c := fun x : A ↦ p x
  obtain ⟨t, ha, hc⟩ := hm c (fun i ↦ hp i i.property)
  let d := fun x : A ↦ t (b x)
  have hh : FiniteHomogeneous U := fun {_} [_] {_ _} he ↦ h.match_tuple he
  obtain ⟨s, hsa, hsb⟩ := hh.match_pair (a := a) (a' := a) (b := b) (b' := d)
    (fun _ _ ↦ rfl) (fun i j ↦ (t.dist_eq _ _).symm) (fun i j ↦ (ha i j).symm)
  obtain ⟨v, hva, hvd⟩ := hh.match_pair (a := a) (a' := c) (b := d) (b' := d)
    (fun i j ↦ (p.dist_eq _ _).symm) (fun _ _ ↦ rfl) (fun i j ↦ (ha i j).trans (hc i j).symm)
  refine ⟨s, w⁻¹ * (s⁻¹ * v * s) * w, s⁻¹ * (v⁻¹ * p), fun x hx ↦ hsa ⟨x, hx⟩, ?_, ?_, ?_⟩
  · intro x hx
    have he : s (w x) = t (w x) := hsb ⟨x, hx⟩
    have he' : v (t (w x)) = t (w x) := hvd ⟨x, hx⟩
    simp only [IsometryEquiv.mul_apply]
    rw [he, he', ← he, IsometryEquiv.inv_apply_self, IsometryEquiv.inv_apply_self]
  · intro x hx
    have he : v x = p x := hva ⟨x, hx⟩
    have he' : s x = x := hsa ⟨x, hx⟩
    simp only [IsometryEquiv.mul_apply]
    rw [← he, IsometryEquiv.inv_apply_self]
    exact (congrArg (fun u ↦ s⁻¹ u) he').symm.trans (s.inv_apply_self _)
  · simp only [mul_assoc, mul_inv_cancel_left]

/-- The isometry group of the Urysohn sphere has the Steinhaus property, with exponent
thirty-two, assuming the extension property for partial isometries of finite subsets. -/
theorem Sphere.steinhaus (h : Sphere U) (he : HasEPPA U) : Steinhaus U := by
  refine ⟨32, ?_⟩
  rintro W _ hs ⟨l, hc⟩
  obtain ⟨A, hA⟩ := h.exists_stabilizer he hs hc
  obtain ⟨w, hw, hp⟩ := h.exists_strict hc (a := (Subtype.val : A → U)) Subtype.val_injective
  obtain ⟨δ, hδ, hf⟩ := h.factor_small A hp
  refine ⟨A, δ, hδ, fun p hsmall ↦ ?_⟩
  obtain ⟨s, z, u, hsf, hzf, huf, heq⟩ := hf p hsmall
  rw [heq, show (32 : ℕ) = 10 + 1 + 10 + 1 + 10 from rfl, pow_add, pow_add, pow_add, pow_add,
    pow_one]
  exact Set.mul_mem_mul (Set.mul_mem_mul (Set.mul_mem_mul
    (Set.mul_mem_mul (hA s hsf) hw) (hA z hzf)) (hs _ hw)) (hA u huf)

end TopologyByExample.Urysohn

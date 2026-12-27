/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticTraps
public import TauCetiPlane.Analysis.Complex.Conformal.SimplyConnected
import TauCetiPlane.Analysis.Complex.Conformal.ImageSimplyConnected
import TopologyByExample.Theorems.OpenSections

/-!
# Components over simply connected domains

A simply connected plane domain avoiding the critical value admits
a holomorphic section of the quadratic. An open section of a map
onto such a domain would be a two-sided inverse if the preimage were
connected. The two square roots preclude this.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function TauCeti

namespace TopologyByExample

variable {U : Set ℂ} {c : ℂ}

/-- Every value has a square-root lift. -/
theorem surjective_quadraticMap (c : ℂ) : Surjective (quadraticMap c) := by
  intro z
  obtain ⟨a, ha⟩ := IsAlgClosed.exists_pow_nat_eq (z - c) (n := 2) two_pos
  refine ⟨a, ?_⟩
  change a ^ 2 + c = z
  rw [ha, sub_add_cancel]

/-- A holomorphic inverse branch on any simply connected open set
avoiding the critical value. -/
theorem exists_inverse_quadraticMap (ho : IsOpen U) (hs : IsSimplyConnected U) (hc : c ∉ U) :
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g U ∧ LeftInvOn (quadraticMap c) g U := by
  have hz : (0 : ℂ) ∉ (fun z : ℂ ↦ z - c) '' U := by
    rintro ⟨z, hz, e⟩
    exact hc (sub_eq_zero.mp (show z - c = 0 from e) ▸ hz)
  obtain ⟨g, hg, hg'⟩ := (hs.hasHolomorphicSquareRoots ho).exists_differentiableOn_sq_eq
    (differentiable_id.sub_const c).differentiableOn hz
  refine ⟨g, hg, fun z h ↦ ?_⟩
  have he : g z ^ 2 = z - c := hg' h
  change g z ^ 2 + c = z
  rw [he, sub_add_cancel]

/-- A domain avoiding the critical value and admitting a single-valued
holomorphic inverse cannot have connected preimage. -/
theorem not_isPreconnected_preimage_quadraticMap
    (ho : IsOpen U) (hs : IsSimplyConnected U) (hc : c ∉ U) :
    ¬IsPreconnected (quadraticMap c ⁻¹' U) := by
  obtain ⟨g, hg, hg'⟩ := exists_inverse_quadraticMap ho hs hc
  intro h
  have hn : U.Nonempty := hs.nonempty
  have he := (image_eq_of_open_section h hn (continuous_quadraticMap c).continuousOn
    hg.continuousOn (fun _ hz ↦ hz) (fun z hz ↦ show quadraticMap c (g z) ∈ U from
      (hg' hz).symm ▸ hz) hg' (isOpen_image_of_differentiableOn_of_injOn ho hg hg'.injOn)).2
  obtain ⟨z, hz⟩ := hn
  have hm : g z ∈ quadraticMap c ⁻¹' U := by
    rw [mem_preimage, hg' hz]
    exact hz
  have hneg : quadraticMap c (-(g z)) = quadraticMap c (g z) := by
    change (-g z) ^ 2 + c = g z ^ 2 + c
    rw [neg_sq]
  have hm' : -g z ∈ quadraticMap c ⁻¹' U := by
    rw [mem_preimage, hneg]
    exact hm
  have hh : -g z = g z := he.injOn hm' hm hneg
  have h0 : g z = 0 := CharZero.neg_eq_self_iff.mp hh
  have h1 := hg' hz
  change g z ^ 2 + c = z at h1
  rw [h0, zero_pow two_ne_zero, zero_add] at h1
  exact hc (h1.symm ▸ hz)

/-- The critical value gives an exact preimage connectivity test for
simply connected domains. -/
theorem isPreconnected_preimage_quadraticMap_iff (ho : IsOpen U) (hs : IsSimplyConnected U) :
    IsPreconnected (quadraticMap c ⁻¹' U) ↔ c ∈ U := by
  refine ⟨fun h ↦ Classical.byContradiction fun hc ↦
      not_isPreconnected_preimage_quadraticMap ho hs hc h,
    fun hc ↦ ?_⟩
  apply isPreconnected_preimage_of_preconnected_fibre (isOpenMap_quadraticMap c)
    (isClosedMap_quadraticMap c) hs.isPathConnected.isConnected.isPreconnected hc
  rw [preimage_quadraticMap_self]
  exact isPreconnected_singleton

/-- Either sign of a holomorphic square root gives a lift of the same
map. One sign sends a specified point to the prescribed preimage,
including when the two possible lifts agree there. -/
theorem exists_quadratic_lift_of_sqrt {g k : ℂ → ℂ} {a x : ℂ}
    (ha : a ∈ U) (hax : g a = quadraticMap c x)
    (hk : DifferentiableOn ℂ k U) (hsq : ∀ z ∈ U, k z ^ 2 = g z - c) :
    ∃ f : ℂ → ℂ, DifferentiableOn ℂ f U ∧ f a = x ∧
      ∀ z ∈ U, quadraticMap c (f z) = g z := by
  have hka : k a ^ 2 = x ^ 2 := by
    rw [hsq a ha, hax]
    exact add_sub_cancel_right _ _
  have hl (z : ℂ) (hz : z ∈ U) : quadraticMap c (k z) = g z :=
    (congrArg (· + c) (hsq z hz)).trans (sub_add_cancel _ _)
  rcases sq_eq_sq_iff_eq_or_eq_neg.mp hka with h | h
  · exact ⟨k, hk, h, hl⟩
  · refine ⟨-k, hk.neg, by rw [Pi.neg_apply, h, neg_neg], fun z hz ↦ ?_⟩
    change (-k z) ^ 2 + c = g z
    rw [neg_sq]
    exact hl z hz

/-- One may specify the sheet by prescribing a lift at one point. -/
theorem exists_inverse_quadraticMap_at (ho : IsOpen U) (hs : IsSimplyConnected U) (hc : c ∉ U)
    {z : ℂ} (hz : quadraticMap c z ∈ U) :
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g U ∧ LeftInvOn (quadraticMap c) g U ∧
      g (quadraticMap c z) = z := by
  obtain ⟨g, hg, hi⟩ := exists_inverse_quadraticMap ho hs hc
  obtain ⟨f, hf, hfx, he⟩ := exists_quadratic_lift_of_sqrt (g := id) hz rfl hg (by
    intro y hy
    exact eq_sub_of_add_eq (hi hy))
  exact ⟨f, hf, fun y hy ↦ he y hy, hfx⟩

end TopologyByExample

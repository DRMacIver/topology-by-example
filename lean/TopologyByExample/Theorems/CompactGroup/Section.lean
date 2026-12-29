/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Topology.Algebra.Group.SubmonoidClosure
import Mathlib.Topology.Separation.CompletelyRegular
import TopologyByExample.Theorems.CompactCharacterParameter
import TopologyByExample.Theorems.CountableRootsOfUnity

/-!
# Finding a section of a circle character

A nontrivial character on a compact connected group detects an element of
infinite order. The exponential lifts through the character on the closure
of the cyclic subgroup of that element. This corrects any section up to an
exponential factor into an exact section.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Topology

namespace TopologyByExample.CompactGroup

variable {G : Type} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
    [T2Space G] [CompactSpace G] [ConnectedSpace G]

/-- The exponential lifts to a one-parameter subgroup along any nontrivial
circle character of a connected compact Hausdorff group. -/
public theorem lift_exp_of_character {χ : G →* Circle} (hc : Continuous χ)
    (hne : ∃ g, χ g ≠ 1) :
    ∃ α : C(ℝ, G), (∀ s t, α (s + t) = α s * α t) ∧ ∀ t, χ (α t) = Circle.exp t := by
  have h : ∃ g, ¬ IsOfFinOrder (χ g : ℂ) := by
    by_contra! h
    let f : G → ℂ := fun g ↦ χ g
    have hf : Continuous f := hc.subtypeVal
    have ht : (range f).Countable := (countable_setOf_isOfFinOrder ℂ).mono
      (range_subset_iff.mpr h)
    have hs := ht.isTotallyDisconnected _ Subset.rfl (isPreconnected_range hf)
    obtain ⟨g, hg⟩ := hne
    exact hg (Circle.ext ((hs (mem_range_self g) (mem_range_self 1)).trans
      (congrArg Subtype.val (map_one χ))))
  obtain ⟨g, hg⟩ := h
  let S := (Subgroup.zpowers g).topologicalClosure
  let : CommGroup S := by
    open scoped IsMulCommutative in infer_instance
  have : CompactSpace S :=
    isCompact_iff_compactSpace.mp (Subgroup.isClosed_topologicalClosure _).isCompact
  let ψ : ContinuousMonoidHom S Circle := ⟨χ.comp S.subtype, hc.comp continuous_subtypeVal⟩
  have hψ : ¬ IsOfFinOrder ψ := by
    intro h
    obtain ⟨k, hk, h₁⟩ := h.exists_pow_eq_one
    let x : S := ⟨g, Subgroup.le_topologicalClosure _ (Subgroup.mem_zpowers _)⟩
    apply hg
    refine isOfFinOrder_iff_pow_eq_one.mpr ⟨k, hk, ?_⟩
    change Circle.coeHom (ψ x) ^ k = 1
    rw [← map_pow, ← ContinuousMonoidHom.pow_apply, h₁]
    rfl
  obtain ⟨γ, hγ, hmul, he⟩ := CompactAbelian.exists_lift_exp ψ hψ
  exact ⟨⟨fun t ↦ γ t, hγ.subtypeVal⟩, fun s t ↦ congrArg Subtype.val (hmul s t), he⟩

/-- A based map with a based section still has such a section after correction
by a continuous real logarithm to a character. -/
public theorem section_of_exp_correction {χ : G →* Circle} (hc : Continuous χ)
    (σ : C(Circle, G)) (hσ : σ 1 = 1) (b : C(G, ℝ)) (hb : b 1 = 0)
    (h : ∀ z, χ (σ z) = z * Circle.exp (b (σ z))) :
    ∃ s : C(Circle, G), s 1 = 1 ∧ ∀ z, χ (s z) = z := by
  have hne : ∃ g, χ g ≠ 1 := by
    by_contra! hz
    have hlog : (fun t ↦ -b (σ (Circle.exp t))) = id := by
      refine Circle.isCoveringMap_exp.eq_of_comp_eq (by fun_prop) continuous_id
        (funext fun t ↦ ?_) 0 (by simp [hσ, hb])
      change Circle.exp (-b (σ (Circle.exp t))) = Circle.exp t
      rw [Circle.exp_neg, inv_eq_iff_mul_eq_one, mul_comm]
      simpa [hz] using (h (Circle.exp t)).symm
    have hπ := congrFun hlog (2 * Real.pi)
    simp [hσ, hb, Real.pi_ne_zero] at hπ
  obtain ⟨α, hα, he⟩ := lift_exp_of_character hc hne
  have h₀ : α 0 = 1 := by
    have h := hα 0 0
    rw [zero_add] at h
    exact (mul_left_cancel ((mul_one _).trans h)).symm
  refine ⟨⟨fun z ↦ σ z * α (-b (σ z)), by fun_prop⟩, ?_, ?_⟩
  · simp [hσ, hb, h₀]
  · intro z
    change χ (σ z * α (-b (σ z))) = z
    rw [map_mul, h, he, Circle.exp_neg, mul_inv_cancel_right]

end TopologyByExample.CompactGroup

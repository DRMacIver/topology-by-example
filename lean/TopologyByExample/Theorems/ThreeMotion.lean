/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ThreeTips
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Topology.Order.Compact

/-!
# Compactly supported motions after adjoining three points

Every homeomorphism fixing the complement of a compact set fixes all points
of sufficiently large height. It therefore extends by fixing the three new
points. If such motions act transitively on the original space, the extension
has at most four homeomorphism orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.ThreeTips

variable {X : Type} [TopologicalSpace X] (f : X → ℝ) (hf : Continuous f)

private def extend (e : X ≃ₜ X) : Space f ≃ Space f :=
  Equiv.sumCongr e.toEquiv (Equiv.refl _)

include hf in
private theorem continuous_extend (e : X ≃ₜ X) {K : Set X} (hk : IsCompact K)
    (he : ∀ z ∉ K, e z = z) : Continuous (extend f e) := by
  obtain ⟨M, hM⟩ := (hk.image hf).bddAbove
  refine continuous_def.mpr fun U hu ↦ ?_
  rw [isOpen_iff] at hu ⊢
  refine ⟨hu.1.preimage e.continuous, fun h ↦ (hu.2.1 h).preimage e.injective, fun b hb ↦ ?_⟩
  obtain ⟨r, hr⟩ := hu.2.2 b hb
  refine ⟨max r M, fun x hx hn ↦ ?_⟩
  have hnk : x ∉ K := fun h ↦ (max_lt_iff.mp hx).2.not_ge (hM (mem_image_of_mem f h))
  change old f (e x) ∈ U
  rw [he x hnk]
  exact hr x (max_lt_iff.mp hx).1 hn

/-- Extend a homeomorphism with compact support by fixing all three added points. -/
def motion (e : X ≃ₜ X) {K : Set X} (hk : IsCompact K) (he : ∀ z ∉ K, e z = z) :
    Space f ≃ₜ Space f where
  toEquiv := extend f e
  continuous_toFun := continuous_extend f hf e hk he
  continuous_invFun := continuous_extend f hf e.symm hk fun z hz ↦
    e.injective ((e.apply_symm_apply z).trans (he z hz).symm)

@[simp] theorem motion_old (e : X ≃ₜ X) {K : Set X} (hk : IsCompact K)
    (he : ∀ z ∉ K, e z = z) (x : X) : motion f hf e hk he (old f x) = old f (e x) := by rfl

@[simp] theorem motion_tip (e : X ≃ₜ X) {K : Set X} (hk : IsCompact K)
    (he : ∀ z ∉ K, e z = z) (i : Option Bool) : motion f hf e hk he (tip f i) = tip f i := by rfl

include hf in
/-- Transitivity of compactly supported homeomorphisms on the original copy
gives finitely many homeomorphism orbits after adjoining the three points. -/
theorem orbits (hm : ∀ x y : X, ∃ (e : X ≃ₜ X) (K : Set X),
    IsCompact K ∧ (∀ z ∉ K, e z = z) ∧ e x = y) : FinitelyManyOrbitsSpace (Space f) := by
  let π := Quotient.mk (homeoOrbitSetoid (Space f))
  have h : (range (π ∘ old f)).Subsingleton := by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩
    obtain ⟨e, _, hk, he, hxy⟩ := hm x y
    exact Quotient.sound ⟨motion f hf e hk he, congrArg (old f) hxy⟩
  refine ⟨finite_univ_iff.mp ((h.finite.union (finite_range (π ∘ tip f))).subset ?_)⟩
  rintro z _
  obtain ⟨w, rfl⟩ := Quotient.exists_rep z
  cases w with
  | inl x => exact Or.inl ⟨x, rfl⟩
  | inr j => exact Or.inr ⟨j, rfl⟩

end TopologyByExample.ThreeTips

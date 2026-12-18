/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.InseparableActions

/-!
# Lifting a homeomorphism of Kolmogorov quotients

An isomorphism of the quotients lifts exactly when corresponding fibres have
the same cardinality. Countability of the homeomorphism group can then be
tested on the quotient and the set of points in nonsingleton fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Function SeparationQuotient

namespace TopologyByExample.QuotientLifts

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homeomorphism induces a homeomorphism on Kolmogorov quotients. -/
@[expose] noncomputable def descend (f : X ≃ₜ Y) :
    SeparationQuotient X ≃ₜ SeparationQuotient Y where
  toFun := lift (mk ∘ f) (fun _ _ h ↦ mk_eq_mk.mpr (h.map f.continuous))
  invFun := lift (mk ∘ f.symm) (fun _ _ h ↦ mk_eq_mk.mpr (h.map f.symm.continuous))
  left_inv := surjective_mk.forall.mpr fun x ↦ by simp
  right_inv := surjective_mk.forall.mpr fun x ↦ by simp
  continuous_toFun := continuous_lift (continuous_mk.comp f.continuous)
  continuous_invFun := continuous_lift (continuous_mk.comp f.symm.continuous)

/-- The projection intertwines a homeomorphism and its descent. -/
@[simp] theorem descend_mk (f : X ≃ₜ Y) (x : X) : descend f (mk x) = mk (f x) := rfl

/-- Corresponding fibres admit bijections. -/
@[expose] def Preserves (e : SeparationQuotient X ≃ₜ SeparationQuotient Y) : Prop :=
  ∀ q, Nonempty ({x : X // mk x = q} ≃ {y : Y // mk y = e q})

/-- A homeomorphism preserves the multiplicity of each point of the quotient. -/
theorem preserves_descend (f : X ≃ₜ Y) : Preserves (descend f) := by
  intro q
  refine ⟨f.toEquiv.subtypeEquiv fun x ↦ ?_⟩
  exact (descend f).injective.eq_iff.symm

/-- The only obstruction to lifting is a mismatch of fibre cardinalities. -/
theorem lift_iff (e : SeparationQuotient X ≃ₜ SeparationQuotient Y) :
    (∃ f : X ≃ₜ Y, descend f = e) ↔ Preserves e := by
  refine ⟨fun ⟨f, he⟩ ↦ he ▸ preserves_descend f, fun h ↦ ?_⟩
  let f : X ≃ Y := (Equiv.sigmaFiberEquiv mk).symm.trans
    ((Equiv.sigmaCongr e.toEquiv fun q ↦ (h q).some).trans (Equiv.sigmaFiberEquiv mk))
  have he : ∀ x, mk (f x) = e (mk x) := fun x ↦ ((h (mk x)).some ⟨x, rfl⟩).property
  have hc : Continuous f := isInducing_mk.continuous_iff.mpr
    ((e.continuous.comp continuous_mk).congr fun x ↦ (he x).symm)
  have hi : IsInducing f := by
    apply IsInducing.of_comp hc continuous_mk
    rw [show mk ∘ f = e ∘ mk from funext he]
    exact e.isInducing.comp isInducing_mk
  refine ⟨f.toHomeomorphOfIsInducing hi, Homeomorph.ext ?_⟩
  exact surjective_mk.forall.mpr fun x ↦ he x

/-- Points whose fibre contains at least one other point. -/
def exceptional (X : Type*) [TopologicalSpace X] : Set X :=
  {x | ∃ y ≠ x, Inseparable x y}

private theorem maps_exceptional (f : X ≃ₜ X) : MapsTo f (exceptional X) (exceptional X) := by
  rintro x ⟨y, hn, hy⟩
  exact ⟨f y, f.injective.ne hn, hy.map f.continuous⟩

/-- The homeomorphism group is countable precisely when the multiplicity-preserving
group downstairs is countable and only finitely many points have a twin. -/
theorem countable_iff : CountableHomeomorphismGroup X ↔
    (exceptional X).Finite ∧
    Countable {e : SeparationQuotient X ≃ₜ SeparationQuotient X // Preserves e} := by
  let G := {e : SeparationQuotient X ≃ₜ SeparationQuotient X // Preserves e}
  let π : (X ≃ₜ X) → G := fun f ↦ ⟨descend f, preserves_descend f⟩
  constructor
  · intro h
    have := h.out
    refine ⟨HomeoGroups.finite_inseparable_points, Surjective.countable (f := π) ?_⟩
    intro e
    obtain ⟨f, hf⟩ := (lift_iff e.val).mpr e.property
    exact ⟨f, Subtype.ext hf⟩
  rintro ⟨he, hg⟩
  have := he.to_subtype
  let code : (X ≃ₜ X) → G × (exceptional X → exceptional X) :=
    fun f ↦ (π f, fun x ↦ ⟨f x, maps_exceptional f x.property⟩)
  suffices Injective code from ⟨this.countable⟩
  intro f g h
  have hfg : descend f = descend g := congrArg (fun p ↦ p.1.val) h
  ext x
  by_cases hx : x ∈ exceptional X
  · exact congrArg (fun p ↦ (p.2 ⟨x, hx⟩).val) h
  by_contra hne
  apply hx
  refine ⟨g.symm (f x), fun he ↦ hne (g.symm_apply_eq.mp he), ?_⟩
  have hh : Inseparable (g x) (f x) := mk_eq_mk.mp (congrArg (fun p ↦ p (mk x)) hfg.symm)
  simpa using hh.map g.symm.continuous

end TopologyByExample.QuotientLifts

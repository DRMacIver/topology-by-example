/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteDetection
public import TopologyByExample.Theorems.DendriteWeak
public import TopologyByExample.Theorems.DendriteFixed
import all TopologyByExample.Theorems.PeanoRecognitionFundamental
import all TopologyByExample.Theorems.PeanoRecognitionPinch
import TopologyByExample.Theorems.SingularHomologyHurewicz
import TopologyByExample.Spaces.Circle

/-!
# Recognising spaces without simple closed curves

In dimension at most one a circle retract is detected by the fundamental group
and by first homology. Its antipodal map also obstructs the fixed-point property.
Each converse follows for dendrites by contraction or by finite tree approximation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X]

private theorem fg_first_of_fg_pi [PathConnectedSpace X]
    [h : FinitelyGeneratedFundamentalGroupSpace X] :
    Module.Finite ℤ (SingularHomology ℤ X 1) := by
  let x := Classical.arbitrary X
  have := h.out x
  have : Group.FG (Group.Abelianization (FundamentalGroup X x)) :=
    Group.fg_of_surjective (Group.Abelianization.surjective_of _)
  have he : (SingularHomology ℤ X 1).isModule = AddCommGroup.toIntModule _ := Subsingleton.elim _ _
  rw [he]
  exact Module.Finite.iff_addGroup_fg.mpr (AddGroup.fg_iff_mul_fg.mpr
    (Group.fg_of_surjective (f := (hurewiczH1 x).toMonoidHom) (hurewiczH1 x).surjective))

section Separated

variable [T2Space X] [NormalSpace X] [DimAtMostOneSpace X]

/-- A circle retract would admit a self-map with no fixed point. -/
theorem no_circle_of_fpp [h : FixedPointProperty X] : NoSimpleClosedCurve X := by
  intro e he
  obtain ⟨r, hr⟩ := circle_extension (e.continuous.isClosedEmbedding he) (ContinuousMap.id Circle)
  obtain ⟨x, hx⟩ := h.out (fun x ↦ e (-(r x))) (e.continuous.comp r.continuous.neg)
  exact Circle.neg_ne_self _ ((hr _).symm.trans (congrArg r hx))

/-- An embedded circle would give an infinite fundamental group. -/
theorem no_circle_of_finite_pi [h : FiniteFundamentalGroupSpace X] : NoSimpleClosedCurve X := by
  intro e he
  obtain ⟨r, hr⟩ := circle_extension (e.continuous.isClosedEmbedding he) (ContinuousMap.id Circle)
  have hr' : r.comp e = ContinuousMap.id Circle := ContinuousMap.ext hr
  have hi : Injective (FundamentalGroup.map e 1) := by
    intro a b hab
    have ht (g : C(Circle, Circle)) (hg : g = ContinuousMap.id Circle)
        (ha : FundamentalGroup.map g 1 a = FundamentalGroup.map g 1 b) : a = b := by
      subst g
      exact (map_id _ _).symm.trans (ha.trans (map_id _ _))
    exact ht _ hr' (by rw [map_comp, map_comp, hab])
  have := h.out (e 1)
  have : Finite (FundamentalGroup Circle 1) := Finite.of_injective _ hi
  obtain ⟨i⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int 1
  have : Finite (Multiplicative ℤ) := Finite.of_surjective i i.surjective
  have : Finite ℤ := Finite.of_equiv _ Multiplicative.toAdd
  exact not_finite ℤ

/-- A space with finitely generated fundamental group has neighbourhoods without
simple closed curves, provided it is path connected. -/
theorem locally_no_circle_of_fg_pi [PathConnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] (x : X) :
    ∃ U ∈ 𝓝 x, NoSimpleClosedCurve U :=
  locally_no_circle_of_finite_first_homology ℤ fg_first_of_fg_pi x

private theorem subset_circle (e f : C(Circle, X)) (he : Injective e) (hf : Injective f)
    (hs : range f ⊆ range e) : range e ⊆ range f := by
  obtain ⟨r, hr⟩ := circle_extension (e.continuous.isClosedEmbedding he) (ContinuousMap.id Circle)
  let g := r.comp f
  have hi (z : Circle) : e (g z) = f z := by
    obtain ⟨w, hw⟩ := hs (mem_range_self z)
    change e (r (f z)) = f z
    rw [← hw, hr]
    rfl
  rintro _ ⟨z, rfl⟩
  by_contra hz
  have hm : z ∉ range g := by
    rintro ⟨t, rfl⟩
    exact hz ⟨t, (hi t).symm⟩
  obtain ⟨p, hp⟩ := extend_argument (isCompact_range g.continuous).isClosed hm
  refine Circle.not_injective_of_continuous (p ∘ g) (p.continuous.comp g.continuous) ?_
  intro a b hab
  have hg : g a = g b := (hp _ (mem_range_self a)).symm.trans
    ((congrArg Circle.exp hab).trans (hp _ (mem_range_self b)))
  exact hf ((hi a).symm.trans ((congrArg e hg).trans (hi b)))

/-- In a path connected space of dimension at most one with abelian fundamental
group any two embedded circles have the same image. -/
theorem circles_equal [PathConnectedSpace X] [AbelianFundamentalGroupSpace X]
    (e f : C(Circle, X)) (he : Injective e) (hf : Injective f) : range e = range f := by
  rcases circles_comparable e f he hf with h | h
  · exact Subset.antisymm h (subset_circle f e hf he h)
  exact Subset.antisymm (subset_circle e f he hf h) h

/-- An abelian fundamental group precludes arbitrarily small circles. -/
theorem locally_no_circle_of_abelian [PathConnectedSpace X] [AbelianFundamentalGroupSpace X]
    (x : X) : ∃ U ∈ 𝓝 x, NoSimpleClosedCurve U := by
  by_cases hc : ∃ e : C(Circle, X), Injective e
  · obtain ⟨e, he⟩ := hc
    obtain ⟨z, hz⟩ : ∃ z, e z ≠ x := by
      by_contra! hn
      exact Circle.neg_ne_self 1 (he ((hn _).trans (hn _).symm))
    refine ⟨{e z}ᶜ, isClosed_singleton.isOpen_compl.mem_nhds hz.symm, fun f hf ↦ ?_⟩
    let g := (ContinuousMap.subtypeVal ({e z}ᶜ : Set X)).comp f
    have hg := circles_equal e g he (Subtype.val_injective.comp hf)
    obtain ⟨t, ht⟩ : e z ∈ range g := hg ▸ mem_range_self z
    exact (f t).property ht
  exact ⟨univ, Filter.univ_mem, fun f hf ↦ hc
    ⟨(ContinuousMap.subtypeVal univ).comp f, Subtype.val_injective.comp hf⟩⟩

end Separated

end TopologyByExample.PolishSpaces

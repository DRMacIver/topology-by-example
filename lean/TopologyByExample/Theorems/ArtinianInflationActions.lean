/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianInflation
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.RigidT0
import all TopologyByExample.Theorems.FiberBounds
import all TopologyByExample.Theorems.InseparableActions

/-!
# Homeomorphisms of spaces presented by indiscrete fibres

The homeomorphisms of the base that lift are exactly those preserving the
cardinalities. Any such map has a lift whose only fixed points belong to
singleton fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.IndiscreteFibres

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

variable (h : IndiscreteFibres m p)

include h

private theorem match_fibres (x z : X) (hx : m x = m z) :
    ∃ e : {y // p y = x} ≃ {y // p y = z},
      ∀ y, (e y).val = y.val → m x = 1 := by
  by_cases h₁ : x = z
  · subst z
    by_cases h₂ : m x = 1
    · exact ⟨Equiv.refl _, fun _ _ ↦ h₂⟩
    have : Nontrivial {y // p y = x} :=
      not_subsingleton_iff_nontrivial.mp (mt (h.singleton_iff x).mpr h₂)
    obtain ⟨e, he⟩ := HomeoGroups.exists_derangement {y // p y = x}
    exact ⟨e, fun y hy ↦ False.elim (he y (Subtype.ext hy))⟩
  rw [← h.size x, ← h.size z] at hx
  obtain ⟨e⟩ := Cardinal.eq.mp hx
  exact ⟨e, fun y hy ↦ False.elim
    (h₁ (y.property.symm.trans ((congrArg p hy).symm.trans (e y).property)))⟩

/-- A size-preserving homeomorphism lifts. Fixed points of the lift
can all be taken in singleton fibres. -/
theorem lift (d : X ≃ₜ X) (hd : ∀ x, m x = m (d x)) :
    ∃ e : Y ≃ₜ Y, (∀ y, p (e y) = d (p y)) ∧ ∀ y, e y = y → m (p y) = 1 := by
  choose f hf using fun x ↦ h.match_fibres x (d x) (hd x)
  let g := Equiv.sigmaFiberEquiv p
  let e := g.symm.trans ((Equiv.sigmaCongr d.toEquiv f).trans g)
  have he (y : Y) : p (e y) = d (p y) := (f (p y) ⟨y, rfl⟩).property
  have hi (y : Y) : p (e.symm y) = d.symm (p y) := by
    apply d.injective
    rw [← he, e.apply_symm_apply, d.apply_symm_apply]
  have hc : Continuous e := h.inducing.continuous_iff.mpr <| by
    rw [show p ∘ e = d ∘ p from funext he]
    exact d.continuous.comp h.inducing.continuous
  have hs : Continuous e.symm := h.inducing.continuous_iff.mpr <| by
    rw [show p ∘ e.symm = d.symm ∘ p from funext hi]
    exact d.symm.continuous.comp h.inducing.continuous
  exact ⟨⟨e, hc, hs⟩, he, fun y hy ↦ hf _ ⟨y, rfl⟩ hy⟩

variable [T0Space X]

/-- Every homeomorphism descends to a size-preserving homeomorphism of the base. -/
theorem descend (e : Y ≃ₜ Y) :
    ∃ d : X ≃ₜ X, (∀ y, p (e y) = d (p y)) ∧ ∀ x, m x = m (d x) := by
  obtain ⟨s, hs, hr⟩ := h.exists_section
  have aux (f : Y ≃ₜ Y) (y : Y) : p (f (s (p y))) = p (f y) :=
    h.inseparable_iff.mp ((h.inseparable_iff.mpr (hr _)).map f.continuous)
  let d : X ≃ₜ X := {
    toFun := p ∘ e ∘ s
    invFun := p ∘ e.symm ∘ s
    left_inv := fun x ↦ by simp only [comp_apply, aux, e.symm_apply_apply, hr x]
    right_inv := fun x ↦ by simp only [comp_apply, aux, e.apply_symm_apply, hr x]
    continuous_toFun := h.inducing.continuous.comp (e.continuous.comp hs)
    continuous_invFun := h.inducing.continuous.comp (e.symm.continuous.comp hs)
  }
  have hd (y : Y) : p (e y) = d (p y) := (aux e y).symm
  refine ⟨d, hd, fun x ↦ ?_⟩
  rw [← h.size x, ← h.size (d x)]
  exact mk_congr (e.toEquiv.subtypeEquiv fun y ↦ by
    change p y = x ↔ p (e y) = d x
    rw [hd, d.injective.eq_iff])

/-- Every homeomorphism of the total space has a fixed point precisely
when every size-preserving homeomorphism fixes a singleton fibre. -/
theorem hfpp_iff :
    HomeomorphismFixedPointProperty Y ↔
      ∀ d : X ≃ₜ X, (∀ x, m x = m (d x)) → ∃ x, d x = x ∧ m x = 1 := by
  constructor
  · intro hh d hd
    obtain ⟨e, he, hfix⟩ := h.lift d hd
    obtain ⟨y, hy⟩ := hh.out e
    exact ⟨p y, (he y).symm.trans (congrArg p hy), hfix y hy⟩
  intro hh
  constructor
  intro e
  obtain ⟨d, hd, hm⟩ := h.descend e
  obtain ⟨x, hx, h₁⟩ := hh d hm
  obtain ⟨y, hy⟩ := h.surjective x
  have := (h.singleton_iff x).mp h₁
  have he : p (e y) = x := by rw [hd, hy, hx]
  exact ⟨y, congrArg Subtype.val
    (Subsingleton.elim (⟨e y, he⟩ : {z // p z = x}) ⟨y, hy⟩)⟩

/-- The total space is homogeneous exactly for a homogeneous base with
constant positive fibre size. -/
theorem homogeneous_iff :
    HomogeneousSpace Y ↔ HomogeneousSpace X ∧ ∀ x z, m x = m z := by
  classical
  constructor
  · intro hh
    have aux (x z : X) : ∃ d : X ≃ₜ X, d x = z ∧ m x = m z := by
      obtain ⟨y, rfl⟩ := h.surjective x
      obtain ⟨w, rfl⟩ := h.surjective z
      obtain ⟨e, he⟩ := hh.out y w
      obtain ⟨d, hd, hm⟩ := h.descend e
      have hx := (hd y).symm.trans (congrArg p he)
      exact ⟨d, hx, (hm _).trans (congrArg m hx)⟩
    exact ⟨⟨fun x z ↦ ⟨_, (aux x z).choose_spec.1⟩⟩, fun x z ↦ (aux x z).choose_spec.2⟩
  rintro ⟨hh, hm⟩
  constructor
  intro y z
  obtain ⟨d, hd⟩ := hh.out (p y) (p z)
  obtain ⟨e, he, -⟩ := h.lift d (fun x ↦ hm x _)
  let f := RigidT0.swapHomeomorph (h.inseparable_iff.mpr ((he y).trans hd))
  exact ⟨e.trans f, Equiv.swap_apply_left _ _⟩

/-- A single infinite fibre suffices for noncommuting homeomorphisms
and a homeomorphism of infinite order. -/
theorem infinite_actions {x : X} (hx : ℵ₀ ≤ m x) :
    ¬AbelianHomeomorphismGroup Y ∧ ¬TorsionHomeomorphismGroup Y := by
  obtain ⟨y, rfl⟩ := h.surjective x
  have hn : ¬Finite (HomeoGroups.Fiber (𝓝 y)) := by
    intro hf
    let f : {z // p z = p y} → HomeoGroups.Fiber (𝓝 y) :=
      fun z ↦ ⟨z.val, h.inseparable_iff.mpr z.property⟩
    have he := Finite.of_injective f fun _ _ e ↦
      Subtype.ext (congrArg (fun z : HomeoGroups.Fiber (𝓝 y) ↦ z.val) e)
    rw [← h.size] at hx
    exact hx.not_gt (mk_lt_aleph0_iff.mpr he)
  exact ⟨fun _ ↦ hn (HomeoGroups.finite_fiber_abelian _),
    fun _ ↦ hn (HomeoGroups.finite_fiber_torsion _)⟩

/-- Preserving the singleton fibres and the equality pattern of fibre
sizes preserves homogeneity and the homeomorphism fixed-point property. -/
theorem change_sizes {Z : Type u} [TopologicalSpace Z] {n : X → Cardinal.{u}} {q : Z → X}
    (k : IndiscreteFibres n q) (hs : ∀ x, m x = 1 ↔ n x = 1)
    (he : ∀ x z, m x = m z ↔ n x = n z) :
    (HomeomorphismFixedPointProperty Y ↔ HomeomorphismFixedPointProperty Z) ∧
      (HomogeneousSpace Y ↔ HomogeneousSpace Z) := by
  simp only [h.hfpp_iff, k.hfpp_iff, h.homogeneous_iff, k.homogeneous_iff, he, hs,
    iff_self, and_self]

end TopologyByExample.IndiscreteFibres

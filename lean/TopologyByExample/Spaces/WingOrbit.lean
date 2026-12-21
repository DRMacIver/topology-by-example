/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.OrderedOrbitCounts

/-!
# Orbits of two open wings over a closed base

Homeomorphisms compatible with the projection act on both wings and the
base while fixing the poles. For the identity projection every homeomorphism
acts this way, so finitely many orbits suffice on the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.DoubleRay

open Space

variable {X W : Type} [TopologicalSpace X] [TopologicalSpace W] {q : Link W X}

private def act (e : W ≃ₜ W) (f : X ≃ₜ X) : Space q → Space q
  | base x => base (f x)
  | wing b w => wing b (e w)
  | pole b i => pole b i

private theorem continuous_act (e : W ≃ₜ W) (f : X ≃ₜ X)
    (h : ∀ w, q.map (e w) = f (q.map w)) : Continuous (act (q := q) e f) := by
  apply continuous_def.mpr
  intro U hu
  refine ⟨hu.1.preimage f.continuous, fun b ↦ (hu.2.1 b).preimage e.continuous,
    fun w hw b ↦ hu.2.2.1 (e w) ?_ b, fun b i hi z hz ↦ cap_sub hu hi ?_⟩
  · rw [h]
    exact hw
  · rcases hz with (⟨w, rfl⟩ | ⟨j, rfl⟩)
    · exact .inl ⟨e w, rfl⟩
    · exact .inr ⟨j, rfl⟩

/-- Act on both wings and the base by homeomorphisms commuting with the projection. -/
def liftPair (e : W ≃ₜ W) (f : X ≃ₜ X) (h : ∀ w, q.map (e w) = f (q.map w)) :
    Space q ≃ₜ Space q where
  toFun := act e f
  invFun := act e.symm f.symm
  left_inv z := by cases z <;> simp [act]
  right_inv z := by cases z <;> simp [act]
  continuous_toFun := continuous_act e f h
  continuous_invFun := continuous_act e.symm f.symm fun w ↦ by
    rw [← f.injective.eq_iff, Homeomorph.apply_symm_apply, ← h, Homeomorph.apply_symm_apply]

/-- A finite set meeting every orbit of the compatible homeomorphisms on one wing
also supplies representatives on the other wing and on the base. -/
theorem finitelyManyOrbits_of_compatible (q : Link W X) {S : Set W} (hs : S.Finite)
    (h : ∀ w, ∃ s ∈ S, ∃ (e : W ≃ₜ W) (f : X ≃ₜ X),
      (∀ y, q.map (e y) = f (q.map y)) ∧ e s = w) :
    FinitelyManyOrbitsSpace (Space q) := by
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨(base ∘ q.map) '' S ∪ (⋃ b, wing b '' S) ∪ ⋃ b, range (pole b),
    ((hs.image _).union (finite_iUnion fun _ ↦ hs.image _)).union
      (finite_iUnion fun _ ↦ finite_range _), ?_⟩
  rintro (x | ⟨b, w⟩ | ⟨b, i⟩)
  · obtain ⟨w, rfl⟩ := q.onto x
    obtain ⟨s, hs', e, f, he, rfl⟩ := h w
    refine ⟨base (q.map s), .inl (.inl (mem_image_of_mem _ hs')), liftPair e f he, ?_⟩
    exact congrArg base (he s).symm
  · obtain ⟨s, hs', e, f, he, rfl⟩ := h w
    exact ⟨wing b s, .inl (.inr (mem_iUnion.mpr ⟨b, mem_image_of_mem _ hs'⟩)),
      liftPair e f he, rfl⟩
  · exact ⟨pole b i, .inr (mem_iUnion.mpr ⟨b, mem_range_self i⟩), Homeomorph.refl _, rfl⟩

/-- The two open copies with paired poles preserve finiteness of the orbit set. -/
theorem finitelyManyOrbits_refl [FinitelyManyOrbitsSpace X] :
    FinitelyManyOrbitsSpace (Space (Link.refl X)) := by
  obtain ⟨S, hs, h⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  apply finitelyManyOrbits_of_compatible _ hs
  intro x
  obtain ⟨s, hs', e, he⟩ := h x
  exact ⟨s, hs', e, e, fun _ ↦ rfl, he⟩

/-- The least point and an interior point on each copy, together with the four poles,
meet every orbit of the extension of the long ray. -/
theorem Long.finitelyManyOrbits : FinitelyManyOrbitsSpace (Space (Link.refl LongRay)) := by
  have := LongRay.finitelyManyOrbits
  exact finitelyManyOrbits_refl

end TopologyByExample.DoubleRay

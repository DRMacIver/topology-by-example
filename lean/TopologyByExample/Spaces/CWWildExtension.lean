/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWWildOrbits
import all TopologyByExample.Spaces.CWWildOrbits

/-!
# A summand without cut points retains its distinct orbits

Suppose a homeomorphism of a wedge takes a point of the second summand
to a point of that summand away from the vertex. The image of the second
summand remains connected after removing the vertex, so it cannot meet
the opposite punctured summand. Its image of the vertex is a cut point,
which must therefore be the vertex itself.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Wild

open Set WedgeAt

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T1Space X] [T1Space Y]
  [PreconnectedSpace X] [PreconnectedSpace Y] [Nontrivial X] [Nontrivial Y] {x : X} {y : Y}
  (hy : ∀ z : Y, IsPreconnected ({z}ᶜ : Set Y))

include hy in
private theorem fixes_of_right (e : WedgeAt X Y x y ≃ₜ WedgeAt X Y x y)
    {u v : Y} (he : e (inr u) = inr v) (hv : v ≠ y) : e glue = glue := by
  rcases glue_cut e with h | ⟨a, ha, hcut⟩ | ⟨b, _, hcut⟩
  · exact h
  · by_contra hn
    let f : Y → WedgeAt X Y x y := fun z ↦ e (inr z)
    have hf : Function.Injective f := e.injective.comp inr_injective
    let S := f ⁻¹' {glue}ᶜ
    have hs : IsPreconnected S := by
      by_cases hg : glue ∈ range f
      · obtain ⟨z, hz⟩ := hg
        have hS : S = {z}ᶜ := by
          ext p
          change (f p ≠ glue) ↔ p ≠ z
          rw [← hz, hf.ne_iff]
        exact hS.symm ▸ hy z
      · have hS : S = univ := eq_univ_of_forall fun p hp ↦ hg ⟨p, hp⟩
        rw [hS]
        exact isPreconnected_univ
    have hi := hs.image f (e.continuous.comp WedgeAt.continuous_inr).continuousOn
    have hsub : f '' S ⊆ L x y ∪ R x y := by
      rw [sides]
      exact image_preimage_subset _ _
    have hu : u ∈ S := fun h ↦ hv (inr_injective ((he.symm.trans h).trans inr_base.symm))
    have hr := hi.subset_right_of_subset_union openL openR disjoint hsub
      ⟨inr v, ⟨u, hu, he⟩, v, hv, rfl⟩
    have hfy : f y = inl a := (congrArg e inr_base).trans ha
    have hyS : y ∈ S := fun h ↦ hn ((congrArg e inr_base).symm.trans h)
    have hal : inl a ∈ L x y := ⟨a, fun h ↦ hn (ha.trans (h ▸ inl_base)), rfl⟩
    exact Set.disjoint_left.mp disjoint hal (hr ⟨y, hyS, hfy⟩)
  · exact (hcut (hy b)).elim

include hy in
/-- A summand without cut points and with infinitely many homeomorphism orbits
forces infinitely many orbits in the wedge. -/
theorem infinite_of_no_cut_right (hinf : ¬FinitelyManyOrbitsSpace Y) :
    ¬FinitelyManyOrbitsSpace (WedgeAt X Y x y) := by
  intro h
  have := h.out
  let F : Quotient (homeoOrbitSetoid Y) → Quotient (homeoOrbitSetoid (WedgeAt X Y x y)) :=
    fun q ↦ Quotient.mk _ (inr q.out)
  apply hinf
  refine ⟨Finite.of_injective F ?_⟩
  intro p q he
  obtain ⟨e, he⟩ := Quotient.exact he
  have hfix : e glue = glue := by
    by_cases hq : q.out = y
    · by_cases hp : p.out = y
      · rw [hp, hq, inr_base] at he
        exact he
      exact e.symm_apply_eq.mp (fixes_of_right hy e.symm (e.symm_apply_eq.mpr he.symm) hp)
        |>.symm
    exact fixes_of_right hy e he hq
  have h' : Quotient.mk (homeoOrbitSetoid Y) p.out = Quotient.mk _ q.out :=
    Quotient.sound (restrict_orbit hy e hfix he)
  simpa only [Quotient.out_eq] using h'

end TopologyByExample.Wild

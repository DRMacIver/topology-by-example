/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Topology.Inseparable

/-!
# Intermediate coverings by subgroups of the deck group

Let `p : E → X` be a regular covering with deck group `G`, presented as a quotient covering
map. For a subgroup `H ≤ G`, the orbit space `E / H` is again a quotient of `E` by a
covering-space action, and the induced map `E / H → X` is injective near every point.

A map that is injective near every point reflects separation and specialization chains:
if the target is T₀, so is the source, and an injective chain of specializations in the
source maps to one in the target. If the target is finite, every point of the source has a
finite open neighbourhood. A regular covering of a finite space with finite deck group has
finite total space.

Quotients by covering-space actions are covering maps (Hatcher, *Algebraic Topology*,
Proposition 1.40, checked against the source). For coverings of finite spaces see Barmak,
*Algebraic Topology of Finite Topological Spaces and Applications*, §2.4 (not checked against
the source).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.FinitePoset

section LocallyInjective

variable {Y X : Type*} [TopologicalSpace Y] [TopologicalSpace X] {f : Y → X}

omit [TopologicalSpace X] in
/-- A map injective near every point identifies no point with one of its specializations. -/
theorem eq_of_specializes_of_locallyInjective (hf : ∀ y, ∃ U ∈ 𝓝 y, InjOn f U) {y y' : Y}
    (h : y ⤳ y') (he : f y = f y') : y = y' := by
  obtain ⟨U, hU, hinj⟩ := hf y'
  exact hinj (mem_of_mem_nhds (h hU)) (mem_of_mem_nhds hU) he

/-- A continuous map injective near every point to a T₀ space has a T₀ source. -/
theorem t0Space_of_locallyInjective [T0Space X] (hc : Continuous f)
    (hf : ∀ y, ∃ U ∈ 𝓝 y, InjOn f U) : T0Space Y :=
  (t0Space_iff_inseparable Y).mpr fun _ _ h ↦
    eq_of_specializes_of_locallyInjective hf h.specializes (h.map hc).eq

omit [TopologicalSpace X] in
/-- A map injective near every point is injective on every injective chain of
specializations. -/
theorem injective_comp_of_locallyInjective (hf : ∀ y, ∃ U ∈ 𝓝 y, InjOn f U) {k : ℕ}
    {c : Fin k → Y} (hinj : Function.Injective c)
    (hchain : ∀ i j, i ≤ j → c j ⤳ c i) : Function.Injective (f ∘ c) := by
  intro i j hij
  rcases le_total i j with h | h
  · exact hinj (eq_of_specializes_of_locallyInjective hf (hchain i j h) hij.symm).symm
  · exact hinj (eq_of_specializes_of_locallyInjective hf (hchain j i h) hij)

omit [TopologicalSpace X] in
/-- If the target is finite, every point has a finite open neighbourhood. -/
theorem exists_finite_open_of_locallyInjective [Finite X] (hf : ∀ y, ∃ U ∈ 𝓝 y, InjOn f U)
    (y : Y) : ∃ V : Set Y, IsOpen V ∧ y ∈ V ∧ V.Finite := by
  obtain ⟨U, hU, hinj⟩ := hf y
  exact ⟨interior U, isOpen_interior, mem_interior_iff_mem_nhds.mpr hU,
    Set.Finite.of_finite_image (Set.toFinite _) (hinj.mono interior_subset)⟩

end LocallyInjective

section SubgroupQuotient

variable {E X : Type*} [TopologicalSpace E] [TopologicalSpace X] {G : Type*} [Group G]
  [MulAction G E] {p : E → X}

/-- The quotient of the total space of a regular covering by a subgroup of the deck group is a
regular covering with that subgroup as deck group. -/
theorem isQuotientCoveringMap_subgroup (hp : IsQuotientCoveringMap p G) (H : Subgroup G) :
    IsQuotientCoveringMap (Quotient.mk (MulAction.orbitRel H E)) H where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul h := hp.continuous_const_smul (h : G)
  apply_eq_iff_mem_orbit := Quotient.eq
  disjoint e := by
    obtain ⟨U, hU, hdisj⟩ := hp.disjoint e
    exact ⟨U, hU, fun h hh ↦ Subtype.ext (hdisj (h : G) hh)⟩

/-- The map from an intermediate covering to the base. -/
def subgroupQuotientProj (hp : IsQuotientCoveringMap p G) (H : Subgroup G) :
    Quotient (MulAction.orbitRel H E) → X :=
  Quotient.lift p fun _ _ h ↦ by
    obtain ⟨g, rfl⟩ := h
    exact hp.map_smul (g : G)

@[simp]
theorem subgroupQuotientProj_mk (hp : IsQuotientCoveringMap p G) (H : Subgroup G) (e : E) :
    subgroupQuotientProj hp H (Quotient.mk _ e) = p e :=
  rfl

theorem continuous_subgroupQuotientProj (hp : IsQuotientCoveringMap p G) (H : Subgroup G) :
    Continuous (subgroupQuotientProj hp H) :=
  hp.continuous.quotient_lift _

/-- The map from an intermediate covering to the base is injective near every point. -/
theorem subgroupQuotientProj_locallyInjective (hp : IsQuotientCoveringMap p G)
    (H : Subgroup G) (y : Quotient (MulAction.orbitRel H E)) :
    ∃ V ∈ 𝓝 y, InjOn (subgroupQuotientProj hp H) V := by
  obtain ⟨e, rfl⟩ := Quotient.exists_rep y
  obtain ⟨U, hU, hdisj⟩ := hp.disjoint e
  have hq := (isQuotientCoveringMap_subgroup hp H).isCoveringMap.isOpenMap
  refine ⟨Quotient.mk _ '' interior U, hq.image_mem_nhds (interior_mem_nhds.mpr hU), ?_⟩
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hab
  obtain ⟨g, rfl⟩ := hp.apply_eq_iff_mem_orbit.mp hab
  have hg : g = 1 := hdisj g ⟨g • b, ⟨b, interior_subset hb, rfl⟩, interior_subset ha⟩
  subst hg
  exact congrArg _ (one_smul G b)

/-- The total space of a regular covering of a finite space with finite deck group is
finite. -/
theorem finite_of_isQuotientCoveringMap [Finite G] [Finite X]
    (hp : IsQuotientCoveringMap p G) : Finite E := by
  let s := Function.surjInv hp.surjective
  refine Finite.of_surjective (fun gx : G × X ↦ gx.1 • s gx.2) fun e ↦ ?_
  obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp
    (show p e = p (s (p e)) from (Function.surjInv_eq hp.surjective (p e)).symm)
  exact ⟨(g, p e), hg⟩

end SubgroupQuotient

end TopologyByExample.FinitePoset

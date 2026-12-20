/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomogeneousCutStabilizers
public import TopologyByExample.Theorems.HomogeneousCutLine
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# Ordered pairs in regular analytic CDH spaces

We assume a regular space admitting a continuous surjection from a Polish space.
No homogeneity or separation assumption beyond regularity is needed for the
orbit formula.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomogeneousCut

variable {X : Type*} [TopologicalSpace X]

open OpenProblems.Solutions.CdhSeparation

variable {P : Type*} [TopologicalSpace P] [PolishSpace P]

/-- A regular homogeneous continuous image of a Polish space with a cut point is the line. -/
theorem analytic_line [T3Space X] [HomogeneousSpace X] [hc : HasCutPoint X]
    (g : P → X) (hg : Continuous g) (hs : Function.Surjective g) : Nonempty (X ≃ₜ ℝ) := by
  have := hs.denseRange.separableSpace hg
  obtain ⟨p, hp⟩ := hc.exists_point
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦
    hp (Set.Subsingleton.isPreconnected Set.subsingleton_of_subsingleton)
  apply line_of_connected_polish_image g hg
  · rw [hs.range_eq]
    exact isPreconnected_univ
  rw [hs.range_eq]
  exact nontrivial_univ

variable [RegularSpace X] [CountableDenseHomogeneousSpace X]

/-- Any component having a cut point in a regular analytic CDH space is the line. -/
theorem line_component (g : P → X) (hg : Continuous g) (hs : Function.Surjective g)
    (p : X) [HasCutPoint (connectedComponent p)] : Nonempty (connectedComponent p ≃ₜ ℝ) := by
  have := hs.denseRange.separableSpace hg
  have : T1Space X := t1_of_separable_cdh
  have := homogeneous_component p
  let := upgradeIsCompletelyMetrizable P
  let D := g ⁻¹' connectedComponent p
  have : PolishSpace D := (isClosed_connectedComponent.preimage hg).isGδ.polishSpace
  let f : D → connectedComponent p := fun z ↦ ⟨g z, z.property⟩
  apply analytic_line f ((hg.comp continuous_subtypeVal).subtype_mk _)
  rintro ⟨x, hx⟩
  obtain ⟨z, rfl⟩ := hs x
  exact ⟨⟨z, hx⟩, rfl⟩

/-- The point stabilizer orbits in a regular analytic CDH space, with no
homogeneity assumption. -/
theorem stabilizer_iff (g : P → X) (hg : Continuous g) (hs : Function.Surjective g)
    {p x y : X} (hxp : x ≠ p) (hyp : y ≠ p) :
    (∃ h : X ≃ₜ X, h p = p ∧ h x = y) ↔
      (∃ e : X ≃ₜ X, e x = y) ∧ (x ∈ connectedComponent p ↔ y ∈ connectedComponent p) := by
  have := hs.denseRange.separableSpace hg
  refine stabilizer_of_component ?_ hxp hyp
  intro hc
  obtain ⟨e⟩ := line_component g hg hs p
  exact (Homeomorph.stronglyTwoHomogeneousSpace_iff e).mpr HomeoGroups.real_stronglyTwoHomogeneous

/-- Two ordered pairs of distinct points are in the same orbit precisely when
each coordinate is and the component relation agrees. -/
theorem pairs_iff (g : P → X) (hg : Continuous g) (hs : Function.Surjective g)
    {a b c d : X} (hab : a ≠ b) (hcd : c ≠ d) :
    (∃ h : X ≃ₜ X, h a = c ∧ h b = d) ↔
      (∃ e : X ≃ₜ X, e a = c) ∧ (∃ e : X ≃ₜ X, e b = d) ∧
        (b ∈ connectedComponent a ↔ d ∈ connectedComponent c) := by
  constructor
  · rintro ⟨e, ha, hb⟩
    exact ⟨⟨e, ha⟩, ⟨e, hb⟩, by simpa [ha, hb] using (map_component_iff e b a).symm⟩
  rintro ⟨⟨e, rfl⟩, ⟨f, hf⟩, h⟩
  obtain ⟨k, hk, hk'⟩ := (stabilizer_iff g hg hs (e.injective.ne hab.symm) hcd.symm).mpr
    ⟨⟨e.symm.trans f, by rw [Homeomorph.trans_apply, e.symm_apply_apply, hf]⟩,
      (map_component_iff e b a).trans h⟩
  exact ⟨e.trans k, hk, hk'⟩

/-- Two points of a regular analytic CDH space can be interchanged whenever
a homeomorphism carries the first to the second. -/
theorem swap (g : P → X) (hg : Continuous g) (hs : Function.Surjective g)
    (x y : X) (e : X ≃ₜ X) (he : e x = y) : ∃ h : X ≃ₜ X, h x = y ∧ h y = x := by
  rcases eq_or_ne x y with rfl | hxy
  · exact ⟨Homeomorph.refl X, rfl, rfl⟩
  apply (pairs_iff g hg hs hxy hxy.symm).mpr
  exact ⟨⟨e, he⟩, ⟨e.symm, e.symm_apply_eq.mpr he.symm⟩, by
    rw [← connectedComponent_eq_iff_mem, ← connectedComponent_eq_iff_mem]
    exact eq_comm⟩

/-- Homogeneous regular analytic CDH spaces are bihomogeneous. -/
theorem bihomogeneous [HomogeneousSpace X]
    (g : P → X) (hg : Continuous g) (hs : Function.Surjective g) :
    BihomogeneousSpace X := by
  constructor
  intro x y
  obtain ⟨e, he⟩ := HomogeneousSpace.out x y
  exact swap g hg hs x y e he

/-- In regular analytic CDH spaces, transitivity on ordered distinct pairs
is equivalent to homogeneity together with connectedness or total disconnectedness. -/
theorem strongly_two_iff (g : P → X) (hg : Continuous g) (hs : Function.Surjective g) :
    StronglyTwoHomogeneousSpace X ↔
      HomogeneousSpace X ∧ (PreconnectedSpace X ∨ TotallyDisconnectedSpace X) := by
  constructor
  · intro h
    have : BihomogeneousSpace X := HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
    refine ⟨PolishSpaces.bihomogeneous_homogeneous, ?_⟩
    by_cases ht : TotallyDisconnectedSpace X
    · exact Or.inr ht
    rw [totallyDisconnectedSpace_iff_connectedComponent_singleton] at ht
    obtain ⟨x, hx⟩ := not_forall.mp ht
    obtain ⟨y, hy, hyx⟩ := Set.not_subset.mp (show ¬connectedComponent x ⊆ {x} from
      fun hsub ↦ hx (Subset.antisymm hsub (singleton_subset_iff.mpr mem_connectedComponent)))
    refine Or.inl (preconnectedSpace_iff_connectedComponent.mpr fun p ↦
      eq_univ_of_forall fun z ↦ ?_)
    rcases eq_or_ne p z with rfl | hpz
    · exact mem_connectedComponent
    obtain ⟨e, he, he'⟩ := h.out x y p z (Ne.symm hyx) hpz
    simpa [he, he'] using (map_component_iff e y x).mpr hy
  rintro ⟨hh, h⟩
  constructor
  intro a b c d hab hcd
  apply (pairs_iff g hg hs hab hcd).mpr
  refine ⟨hh.out a c, hh.out b d, ?_⟩
  rcases h with h | h
  · simp
  simp [connectedComponent_eq_singleton, hab.symm, hcd.symm]

/-- The connected case gives strong 2-homogeneity without a homogeneity
assumption, including for nonmetrizable regular analytic spaces. -/
theorem connected_strongly_two [PreconnectedSpace X]
    (g : P → X) (hg : Continuous g) (hs : Function.Surjective g) :
    StronglyTwoHomogeneousSpace X := by
  have := hs.denseRange.separableSpace hg
  refine (strongly_two_iff g hg hs).mpr ⟨⟨?_⟩, Or.inl inferInstance⟩
  intro x y
  obtain ⟨e, _, he⟩ := move_off ∅ isPreconnected_univ (by simp) (mem_univ x) (mem_univ y)
  exact ⟨e, he⟩

/-- Regular analytic CDH spaces with a cut point are locally connected. -/
theorem locallyConnected_of_cut [HasCutPoint X]
    (g : P → X) (hg : Continuous g) (hs : Function.Surjective g) :
    LocallyConnectedSpace X := by
  have := hs.denseRange.separableSpace hg
  have : T1Space X := t1_of_separable_cdh
  have : HomogeneousSpace X := by
    refine ⟨fun x y ↦ ?_⟩
    obtain ⟨e, _, he⟩ := move_off ∅ isPreconnected_univ (by simp) (mem_univ x) (mem_univ y)
    exact ⟨e, he⟩
  obtain ⟨e⟩ := analytic_line g hg hs
  exact (Homeomorph.locallyConnectedSpace_iff e).mpr inferInstance

end TopologyByExample.HomogeneousCut

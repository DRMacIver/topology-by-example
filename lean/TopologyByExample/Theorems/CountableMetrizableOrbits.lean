/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactOpenShifts
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SierpinskiRationals
public import TopologyByExample.Theorems.TinyBundle055
public import TopologyByExample.Theorems.TinyBundle027

/-!
# Orbits and homeomorphism groups of countable metrizable spaces

A nonempty countable metrizable space without isolated points is homeomorphic to `ℚ`. So the points
of a countable metrizable space with a neighbourhood free of isolated points form one orbit, and
such a point has a clopen neighbourhood homeomorphic to `ℚ`.

## Main statements

* `CountableMetrizable.finitelyManyOrbits_of_openOrbits`: a countable metrizable space with open
  orbits has finitely many orbits.
* `CountableMetrizable.compactSpace_of_compactOpen`: a countable metrizable space whose
  homeomorphism group is topological in the compact-open topology is compact or discrete.
* `CompactOpenShifts.compactSpace_of_scattered`: the same for scattered metrizable spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The isolated points of a scattered space are dense. -/
theorem dense_isolated_of_scattered [ScatteredSpace X] :
    Dense {x : X | IsOpen ({x} : Set X)} := by
  refine dense_iff_inter_open.mpr fun U hU hne ↦ ?_
  by_contra hn
  refine hne.ne_empty (ScatteredSpace.eq_empty_of_preperfect U fun x hx ↦ ?_)
  refine accPt_iff_nhds.mpr fun V hV ↦ ?_
  by_contra! hc
  obtain ⟨W, hWV, hW, hxW⟩ := mem_nhds_iff.mp hV
  refine hn ⟨x, hx, ?_⟩
  have : W ∩ U = {x} := subset_antisymm (fun y hy ↦ hc y ⟨hWV hy.1, hy.2⟩)
    (singleton_subset_iff.mpr ⟨hxW, hx⟩)
  exact (congrArg IsOpen this).mp (hW.inter hU)

/-- A scattered metrizable space whose homeomorphism group is topological in the compact-open
topology is compact or discrete. -/
theorem CompactOpenShifts.compactSpace_of_scattered [ScatteredSpace X] [MetrizableSpace X]
    [CompactOpenHomeoGroup X] (h : ¬ DiscreteTopology X) : CompactSpace X :=
  compactSpace_of_dense_isolated dense_isolated_of_scattered h

namespace CountableMetrizable

/-- A clopen set splits a space into a sum. -/
private theorem exists_split {W : Set X} (hW : IsClopen W) :
    ∃ e : W ⊕ ↥Wᶜ ≃ₜ X, ∀ x : W, e (.inl x) = x := by
  classical
  have hc : Continuous (Equiv.Set.sumCompl W) :=
    continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩
  have ho : IsOpenMap (Equiv.Set.sumCompl W) :=
    isOpenMap_sum.mpr ⟨hW.isOpen.isOpenMap_subtypeVal, hW.compl.isOpen.isOpenMap_subtypeVal⟩
  exact ⟨(Equiv.Set.sumCompl W).toHomeomorphOfContinuousOpen hc ho, fun _ ↦ rfl⟩

variable [Countable X] [MetrizableSpace X]

/-- A nonempty clopen set without isolated points is homeomorphic to `ℚ`. -/
private theorem homeomorph_rat {W : Set X} (hW : IsClopen W) (hne : W.Nonempty)
    (hi : ∀ x ∈ W, ¬ IsOpen ({x} : Set X)) : Nonempty (W ≃ₜ ℚ) := by
  have : Nonempty W := hne.to_subtype
  refine SierpinskiRationals.nonempty_homeomorph_rat fun x hx ↦ hi x x.prop ?_
  have := hW.isOpen.isOpenMap_subtypeVal _ hx
  rwa [image_singleton] at this

private theorem exists_clopen {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ W, IsClopen W ∧ x ∈ W ∧ W ⊆ U := by
  have := (isTopologicalBasis_isClopen (X := X)).mem_nhds_iff.mp (hU.mem_nhds hx)
  obtain ⟨W, hW, hxW, h⟩ := this
  exact ⟨W, hW, hxW, h⟩

/-- Two points with neighbourhoods free of isolated points are exchanged by a homeomorphism. -/
theorem exists_homeomorph {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUi : ∀ x ∈ U, ¬ IsOpen ({x} : Set X)) (hVi : ∀ x ∈ V, ¬ IsOpen ({x} : Set X)) {x y : X}
    (hx : x ∈ U) (hy : y ∈ V) : ∃ f : X ≃ₜ X, f x = y := by
  obtain ⟨A, hA, hxA, hAU⟩ := exists_clopen hU hx
  obtain ⟨B, hB, hyB, hBV⟩ := exists_clopen hV hy
  have hW := hA.union hB
  obtain ⟨g⟩ := homeomorph_rat hW ⟨x, .inl hxA⟩ fun z hz ↦
    hz.elim (fun h ↦ hUi z (hAU h)) fun h ↦ hVi z (hBV h)
  obtain ⟨e, he⟩ := exists_split hW
  let x' : ↥(A ∪ B) := ⟨x, .inl hxA⟩
  let y' : ↥(A ∪ B) := ⟨y, .inr hyB⟩
  let k : ↥(A ∪ B) ≃ₜ ↥(A ∪ B) := (g.trans (Homeomorph.addRight (g y' - g x'))).trans g.symm
  have hk : k x' = y' := by simp [k]
  refine ⟨(e.symm.trans (k.sumCongr (Homeomorph.refl _))).trans e, ?_⟩
  have h1 : e.symm x = .inl x' := by rw [Homeomorph.symm_apply_eq, he]
  change e ((k.sumCongr (Homeomorph.refl _)) (e.symm x)) = y
  rw [h1]
  change e (.inl (k x')) = y
  rw [hk, he]

/-- A countable metrizable space with open orbits has finitely many orbits. -/
theorem finitelyManyOrbits_of_openOrbits [OpenOrbitsSpace X] : FinitelyManyOrbitsSpace X := by
  classical
  have hiso (f : X ≃ₜ X) (x : X) : IsOpen ({f x} : Set X) ↔ IsOpen ({x} : Set X) := by
    rw [← image_singleton, f.isOpen_image]
  have key (x y : X) (h : IsOpen ({x} : Set X) ↔ IsOpen ({y} : Set X)) : ∃ f : X ≃ₜ X, f x = y := by
    by_cases hx : IsOpen ({x} : Set X)
    · exact ⟨HomeoGroups.isolatedSwap hx (h.mp hx), by simp⟩
    · refine exists_homeomorph (OpenOrbitsSpace.out x) (OpenOrbitsSpace.out y) ?_ ?_
        ⟨Homeomorph.refl X, rfl⟩ ⟨Homeomorph.refl X, rfl⟩
      · rintro _ ⟨f, rfl⟩
        rwa [hiso]
      · rintro _ ⟨f, rfl⟩
        rw [hiso]
        exact fun hy ↦ hx (h.mpr hy)
  refine ⟨Finite.of_injective (β := Prop)
    (Quotient.lift (fun x : X ↦ IsOpen ({x} : Set X)) ?_) ?_⟩
  · rintro x _ ⟨f, rfl⟩
    exact propext (hiso f x).symm
  · rintro ⟨x⟩ ⟨y⟩ h
    exact Quotient.sound (key x y (iff_of_eq h))

/-- A countable metrizable space whose homeomorphism group is topological in the compact-open
topology is compact or discrete. -/
theorem compactSpace_of_compactOpen [CompactOpenHomeoGroup X] (h : ¬ DiscreteTopology X) :
    CompactSpace X := by
  refine CompactOpenShifts.compactSpace_of_dense_isolated (dense_iff_inter_open.mpr
    fun U hU ⟨x, hx⟩ ↦ ?_) h
  by_contra hn
  obtain ⟨W, hW, hxW, hWU⟩ := exists_clopen hU hx
  obtain ⟨g⟩ := homeomorph_rat hW ⟨x, hxW⟩ fun z hz ho ↦ hn ⟨z, hWU hz, ho⟩
  obtain ⟨e, -⟩ := exists_split hW
  have h1 : CompactOpenHomeoGroup (W ⊕ ↥Wᶜ) :=
    (Homeomorph.compactOpenHomeoGroup_iff e).mpr inferInstance
  have h2 : CompactOpenHomeoGroup W := sum_compactOpenHomeoGroup_reflects_left (Y := ↥Wᶜ)
  exact HomeoGroups.rat_not_compactOpenHomeoGroup ((Homeomorph.compactOpenHomeoGroup_iff g).mp h2)

end CountableMetrizable

end TopologyByExample

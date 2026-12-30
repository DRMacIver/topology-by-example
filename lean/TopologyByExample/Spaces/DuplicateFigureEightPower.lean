/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlexandroffDuplicate
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Theorems.VolterraSpaces
import TopologyByExample.Spaces.RigidBouquetPlane

/-!
# Alexandroff duplicate of the continuum power of the figure-eight

A countable intersection of neighbourhoods of an inner point still
contains an outer point, thanks to the unused coordinates of the power.
Projection onto one coordinate exhibits the figure-eight as a retract.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

namespace AlexandroffDuplicate

variable {X J : Type*} [TopologicalSpace X] [T1Space X]

/-- If the base has no Gδ points, every nonempty Gδ in the duplicate
contains an isolated outer point. -/
theorem almostP_of_no_gdelta_points (h : ∀ x : X, ¬IsGδ ({x} : Set X)) :
    AlmostPSpace (AlexandroffDuplicate X) := by
  rintro A hA ⟨q, hq⟩
  suffices ∃ x, outer x ∈ A by
    obtain ⟨x, hx⟩ := this
    exact ⟨outer x, interior_maximal (singleton_subset_iff.mpr hx)
      (isOpen_singleton_outer x) (mem_singleton _)⟩
  induction q using induction with
  | outer x => exact ⟨x, hq⟩
  | inner x =>
    obtain ⟨U, hu, rfl⟩ := hA.eq_iInter_nat
    choose W hw hb using fun n ↦
      mem_nhds_inner_iff.mp ((hu n).mem_nhds (mem_iInter.mp hq n))
    choose V hv ho hx using fun n ↦ mem_nhds_iff.mp (hw n)
    by_contra ha
    apply h x
    have he : ⋂ n, V n = {x} := by
      refine eq_singleton_iff_unique_mem.mpr ⟨mem_iInter.mpr hx, fun y hy ↦ ?_⟩
      by_contra hyx
      exact ha ⟨y, mem_iInter.mpr fun n ↦
        hb n _ (hv n (mem_iInter.mp hy n)) (fun e ↦ hyx (outer_inj.mp e))⟩
    exact he ▸ IsGδ.iInter_of_isOpen ho

/-- A countable intersection of neighbourhoods in an uncountable power
leaves some coordinate unrestricted. -/
theorem almostP_of_power [Nontrivial X] [Uncountable J] :
    AlmostPSpace (AlexandroffDuplicate (J → X)) := by
  classical
  apply almostP_of_no_gdelta_points
  intro x hx
  obtain ⟨U, hu, he⟩ := hx.eq_iInter_nat
  have h : x ∈ ⋂ n, U n := he ▸ mem_singleton _
  choose F A hf hsub using fun n ↦ isOpen_pi_iff.mp (hu n) x (mem_iInter.mp h n)
  have hc : (⋃ n, (F n : Set J)).Countable :=
    countable_iUnion fun n ↦ (F n).finite_toSet.countable
  obtain ⟨j, hj⟩ : ∃ j, j ∉ ⋃ n, (F n : Set J) := by
    by_contra! hn
    exact not_countable (α := J) (countable_univ_iff.mp (hc.mono fun i _ ↦ hn i))
  obtain ⟨y, hy⟩ := exists_ne (x j)
  have hmem : Function.update x j y ∈ ⋂ n, U n := by
    refine mem_iInter.mpr fun n ↦ hsub n fun i hi ↦ ?_
    have hij : i ≠ j := fun e ↦ hj (mem_iUnion.mpr ⟨n, e ▸ hi⟩)
    simpa only [Function.update_of_ne hij] using (hf n i hi).2
  rw [← he, mem_singleton_iff] at hmem
  exact hy (by simpa using congrFun hmem j)

end AlexandroffDuplicate

namespace DuplicateFigureEightPower

open AlexandroffDuplicate

/-- The power is taken with the ordinary product topology before duplication. -/
abbrev Space := AlexandroffDuplicate (ℝ → FigureEight)

/-- The inner layer is nonempty. -/
theorem nonempty : Nonempty Space := Nonempty.map inner inferInstance

/-- The two copies of any point are distinct. -/
theorem nontrivial : Nontrivial Space := by
  let x : ℝ → FigureEight := fun _ ↦ Bouquet.center
  exact ⟨⟨inner x, outer x, inner_ne_outer _ _⟩⟩

/-- The duplicate of a compact power is compact. -/
theorem compactSpace : CompactSpace Space := by
  have := FigureEight.compactSpace
  infer_instance

/-- Every nonempty Gδ set has nonempty interior, since the power has uncountably many factors. -/
theorem almostP : AlmostPSpace Space := by
  have : Nontrivial FigureEight := Bouquet.nontrivial
  exact almostP_of_power

/-- The constant tuples in the inner layer form a retract. -/
theorem not_abelian : ¬AbelianFundamentalGroupSpace Space := by
  intro h
  let i : C(FigureEight, Space) :=
    ⟨fun x ↦ inner (fun _ ↦ x), continuous_inner.comp (continuous_pi fun _ ↦ continuous_id)⟩
  let r : C(Space, FigureEight) :=
    ⟨fun p ↦ fst p 0, (continuous_apply 0).comp continuous_fst⟩
  exact FigureEight.not_abelianFundamentalGroupSpace
    (abelianFundamentalGroupSpace_of_retract i r fun _ ↦ rfl)

end DuplicateFigureEightPower

end TopologyByExample

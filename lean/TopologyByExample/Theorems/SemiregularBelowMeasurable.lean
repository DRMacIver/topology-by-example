/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.NetworkMultiplicity
import Mathlib.Tactic.TypeStar

/-!
# Separating points by regular opens and bounding cardinality

Regular open sets are determined by their traces on a dense subset. When they
distinguish points, the space therefore embeds as a set into the double power set
of any dense subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.BelowMeasurable

/-- If regular opens distinguish points, two applications of power set closure suffice
to pass from a dense subset to the space. -/
theorem of_regularOpen_separation {X : Type*} [TopologicalSpace X] {D : Set X}
    (hd : Dense D) (hs : BelowMeasurable D)
    (h : ∀ x y : X, (∀ U : Set X, IsRegularOpen U → (x ∈ U ↔ y ∈ U)) → x = y) :
    BelowMeasurable X := by
  let B := {U : Set X | IsRegularOpen U}
  have hb : BelowMeasurable B := by
    apply of_le _ hs.powerset
    rw [mk_set]
    exact NetworkMultiplicity.regular_open_bound hd
  let f (x : X) : Set B := {U | x ∈ U.val}
  refine of_injective (f := f) ?_ hb.powerset
  intro x y he
  exact h x y fun U hu ↦ Set.ext_iff.mp he ⟨U, hu⟩

/-- In a semiregular T₀ space, membership in the regular open basis distinguishes points. -/
theorem of_t0_semiregular_dense {X : Type*} [TopologicalSpace X] [T0Space X]
    [SemiregularSpace X] {D : Set X} (hd : Dense D) (hs : BelowMeasurable D) :
    BelowMeasurable X := by
  have transfer {x y : X} (he : ∀ V : Set X, IsRegularOpen V → (x ∈ V ↔ y ∈ V))
      {U : Set X} (ho : IsOpen U) (hx : x ∈ U) : y ∈ U := by
    obtain ⟨V, hv, hxv, hsub⟩ :=
      SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open hx ho
    exact hsub ((he V hv).mp hxv)
  refine of_regularOpen_separation hd hs fun x y he ↦ ?_
  exact (inseparable_iff_forall_isOpen.mpr fun _ ho ↦
    ⟨transfer he ho, transfer (fun V hv ↦ (he V hv).symm) ho⟩).eq

/-- A semiregular T₀ space of density at most continuum has cardinality below every
measurable cardinal. -/
theorem of_t0_semiregular_density {X : Type*} [TopologicalSpace X] [T0Space X]
    [SemiregularSpace X] (h : Cardinals.density X ≤ 𝔠) : BelowMeasurable X := by
  obtain ⟨D, hd, hs⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  exact of_t0_semiregular_dense hd (two_continuum (hs.trans (cantor 𝔠).le))

/-- A semi-Hausdorff space of density at most continuum has cardinality below every
measurable cardinal. -/
theorem of_semiHausdorff_density {X : Type*} [TopologicalSpace X] [SemiHausdorffSpace X]
    (h : Cardinals.density X ≤ 𝔠) : BelowMeasurable X := by
  obtain ⟨D, hd, hs⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  refine of_regularOpen_separation hd (two_continuum (hs.trans (cantor 𝔠).le)) fun x y he ↦ ?_
  by_contra hn
  obtain ⟨U, hu, hx, hy⟩ := SemiHausdorffSpace.out hn
  exact hy ((he U hu).mp hx)

end TopologyByExample.BelowMeasurable

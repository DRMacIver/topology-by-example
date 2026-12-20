/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Order.Filter.AtTopBot.Finset
import Mathlib.Tactic.TypeStar

/-!
# The ultrafilter test for the way-below relation on opens

For an inclusion of sets, every open cover of the larger set has a finite subcover
of the smaller exactly when each ultrafilter carried by the smaller set has a limit
in the larger set. It suffices to test free ultrafilters. Neither set needs to be open.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {V U : Set X}

/-- For a way-below pair, each ultrafilter carried by the smaller set has a limit in
the larger set. -/
theorem WayBelowOpen.ultrafilter (h : WayBelowOpen V U) {p : Ultrafilter X} (hp : V ∈ p) :
    ∃ x ∈ U, p.toFilter ≤ 𝓝 x := by
  by_contra! hn
  let B := {W : Set X | IsOpen W ∧ W ∉ p}
  have hc : U ⊆ ⋃₀ B := by
    intro x hx
    have he : ∃ S ∈ 𝓝 x, S ∉ p := by
      by_contra! h'
      exact hn x hx fun _ hs ↦ h' _ hs
    obtain ⟨S, hs, hS⟩ := he
    obtain ⟨W, hw, ho, hW⟩ := mem_nhds_iff.mp hs
    exact ⟨W, ⟨ho, fun he ↦ hS (mem_of_superset he hw)⟩, hW⟩
  obtain ⟨F, hf, hfin, hcov⟩ := h.2 B (fun _ h ↦ h.1) hc
  obtain ⟨W, hw, hW⟩ :=
    (Ultrafilter.finite_sUnion_mem_iff hfin).mp (mem_of_superset hp hcov : ⋃₀ F ∈ p)
  exact (hf hw).2 hW

/-- In the ultrafilter test for a way-below inclusion it is enough to consider
free ultrafilters. A cover violating the conclusion yields a net avoiding each
finite subfamily and hence an ultrafilter with no suitable limit. -/
theorem WayBelowOpen.of_free_ultrafilter (h : V ⊆ U)
    (hu : ∀ p : Ultrafilter X, p.toFilter ≤ cofinite → V ∈ p → ∃ x ∈ U, p.toFilter ≤ 𝓝 x) :
    WayBelowOpen V U := by
  classical
  refine ⟨h, fun B ho hc ↦ ?_⟩
  by_contra! hn
  have H (I : Finset B) : ∃ x ∈ V, ∀ W ∈ I, x ∉ (W : Set X) := by
    have hi : Subtype.val '' (I : Set B) ⊆ B := image_subset_iff.mpr fun W _ ↦ W.property
    obtain ⟨x, hx, hm⟩ := not_subset.mp (hn _ hi (I.finite_toSet.image _))
    exact ⟨x, hx, fun W hw he ↦ hm ⟨_, ⟨W, hw, rfl⟩, he⟩⟩
  choose x hx hm using H
  let p := Ultrafilter.map x (Ultrafilter.of atTop)
  have hp : V ∈ p := Ultrafilter.of_le _ (Eventually.of_forall hx)
  have he : ∃ y ∈ U, p.toFilter ≤ 𝓝 y := by
    rcases p.le_cofinite_or_eq_pure with hf | ⟨y, hy⟩
    · exact hu p hf hp
    rw [hy] at hp ⊢
    exact ⟨y, h hp, pure_le_nhds y⟩
  obtain ⟨y, hy, hpy⟩ := he
  obtain ⟨W, hw, hyw⟩ := hc hy
  have hwp : W ∈ p := hpy ((ho W hw).mem_nhds hyw)
  have hwc : Wᶜ ∈ p := by
    apply Ultrafilter.of_le
    filter_upwards [eventually_finset_mem_atTop (⟨W, hw⟩ : B)] with I hi
    exact hm I _ hi
  exact (Ultrafilter.compl_mem_iff_notMem.mp hwc) hwp

/-- The ultrafilter test for the way-below relation on open sets, valid for arbitrary
inclusions as well. -/
theorem wayBelowOpen_iff_ultrafilter :
    WayBelowOpen V U ↔ V ⊆ U ∧ ∀ p : Ultrafilter X, V ∈ p → ∃ x ∈ U, p.toFilter ≤ 𝓝 x :=
  ⟨fun h ↦ ⟨h.1, fun _ ↦ h.ultrafilter⟩,
    fun h ↦ .of_free_ultrafilter h.1 fun p _ ↦ h.2 p⟩

end TopologyByExample

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteCellularity
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Regular open sets and orbits in nodec spaces

An open set differs from its regularisation only by a nowhere dense
set. A transposition preserving the regular opens and preserving the
status of singleton sets as nowhere dense is a homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

/-- An open set and its regularisation differ only on the frontier. -/
theorem regular_difference {U : Set X} (hu : IsOpen U) :
    IsNowhereDense (interior (closure U) \ U) := by
  have hm : IsNowhereDense (frontier U) := by
    rw [← frontier_compl]
    exact isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier hu.isClosed_compl)
  rw [hu.frontier_eq] at hm
  exact hm.mono (sdiff_subset_sdiff_left interior_subset)

private theorem same_regular_orbit (h : NodecSpace X) {x y : X}
    (hr : ∀ V : Set X, IsRegularOpen V → (x ∈ V ↔ y ∈ V))
    (hn : IsNowhereDense ({x} : Set X) ↔ IsNowhereDense ({y} : Set X)) :
    ∃ f : X ≃ₜ X, f x = y := by
  classical
  let e := Equiv.swap x y
  have hc : Continuous e := by
    refine ⟨fun U hu ↦ ?_⟩
    let R := interior (closure U)
    let D := R \ U
    have hd : IsNowhereDense D := regular_difference hu
    have he : e ⁻¹' R = R := by
      have ha := hr R (isRegularOpen_interior_closure _)
      ext z
      by_cases hx : z = x
      · subst z
        simpa [e] using ha.symm
      by_cases hy : z = y
      · subst z
        simpa [e] using ha
      simp [e, Equiv.swap_apply_of_ne_of_ne hx hy]
    have hm : IsNowhereDense (e ⁻¹' D) := by
      by_cases hx : IsNowhereDense ({x} : Set X)
      · apply ((hd.union hx).union (hn.mp hx)).mono
        intro z hz
        by_cases hz' : z = x
        · exact .inl (.inr hz')
        by_cases hz'' : z = y
        · exact .inr hz''
        exact .inl (.inl (by simpa [e, Equiv.swap_apply_of_ne_of_ne hz' hz''] using hz))
      apply hd.mono
      intro z hz
      by_cases hz' : z = x
      · subst z
        exact (hx (hn.mpr (hd.mono (singleton_subset_iff.mpr (by simpa [e] using hz))))).elim
      by_cases hz'' : z = y
      · subst z
        exact (hx (hd.mono (singleton_subset_iff.mpr (by simpa [e] using hz)))).elim
      simpa [e, Equiv.swap_apply_of_ne_of_ne hz' hz''] using hz
    have hU : R \ D = U := by
      rw [show D = R \ U from rfl, sdiff_sdiff_right_self]
      exact inter_eq_right.mpr (interior_maximal subset_closure hu)
    rw [← hU, preimage_sdiff, he]
    exact isOpen_interior.sdiff (h _ hm)
  exact ⟨⟨e, hc, hc⟩, Equiv.swap_apply_left x y⟩

/-- Countably many regular opens in a nodec space suffice for finitely
many orbits under the homeomorphism group. -/
theorem finite_orbits [CountablyManyRegularOpenSets X] (h : NodecSpace X) :
    FinitelyManyOrbitsSpace X := by
  let R := {V : Set X | IsRegularOpen V}
  have : Finite R := CountablyManyRegularOpenSets.finite.to_subtype
  let code (x : X) := ({V : R | x ∈ V.val}, IsNowhereDense ({x} : Set X))
  let g (r : range code) := r.property.choose
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨range g, finite_range _, fun x ↦ ⟨_, mem_range_self (f := g) ⟨code x, x, rfl⟩, ?_⟩⟩
  have he : code (g ⟨code x, x, rfl⟩) = code x :=
    (mem_range_self x : code x ∈ range code).choose_spec
  exact h.same_regular_orbit (fun V hv ↦ Set.ext_iff.mp (congrArg Prod.fst he) ⟨V, hv⟩)
    (iff_of_eq (congrArg Prod.snd he))

end TopologyByExample.NodecSpace

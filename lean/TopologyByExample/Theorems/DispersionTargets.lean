/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.SparseTwin081

/-!
# Countable dispersion sets and Markov strategies

With no closed points, hitting a dispersion set by open sets covers the
whole space. In an R₀ space each target of a Markov strategy accounts
for at most one point outside the dispersion set.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

open Set Topology

namespace TopologyByExample.DispersionTargets

variable {X : Type*} [TopologicalSpace X]

private theorem eq_of_specializes {x y : X} (h : x ⤳ y) {D : Set X}
    (hd : IsTotallyDisconnected D) (hx : x ∈ D) (hy : y ∈ D) : x = y := by
  have hp : IsPreconnected ({x, y} : Set X) := by
    apply (isPreconnected_singleton (x := x)).subset_closure (by simp)
    exact insert_subset (subset_closure (by simp))
      (singleton_subset_iff.2 (specializes_iff_mem_closure.mp h))
  exact hd _ (insert_subset hx (singleton_subset_iff.mpr hy)) hp (by simp) (by simp)

/-- Without closed points the open upper cones of a countable dispersion set cover. -/
theorem markov_of_dispersion_noClosed [HasCountableDispersionSet X] (h : ¬ HasClosedPoint X) :
    CoverGames.Wins .point .one .current X := by
  cases isEmpty_or_nonempty X with
  | inl e => exact CoverGames.markov_of_countable
  | inr e =>
    obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
    obtain ⟨a, ha⟩ := countable_iff_exists_subset_range.mp hc
    apply CoverGames.markov_of_sequence a
    intro x
    have aux : ∃ y ∈ D, x ⤳ y := by
      by_contra! hn
      have hx : x ∈ Dᶜ := fun h ↦ hn x h specializes_rfl
      apply h
      refine ⟨x, closure_eq_iff_isClosed.mp (subset_antisymm ?_ subset_closure)⟩
      intro y hy
      have hxy := specializes_iff_mem_closure.mpr hy
      exact (eq_of_specializes hxy hd hx (fun h ↦ hn y h hxy)).symm
    obtain ⟨y, hy, hxy⟩ := aux
    obtain ⟨n, rfl⟩ := ha hy
    exact ⟨n, specializes_iff_forall_open.mp hxy⟩

variable [R0Space X]

/-- In R₀ spaces every isolated point is closed. -/
theorem closed_of_isolated [HasIsolatedPoint X] : HasClosedPoint X := by
  obtain ⟨x, hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  refine ⟨x, closure_eq_iff_isClosed.mp (subset_antisymm ?_ subset_closure)⟩
  intro y hy
  exact specializes_iff_forall_open.mp
    (specializes_iff_mem_closure.mpr hy).inseparable.symm.specializes
    _ hx rfl

private theorem same_target {a x y : X} (hx : x ∈ nhdsKer {a}) (hy : y ∈ nhdsKer {a}) :
    Inseparable x y :=
  (mem_nhdsKer_singleton.mp hx).inseparable.trans (mem_nhdsKer_singleton.mp hy).inseparable.symm

/-- The neighbourhood kernels of the point targets form a countable network. -/
theorem network_of_markov (h : CoverGames.Wins .point .one .current X) : CountableNetwork X := by
  cases isEmpty_or_nonempty X with
  | inl e => exact CountableNetwork.of_countable
  | inr e =>
    obtain ⟨a, ha⟩ := CoverGames.pointTargets h
    refine ⟨⟨_, countable_range (fun n ↦ nhdsKer {a n}), fun x U ho hx ↦ ?_⟩⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (ha.symm ▸ mem_univ x)
    refine ⟨_, mem_range_self n, hn, fun y hy ↦ ?_⟩
    exact (inseparable_iff_forall_isOpen.mp (same_target hn hy) U ho).mp hx

/-- Each target meets the totally disconnected complement in at most one point. -/
theorem countable_of_markov_dispersion (h : CoverGames.Wins .point .one .current X)
    [HasCountableDispersionSet X] : Countable X := by
  cases isEmpty_or_nonempty X with
  | inl e => infer_instance
  | inr e =>
    obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
    obtain ⟨a, ha⟩ := CoverGames.pointTargets h
    have hp (n : ℕ) : (nhdsKer {a n} ∩ Dᶜ).Subsingleton :=
      fun _ hx _ hy ↦ eq_of_specializes (same_target hx.1 hy.1).specializes hd hx.2 hy.2
    apply countable_univ_iff.mp
    refine (hc.union (countable_iUnion fun n ↦ (hp n).countable)).mono fun x _ ↦ ?_
    by_cases hx : x ∈ D
    · exact Or.inl hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp (ha.symm ▸ mem_univ x)
    exact Or.inr (mem_iUnion.mpr ⟨n, hn, hx⟩)

end TopologyByExample.DispersionTargets

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.InfiniteSets
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The tower number under the continuum hypothesis

In a transitive model a tower has uncountable length, since a countable sequence which decreases
modulo finite sets has an infinite pseudointersection. The continuum hypothesis implies that there
is a tower of length `ω₁`, so `𝔱 = ℵ₁`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Every tower in `M` has uncountable length in `M`. -/
theorem not_isCountableIn_of_isTowerIn {κ T : ZFSet.{u}} (hκM : κ ∈ M) (hTM : T ∈ M)
    (hT : IsTowerIn M κ T) : ¬ IsCountableIn M κ := fun hc ↦ by
  obtain ⟨ho, -, hi, hd, hmax⟩ := hT
  obtain ⟨P, hP, hPi, hPd⟩ := exists_pseudointersection_of_decreasing hκM ho hc hTM hi
    fun β hβ γ hγ ↦ (hd γ (ho.mem_trans hγ hβ) β hβ hγ).1
  obtain ⟨α, hα, h⟩ := hmax P ((mem_powersetIn omega_mem).mpr ⟨hP, hPi.1⟩) hPi
  exact h (hPd α hα)

/-- Under `CH` every tower in `M` has length at least `𝔠`. -/
theorem chIn_implies_towerNumberEqContinuumIn (hCH : CHIn M) : TowerNumberEqContinuumIn M := by
  intro κ hκM hκOrd ⟨T, hTM, hT⟩
  have hunc : ¬ IsCountableIn M κ := not_isCountableIn_of_isTowerIn hκM hTM hT
  have h1sub : aleph1In M ⊆ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In (M := M)) hκOrd with hlt | rfl | hgt
    · exact hκOrd.isTransitive _ hlt
    · exact fun _ h => h
    · exact (hunc (isCountableIn_of_mem_aleph1In hgt)).elim
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    aleph1In_mem hκM hCH (hasInjectionIn_of_subset aleph1In_mem h1sub)

/-- `CH` implies `𝔱 = ℵ₁` inside `M`: a tower of length `ω₁` is built by recursion, along an
enumeration of the subsets of `ω`, so that no infinite set of the enumeration is a
pseudointersection. -/
theorem chIn_implies_towerNumberEqAleph1In (hCH : CHIn M) : TowerNumberEqAleph1In M := by
  have hB := powersetIn_mem (omega_mem (M := M))
  have hO := aleph1In_mem (M := M)
  obtain ⟨e, he, hef, hes⟩ := chIn_iff_hasSurjectionIn.mp hCH
  obtain ⟨T, hT, hTs⟩ := exists_ord_seq_of_step hO isOrdinal_aleph1In hB
    ((mem_powersetIn omega_mem).mpr ⟨omega_mem, subset_rfl⟩)
    (Step := fun α r y ↦ IsInfiniteSubOmega y ∧
      (∀ β ∈ α, AlmostSubset y (apply r β) ∧ ¬ AlmostSubset (apply r β) y) ∧
      (IsInfiniteSubOmega (apply e α) → ¬ AlmostSubset (apply e α) y))
    (by unfold IsInfiniteSubOmega AlmostSubset; zfdef) fun α hα r hr hrf hprev ↦ by
      have hd := dom_eq_of_isFunc hrf
      have ho := isOrdinal_aleph1In.mem hα
      obtain ⟨P, hP, hPi, hPr⟩ := exists_pseudointersection_of_decreasing (trans hO hα) ho
        (isCountableIn_of_mem_aleph1In hα) hr (fun β hβ ↦ (hprev β hβ).1) fun β hβ γ hγ ↦ by
          have h := ((hprev β hβ).2.1 γ hγ).1
          rwa [apply_restrict (isFunction_of_isFunc hrf) (hd ▸ ho.mem_trans hγ hβ) hγ] at h
      obtain ⟨Y₀, h₀, Y₁, h₁, hs₀, hs₁, hdis, hi₀, hi₁⟩ := exists_disjoint_infinite_split hP hPi
      -- one of the two parts of `P` is the next member of the tower
      have key {Y Z : ZFSet.{u}} (hY : Y ∈ M) (hYi : IsInfiniteSubOmega Y) (hYP : Y ⊆ P)
          (hZi : IsInfiniteSubOmega Z) (hZP : Z ⊆ P) (hYZ : Y ∩ Z = ∅)
          (h : IsInfiniteSubOmega (apply e α) → ¬ AlmostSubset (apply e α) Y) :
          ∃ y ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega y ∧
            (∀ β ∈ α, AlmostSubset y (apply r β) ∧ ¬ AlmostSubset (apply r β) y) ∧
            (IsInfiniteSubOmega (apply e α) → ¬ AlmostSubset (apply e α) y) := by
        refine ⟨Y, (mem_powersetIn omega_mem).mpr ⟨hY, hYi.1⟩, hYi, fun β hβ ↦
          ⟨(AlmostSubset.of_subset hYP).trans (hPr β hβ) hYi.1, fun h' ↦ ?_⟩, h⟩
        exact hZi.not_almostSubset_of_inter hYZ (((AlmostSubset.of_subset hZP).trans (hPr β hβ)
          hZi.1).trans h' hZi.1) (.of_subset subset_rfl)
      by_cases h : IsInfiniteSubOmega (apply e α) ∧ AlmostSubset (apply e α) Y₀
      · exact key h₁ hi₁ hs₁ hi₀ hs₀ ((ZFSet.ext fun _ ↦ by simp [and_comm]).trans hdis) fun hi ↦
          hi.not_almostSubset_of_inter hdis h.2
      · exact key h₀ hi₀ hs₀ hi₁ hs₁ hdis fun hi h' ↦ h ⟨hi, h'⟩
  obtain ⟨hTM, hTf⟩ := (mem_funsIn hO hB).mp hT
  refine ⟨T, hTM, isOrdinal_aleph1In, hTf, fun α hα ↦ (hTs α hα).1, fun α hα β hβ hαβ ↦ ?_,
    fun S hS hSi ↦ ?_⟩
  · have h := (hTs β hβ).2.1 α hαβ
    rwa [apply_restrict (isFunction_of_isFunc hTf) ((dom_eq_of_isFunc hTf).symm ▸ hα) hαβ] at h
  · obtain ⟨α, hα, hp⟩ := hes S hS
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hef) hp
    exact ⟨α, hα, (hTs α hα).2.2 hSi⟩

end TopologyByExample.Forcing

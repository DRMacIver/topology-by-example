/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.ShelahWeight.Endpoint
public import TopologyByExample.OpenProblems.Solutions.ShelahWeight.Cellularity
public import TopologyByExample.OpenProblems.Solutions.ShelahWeight.Powers
public import Mathlib.Topology.NatEmbedding

/-! # Reduction of the weight-power inequality to singular strong-limit spread attainment

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Order
open TopologyByExample.Cardinals
open TopologyByExample.OpenProblems.Solutions.ScottBool

namespace TopologyByExample.OpenProblems.Solutions.ShelahWeight

variable {X : Type} [TopologicalSpace X]

/-- Any discrete set has size at most the spread. -/
theorem mk_le_spread {D : Set X} (hd : IsDiscrete D) : #D ≤ spread X := by
  unfold spread
  refine (le_csSup (s := {κ : Cardinal | ∃ E : Set X, DiscreteTopology E ∧ #E = κ}) ?_
    ⟨D, isDiscrete_iff_discreteTopology.mp hd, rfl⟩).trans
    (le_max_right _ _)
  exact ⟨#X, by rintro _ ⟨E, _, rfl⟩; exact mk_set_le E⟩

variable [T2Space X] [Infinite X]

/-- Every cardinal strictly below the spread is bounded by a realized discrete size. -/
theorem discrete_cofinal {d : Cardinal} (h : d < spread X) :
    ∃ D : Set X, IsDiscrete D ∧ d ≤ #D := by
  by_cases hw : d ≤ ℵ₀
  · obtain ⟨D, hD, hd⟩ := exists_infinite_discreteTopology X
    exact ⟨D, isDiscrete_iff_discreteTopology.mpr hd, hw.trans (aleph0_le_mk_set.mpr hD)⟩
  by_contra! hn
  apply h.not_ge
  apply max_le (le_of_not_ge hw) (csSup_le ?_ ?_)
  · exact ⟨0, ∅, inferInstance, by simp⟩
  · rintro _ ⟨D, hd, rfl⟩
    exact (hn D (isDiscrete_iff_discreteTopology.mpr hd)).le

/-- The suprema of weight powers and of binary powers over discrete subspaces,
in the exact form needed for the open-set counting argument. -/
theorem weight_power_bound [LocallyCompactSpace X]
    (hSL : (spread X).IsSingular → (spread X).IsStrongLimit →
      ∃ E : Set X, IsDiscrete E ∧ spread X ≤ #E) :
    (⨆ D : {s : Set X // IsDiscrete s}, (weight X) ^ #D.val) ≤
      ⨆ E : {s : Set X // IsDiscrete s}, (2 : Cardinal) ^ #E.val := by
  classical
  let s := spread X
  let P := ⨆ E : {s : Set X // IsDiscrete s}, (2 : Cardinal) ^ #E.val
  have hωs : ℵ₀ ≤ s := aleph0_le_spread X
  have leP {E : Set X} (hE : IsDiscrete E) : (2 : Cardinal) ^ #E ≤ P :=
    le_ciSup bddAbove_of_small (⟨E, hE⟩ : {t : Set X // IsDiscrete t})
  by_cases hatt : ∃ E : Set X, IsDiscrete E ∧ s ≤ #E
  · obtain ⟨E, he, hsE⟩ := hatt
    exact ciSup_le' fun D ↦ (weight_pow_le_of_attained E (hωs.trans hsE)
      (fun F hf ↦ (mk_le_spread hf).trans hsE) D.val D.property).trans (leP he)
  have hds {D : Set X} (hd : IsDiscrete D) : #D < s :=
    lt_of_not_ge (fun h ↦ hatt ⟨D, hd, h⟩)
  have hcs (U : Set (RegOpen X)) (hu : U.Pairwise Disjoint) (hn : ∀ u ∈ U, u ≠ ⊥) : #U < s := by
    obtain ⟨D, hd, he⟩ := discrete_of_antichain U hu hn
    exact he ▸ hds hd
  have hω : ℵ₀ < s := by
    obtain ⟨D, hD, hd⟩ := exists_infinite_discreteTopology X
    exact (aleph0_le_mk_set.mpr hD).trans_lt (hds (isDiscrete_iff_discreteTopology.mpr hd))
  by_cases hr : s.IsRegular
  · let H := (2 : Cardinal) ^< s
    have hsH : s ≤ H := le_two_powerlt s
    have hp := powerlt_closed_of_regular hr hω
    have hw : weight X ≤ H := by
      by_contra! h
      obtain ⟨D, hd, hD⟩ := exists_discrete_of_regular (X := X) (succ H) s
        (isRegular_succ (hωs.trans hsH)) hr (hsH.trans_lt (lt_succ H)) (succ_le_of_lt h)
        hcs (fun θ hθ ↦ ⟨H, lt_succ _, hsH, le_of_lt_succ hθ, hp⟩)
      exact (hds hd).not_ge (hsH.trans ((le_succ H).trans hD))
    have hHP : H ≤ P := powerlt_le.mpr fun d hd ↦ by
      obtain ⟨D, hD, he⟩ := discrete_cofinal (X := X) hd
      exact (power_le_power_left two_ne_zero he).trans (leP hD)
    exact ciSup_le' fun D ↦ ((power_le_power_right hw).trans (hp _ (hds D.property))).trans hHP
  · have hs : s.IsSingular := ⟨hωs, fun h ↦ hr ⟨hωs, h.ge⟩⟩
    have hns : ¬ s.IsStrongPrelimit := fun hh ↦ hatt (hSL hs ⟨(aleph0_pos.trans_le hωs).ne', hh⟩)
    obtain ⟨t, hts, hst⟩ := not_isStrongPrelimit_iff.mp hns
    obtain ⟨c, hcs', hb⟩ := singular_cellularity_bound s hs hcs
    apply ciSup_le'
    intro D
    let d := max (max t c) (max ℵ₀ (#D.val))
    have hd : d < s := max_lt (max_lt hts hcs') (max_lt hω (hds D.property))
    obtain ⟨E, he, hdE⟩ := discrete_cofinal (X := X) hd
    have hcE : c ≤ #E := (le_max_right _ _).trans ((le_max_left _ _).trans hdE)
    have htE : t ≤ #E := (le_max_left _ _).trans ((le_max_left _ _).trans hdE)
    have hωE : ℵ₀ ≤ #E := (le_max_left _ _).trans ((le_max_right _ _).trans hdE)
    have hDE : #D.val ≤ #E := (le_max_right _ _).trans ((le_max_right _ _).trans hdE)
    have hsize := weight_le_two_pow_of_bounds (X := X) (#E) hωE
      (fun U hu hn ↦ (hb U hu hn).trans hcE)
      (fun F hf ↦ (hds hf).le.trans (hst.trans (power_le_power_left two_ne_zero htE)))
    apply (power_le_power_right hsize).trans
    rw [←power_mul]
    exact (power_le_power_left two_ne_zero (mul_le_of_le hωE le_rfl hDE)).trans (leP he)

end TopologyByExample.OpenProblems.Solutions.ShelahWeight

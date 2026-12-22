/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPointed
import Mathlib.Tactic.TypeStar

/-!
# Pointed contractions after adding minimal points

A retraction moving only minimal points upward preserves contractions
relative to each possible basepoint. The lift holds the chosen point
fixed on a closed singleton. At the exceptional point every open set
containing its value contains the larger value of the unmodified lift.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Contracts

open Set ContinuousMap FastCap

variable {X Y : Type*} [PartialOrder X] [PartialOrder Y] [TopologicalSpace X]
  [TopologicalSpace Y] [Topology.IsUpperSet X] [Topology.IsUpperSet Y]

/-- Lift a contraction relative to the projection of the selected point. -/
theorem of_minimal (d : ComparableRetraction Y X)
    (hup : ∀ z, z ≤ d.i (d.r z)) (hmin : ∀ z, d.i (d.r z) ≠ z → IsMin z) :
    Contracts Y ↔ Contracts X := by
  classical
  refine ⟨PointedContractions.all_of_retract d.equiv.invFun d.equiv.toFun d.fix, ?_⟩
  intro h y
  obtain ⟨H⟩ := h (d.r y)
  let s : Set Y := {z | z = y ∧ d.i (d.r y) ≠ y}
  have hs : IsOpen sᶜ := by
    apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    rintro z _ hz hn ⟨rfl, hne⟩
    exact hn ⟨le_antisymm hz (hmin _ hne hz), hne⟩
  let B : unitInterval × Y → Y := fun p ↦ d.i (H (p.1, d.r p.2))
  have hb : Continuous B :=
    d.equiv.invFun.continuous.comp (H.continuous.comp
      (continuous_fst.prodMk (d.equiv.toFun.continuous.comp continuous_snd)))
  have hby (t : unitInterval) : B (t, y) = d.i (d.r y) :=
    congrArg d.i (H.eq_fst t (mem_singleton _))
  let F : unitInterval × Y → Y := fun p ↦ if p.2 ∈ s then y else B p
  have hF : Continuous F := by
    apply continuous_def.mpr
    intro U hu
    apply isOpen_iff_mem_nhds.mpr
    rintro ⟨t, z⟩ hz
    change (if z ∈ s then y else B (t, z)) ∈ U at hz
    by_cases hsz : z ∈ s
    · rw [ite_eq_left hsz] at hz
      have hz' : B (t, z) ∈ U := by
        rw [hsz.1, hby]
        exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu (hup _) hz
      refine Filter.mem_of_superset ((hu.preimage hb).mem_nhds hz') ?_
      intro v hv
      change (if v.2 ∈ s then y else B v) ∈ U
      split
      · exact hz
      · exact hv
    rw [ite_eq_right hsz] at hz
    refine Filter.mem_of_superset (Filter.inter_mem ((hu.preimage hb).mem_nhds hz)
      ((hs.preimage continuous_snd).mem_nhds (show (t, z) ∈ Prod.snd ⁻¹' sᶜ from hsz))) ?_
    exact fun v hv ↦ show (if v.2 ∈ s then y else B v) ∈ U by
      rw [ite_eq_right (show v.2 ∉ s from hv.2)]
      exact hv.1
  have hFy (t : unitInterval) : F (t, y) = y := by
    simp only [F, hby, s, mem_ofPred_eq, true_and]
    split
    · rfl
    · exact not_not.mp (by assumption)
  let f (t : unitInterval) : C(Y, Y) := ⟨fun z ↦ F (t, z),
    hF.comp (continuous_const.prodMk continuous_id)⟩
  have h₀ : ∀ z, z ≤ f 0 z := by
    intro z
    change z ≤ (if z ∈ s then y else d.i (H (0, d.r z)))
    split
    · next hz => exact hz.1.le
    · rw [H.apply_zero]
      exact hup z
  have h₁ : ∀ z, y ≤ f 1 z := by
    intro z
    change y ≤ (if z ∈ s then y else d.i (H (1, d.r z)))
    split
    · exact le_rfl
    · rw [H.apply_one]
      exact hup y
  have hmid : HomotopicRel (f 0) (f 1) {y} :=
    ⟨⟨⟨⟨F, hF⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩, by
      rintro t _ rfl
      exact (hFy t).trans (hFy 0).symm⟩⟩
  exact ((homotopicRel_of_le (f := ContinuousMap.id Y) h₀).mono'
    (singleton_subset_iff.mpr (hFy 0).symm)).symm.trans (hmid.trans
      ((homotopicRel_of_le (f := ContinuousMap.const Y y) h₁).mono'
        (singleton_subset_iff.mpr (hFy 1).symm)))

end TopologyByExample.FinitePoset.Extended.Contracts

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitControl
public import TopologyByExample.Theorems.ArtinianFiniteUnitBeat
import Mathlib.Tactic.TypeStar

/-!
# Preserving pointed contractions under additions of leaves

To contract onto a leaf, keep it fixed while projecting all the other
leaves to their supports. Then lift a contraction fixing the support
of the chosen leaf. The last map has image in the two-point chain
consisting of the chosen leaf and its support.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended

open Set ContinuousMap FastCap Decoration

/-- Contractions relative to every possible choice of basepoint. -/
def Contracts (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x}

/-- A model for the 32 finite coordinates with three additional signs. -/
def Pointed (r : Slices.Row 32) (cut stab p : Bool) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (_ : Finite X) (_ : T0Space X),
    (∀ i, (coordinate i).holds X ↔ r i = true) ∧
    (HasCutPoint X ↔ cut = true) ∧ (Stabilizers X ↔ stab = true) ∧ (Contracts X ↔ p = true)

namespace Contracts

variable {X Y : Type*} [PartialOrder X] [PartialOrder Y] [TopologicalSpace X]
  [TopologicalSpace Y] [Topology.IsUpperSet X] [Topology.IsUpperSet Y]

/-- The map sending everything outside the principal filter of a point to
the least element lies below both the identity and the constant map. -/
theorem rooted [OrderBot X] : Contracts X := by
  classical
  intro x
  let f : C(X, X) := ⟨fun z ↦ if x ≤ z then x else ⊥,
    Topology.IsUpperSet.monotone_iff_continuous.mp (by
      intro a b hab
      by_cases ha : x ≤ a
      · simp only [ite_eq_left ha, ite_eq_left (ha.trans hab), le_refl]
      · simp only [ite_eq_right ha, bot_le])⟩
  have hf : f x = x := ite_eq_left le_rfl
  have h₀ : ∀ z, f z ≤ z := fun z ↦ by
    change (if x ≤ z then x else ⊥) ≤ z
    split
    · assumption
    · exact bot_le
  have h₁ : ∀ z, f z ≤ x := fun z ↦ by
    change (if x ≤ z then x else ⊥) ≤ x
    split
    · exact le_rfl
    · exact bot_le
  exact ((homotopicRel_of_le (g := ContinuousMap.id X) h₀).mono'
    (singleton_subset_iff.mpr hf)).trans
    ((homotopicRel_of_le (g := ContinuousMap.const X x) h₁).mono'
      (singleton_subset_iff.mpr hf)).symm

/-- A retraction moving only maximal points downwards preserves all pointed contractions. -/
theorem of_maximal (d : ComparableRetraction Y X)
    (hdown : ∀ z, d.i (d.r z) ≤ z) (hmax : ∀ z, d.i (d.r z) ≠ z → IsMax z) :
    Contracts Y ↔ Contracts X := by
  classical
  refine ⟨PointedContractions.all_of_retract d.equiv.invFun d.equiv.toFun d.fix, ?_⟩
  intro h y
  obtain ⟨H⟩ := h (d.r y)
  let s : Set Y := {z | z = y ∧ d.i (d.r y) ≠ y}
  have hs : IsOpen s := by
    apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    rintro _ z hz ⟨rfl, hne⟩
    exact ⟨(hmax _ hne).eq_of_le hz |>.symm, hne⟩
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
      refine Filter.mem_of_superset ((hs.preimage continuous_snd).mem_nhds
        (show (t, z) ∈ Prod.snd ⁻¹' s from hsz)) ?_
      exact fun p hp ↦ show (if p.2 ∈ s then y else B p) ∈ U by
        rwa [ite_eq_left (show p.2 ∈ s from hp)]
    rw [ite_eq_right hsz] at hz
    refine Filter.mem_of_superset ((hu.preimage hb).mem_nhds hz) ?_
    rintro ⟨u, w⟩ hw
    change (if w ∈ s then y else B (u, w)) ∈ U
    split
    · next hsw =>
        obtain ⟨rfl, _⟩ := hsw
        exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu
          ((hby _).le.trans (hdown _)) hw
    · exact hw
  have hFy (t : unitInterval) : F (t, y) = y := by
    simp only [F, hby, s, mem_ofPred_eq, true_and]
    split
    · rfl
    · exact not_not.mp (by assumption)
  let f (t : unitInterval) : C(Y, Y) := ⟨fun z ↦ F (t, z),
    hF.comp (continuous_const.prodMk continuous_id)⟩
  have h₀ : ∀ z, f 0 z ≤ z := by
    intro z
    change (if z ∈ s then y else d.i (H (0, d.r z))) ≤ z
    split
    · next hz => exact hz.1.symm.le
    · rw [H.apply_zero]
      exact hdown z
  have h₁ : ∀ z, f 1 z ≤ y := by
    intro z
    change (if z ∈ s then y else d.i (H (1, d.r z))) ≤ y
    split
    · exact le_rfl
    · rw [H.apply_one]
      exact hdown y
  have hmid : HomotopicRel (f 0) (f 1) {y} :=
    ⟨⟨⟨⟨F, hF⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩, by
      rintro t _ rfl
      exact (hFy t).trans (hFy 0).symm⟩⟩
  exact ((homotopicRel_of_le (g := ContinuousMap.id Y) h₀).mono'
    (singleton_subset_iff.mpr (hFy 0))).trans (hmid.trans
      ((homotopicRel_of_le (g := ContinuousMap.const Y y) h₁).mono'
        (singleton_subset_iff.mpr (hFy 1))).symm)

/-- Adding one leaf above each member of any subset preserves this sign. -/
theorem decoration (S : Set X) : Contracts (Decoration X S) ↔ Contracts X := by
  apply of_maximal (collapse S)
  · rintro (x | t)
    · exact le_rfl
    · exact of_le_top.mpr le_rfl
  · rintro (x | t) h
    · exact (h rfl).elim
    · exact isMax_top t

omit [PartialOrder X] [Topology.IsUpperSet X] in
/-- A product with a rooted order preserves this sign. -/
theorem product [Nonempty X] [OrderBot Y] : Contracts (X × Y) ↔ Contracts X :=
  PointedContractions.prod_iff.trans (and_iff_left rooted)

end Contracts

end TopologyByExample.FinitePoset.Extended

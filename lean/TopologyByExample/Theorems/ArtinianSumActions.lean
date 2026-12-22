/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupSums
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.SparseTwin062
public import TopologyByExample.Theorems.ArtinianProductActions
import Mathlib.Tactic.TypeStar

/-!
# Invariant summands distinguished by closed points

Every nonempty closed subset of a D-space contains a closed point.
No part of a clopen summand without closed points can therefore
be exchanged with a part of a D-space summand. We also give a
stabilizer criterion whenever the summands are invariant.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every nonempty closed subset of a D-space contains a point
closed in the ambient space. -/
theorem VanDouwenDSpace.closed_point (hd : VanDouwenDSpace X)
    {S : Set X} (hc : IsClosed S) (hs : S.Nonempty) :
    ∃ x ∈ S, IsClosed ({x} : Set X) := by
  classical
  let N (x : X) := if x ∈ S then (univ : Set X) else Sᶜ
  have ho (x : X) : x ∈ N x ∧ IsOpen (N x) := by
    by_cases hx : x ∈ S
    · simp only [N, ite_eq_left hx]
      exact ⟨mem_univ _, isOpen_univ⟩
    simp only [N, ite_eq_right hx]
    exact ⟨hx, hc.isOpen_compl⟩
  obtain ⟨D, hcD, hD, hall⟩ := hd N ho
  obtain ⟨y, hy⟩ := hs
  obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (hall.symm ▸ mem_univ y)
  refine ⟨x, ?_, isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr hx) hD hcD⟩
  by_contra hn
  simp only [N, ite_eq_right hn] at hxy
  exact hxy hy

namespace HomeoGroups

/-- A D-space summand cannot exchange points with a summand without
closed points. -/
theorem sum_invariant_of_closed_points (hx : ¬HasClosedPoint X) (hy : VanDouwenDSpace Y) :
    ∀ e : X ⊕ Y ≃ₜ X ⊕ Y, e '' range Sum.inl = range Sum.inl := by
  apply sum_preserves_inl_of_image_inr_subset
  intro e
  rintro _ ⟨_, ⟨y, rfl⟩, rfl⟩
  let f : Y → X ⊕ Y := fun y ↦ e (Sum.inr y)
  have hf : IsClosedEmbedding f := e.isClosedEmbedding.comp IsClosedEmbedding.inr
  cases h : e (Sum.inr y) with
  | inr z => exact ⟨z, rfl⟩
  | inl x =>
    have hn : (f ⁻¹' range (Sum.inl : X → X ⊕ Y)).Nonempty := ⟨y, x, h.symm⟩
    obtain ⟨w, ⟨u, he⟩, hw⟩ := hy.closed_point
      (IsClosedEmbedding.inl.isClosed_range.preimage hf.continuous) hn
    have hc := hf.isClosedMap _ hw
    rw [image_singleton, ← he] at hc
    have hu := hc.preimage (continuous_inl (Y := Y))
    have hu' : (Sum.inl : X → X ⊕ Y) ⁻¹' {Sum.inl u} = {u} := by ext; simp
    exact (hx ⟨u, hu' ▸ hu⟩).elim

open RigidChainProduct

/-- If the summands are invariant, a point in one has a trivial
stabilizer exactly when it has one there and the other summand is rigid. -/
theorem sum_stabilizers_of_inv
    (h : ∀ e : X ⊕ Y ≃ₜ X ⊕ Y, e '' range Sum.inl = range Sum.inl) :
    Stabilizers (X ⊕ Y) ↔ (RigidSpace Y → Stabilizers X) ∧
      (RigidSpace X → Stabilizers Y) := by
  constructor
  · intro hs
    constructor
    · intro _ x
      obtain ⟨e, he, hn⟩ := hs (Sum.inl x)
      obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv h e
      refine ⟨f, Sum.inl.inj he, fun hh ↦ hn ?_⟩
      rw [hh, RigidSpace.out g]
      exact Homeomorph.ext fun z ↦ by cases z <;> rfl
    intro _ y
    obtain ⟨e, he, hn⟩ := hs (Sum.inr y)
    obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv h e
    refine ⟨g, Sum.inr.inj he, fun hh ↦ hn ?_⟩
    rw [hh, RigidSpace.out f]
    exact Homeomorph.ext fun z ↦ by cases z <;> rfl
  rintro ⟨hx, hy⟩ (x | y)
  · by_cases r : RigidSpace Y
    · obtain ⟨f, hf, hn⟩ := hx r x
      exact ⟨sumMapLeft f, congrArg Sum.inl hf, fun he ↦ hn <| Homeomorph.ext fun z ↦
        Sum.inl.inj (DFunLike.congr_fun he (Sum.inl z))⟩
    obtain ⟨g, hg⟩ : ∃ g : Y ≃ₜ Y, g ≠ Homeomorph.refl _ := not_forall.mp fun k ↦ r ⟨k⟩
    exact ⟨sumMapRight g, rfl, fun he ↦ hg <| Homeomorph.ext fun z ↦
      Sum.inr.inj (DFunLike.congr_fun he (Sum.inr z))⟩
  by_cases r : RigidSpace X
  · obtain ⟨g, hg, hn⟩ := hy r y
    exact ⟨sumMapRight g, congrArg Sum.inr hg, fun he ↦ hn <| Homeomorph.ext fun z ↦
      Sum.inr.inj (DFunLike.congr_fun he (Sum.inr z))⟩
  obtain ⟨f, hf⟩ : ∃ f : X ≃ₜ X, f ≠ Homeomorph.refl _ := not_forall.mp fun k ↦ r ⟨k⟩
  exact ⟨sumMapLeft f, rfl, fun he ↦ hf <| Homeomorph.ext fun z ↦
    Sum.inl.inj (DFunLike.congr_fun he (Sum.inl z))⟩

/-- Symmetries of invariant summands are independent. -/
theorem sum_action_tests
    (h : ∀ e : X ⊕ Y ≃ₜ X ⊕ Y, e '' range Sum.inl = range Sum.inl) :
    (RigidSpace (X ⊕ Y) ↔ RigidSpace X ∧ RigidSpace Y) ∧
    (FiniteHomeomorphismGroup (X ⊕ Y) ↔
      FiniteHomeomorphismGroup X ∧ FiniteHomeomorphismGroup Y) ∧
    (CountableHomeomorphismGroup (X ⊕ Y) ↔
      CountableHomeomorphismGroup X ∧ CountableHomeomorphismGroup Y) ∧
    (AbelianHomeomorphismGroup (X ⊕ Y) ↔
      AbelianHomeomorphismGroup X ∧ AbelianHomeomorphismGroup Y) ∧
    (TorsionHomeomorphismGroup (X ⊕ Y) ↔
      TorsionHomeomorphismGroup X ∧ TorsionHomeomorphismGroup Y) ∧
    (HomeomorphismFixedPointProperty (X ⊕ Y) ↔
      HomeomorphismFixedPointProperty X ∨ HomeomorphismFixedPointProperty Y) ∧
    (Stabilizers (X ⊕ Y) ↔ (RigidSpace Y → Stabilizers X) ∧ (RigidSpace X → Stabilizers Y)) := by
  refine ⟨⟨?_, fun ⟨_, _⟩ ↦ sum_rigid_of_inv h⟩,
    ⟨fun _ ↦ sum_finiteHomeo_reflects, fun ⟨_, _⟩ ↦ sum_finiteHomeo_of_inv h⟩,
    ⟨fun _ ↦ sum_countableHomeo_reflects, fun ⟨_, _⟩ ↦ sum_countableHomeo_of_inv h⟩,
    ⟨fun _ ↦ sum_abelian_reflects, fun ⟨_, _⟩ ↦ sum_abelian_of_inv h⟩,
    ⟨fun _ ↦ sum_torsion_reflects, fun ⟨_, _⟩ ↦ sum_torsion_of_inv h⟩,
    sum_hfpp_iff_of_inv h, sum_stabilizers_of_inv h⟩
  intro _
  refine ⟨⟨fun f ↦ Homeomorph.ext fun x ↦ ?_⟩, ⟨fun g ↦ Homeomorph.ext fun y ↦ ?_⟩⟩
  · exact Sum.inl.inj (DFunLike.congr_fun (RigidSpace.out (sumMapLeft (Y := Y) f)) (Sum.inl x))
  exact Sum.inr.inj (DFunLike.congr_fun (RigidSpace.out (sumMapRight (X := X) g)) (Sum.inr y))

end HomeoGroups

end TopologyByExample

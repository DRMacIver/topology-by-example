/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerBasis
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.HasClosedPoint

/-!
# Separation and extremal points in closed-ray powers

Coordinatewise minima witness ultraconnectedness. The generic and
focal points are the constant functions at the greatest and least
elements of the alphabet, respectively.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology TopologicalSpace WithUpperSet

variable {I A : Type} [LinearOrder A]

theorem t0 : T0Space (Space I A) :=
  ⟨fun _ _ h ↦ le_antisymm (specializes.mp h.specializes') (specializes.mp h.specializes)⟩

theorem not_t1 [Nonempty I] [Nontrivial A] : ¬ T1Space (Space I A) := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_lt A
  obtain ⟨i⟩ := ‹Nonempty I›
  have hsp : (fun _ : I ↦ toUpperSet b) ⤳ (fun _ ↦ toUpperSet a) :=
    specializes.mpr fun _ ↦ hab.le
  exact hab.ne (congrFun hsp.eq.symm i)

theorem ultraconnected : UltraconnectedSpace (Space I A) :=
  ⟨fun x y ↦ ⟨fun i ↦ min (x i) (y i),
    (specializes.mpr fun _ ↦ min_le_left _ _).mem_closure,
    (specializes.mpr fun _ ↦ min_le_right _ _).mem_closure⟩⟩

theorem generic_iff [Nonempty I] :
    HasGenericPoint (Space I A) ↔ ∃ a : A, IsTop a := by
  obtain ⟨i⟩ := ‹Nonempty I›
  constructor
  · rintro ⟨x, hx⟩
    exact ⟨ofUpperSet (x i), fun a ↦ specializes.mp (hx fun _ ↦ toUpperSet a) i⟩
  · rintro ⟨a, ha⟩
    exact ⟨fun _ ↦ toUpperSet a, fun _ ↦ specializes.mpr fun _ ↦ ha _⟩

theorem focal_iff [Nonempty I] :
    HasFocalPoint (Space I A) ↔ ∃ a : A, IsBot a := by
  obtain ⟨i⟩ := ‹Nonempty I›
  constructor
  · rintro ⟨x, hx⟩
    exact ⟨ofUpperSet (x i), fun a ↦ specializes.mp (hx fun _ ↦ toUpperSet a) i⟩
  · rintro ⟨a, ha⟩
    exact ⟨fun _ ↦ toUpperSet a, fun _ ↦ specializes.mpr fun _ ↦ ha _⟩

theorem closed_point_iff [Nonempty I] :
    HasClosedPoint (Space I A) ↔ ∃ a : A, IsBot a := by
  constructor
  · rintro ⟨x, hx⟩
    refine focal_iff.mp (show HasFocalPoint (Space I A) from ⟨x, fun y ↦ ?_⟩)
    obtain ⟨z, hz, hy⟩ := ultraconnected.closure_inter_closure_nonempty x y
    rw [hx.closure_eq] at hz
    obtain rfl := mem_singleton_iff.mp hz
    exact specializes_iff_mem_closure.mpr hy
  rintro ⟨a, ha⟩
  let x : Space I A := fun _ ↦ toUpperSet a
  refine ⟨x, isClosed_of_closure_subset fun y hy ↦ ?_⟩
  exact le_antisymm (specializes.mp (specializes_iff_mem_closure.mpr hy)) (fun _ ↦ ha _)

end TopologyByExample.RayPowers

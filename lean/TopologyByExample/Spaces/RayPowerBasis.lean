/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerLex

/-!
# Cylinders in an arbitrary power of a closed-ray space

A neighbourhood restricts only finitely many coordinates. It may
be shrunk by putting on each restricted coordinate the closed ray
starting at that coordinate of the point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology TopologicalSpace WithUpperSet Filter

/-- An arbitrary power of the upper set topology. -/
abbrev Space (I A : Type) := I → WithUpperSet A

variable {I A : Type} [LinearOrder A]

/-- The principal restrictions on a finite set of coordinates. -/
def cylinder (x : Space I A) (F : Finset I) : Set (Space I A) :=
  {y | ∀ i ∈ F, x i ≤ y i}

theorem mem_cylinder (x : Space I A) (F : Finset I) : x ∈ cylinder x F :=
  fun _ _ ↦ le_rfl

theorem cylinder_open (x : Space I A) (F : Finset I) : IsOpen (cylinder x F) :=
  isOpen_set_pi (s := fun i ↦ Ici (x i)) F.finite_toSet fun _ _ ↦
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici _)

theorem small {x : Space I A} {U : Set (Space I A)} (hu : U ∈ 𝓝 x) :
    ∃ F : Finset I, cylinder x F ⊆ U := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨F, W, hw, hs⟩ := isOpen_pi_iff.mp ho x hx
  refine ⟨F, fun y hy ↦ hv (hs ?_)⟩
  exact fun i hi ↦ (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (hw i hi).1)
    (hy i hi) (hw i hi).2

theorem cylinders (x : Space I A) :
    (𝓝 x).HasBasis (fun _ : Finset I ↦ True) (cylinder x) := by
  refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
  · obtain ⟨F, hs⟩ := small hu
    exact ⟨F, trivial, hs⟩
  rintro ⟨F, _, hs⟩
  exact mem_of_superset ((cylinder_open x F).mem_nhds (mem_cylinder _ _)) hs

theorem upper {U : Set (Space I A)} (ho : IsOpen U) : _root_.IsUpperSet U := by
  intro x y h hx
  obtain ⟨F, hs⟩ := small (ho.mem_nhds hx)
  exact hs fun i _ ↦ h i

theorem specializes {x y : Space I A} : y ⤳ x ↔ x ≤ y := by
  refine ⟨fun h i ↦ ?_, fun h ↦ specializes_iff_forall_open.mpr fun _ ho hx ↦ upper ho h hx⟩
  exact Topology.IsUpperSet.specializes_iff_le.mp (h.map (continuous_apply i))

theorem coordinate (i : I) (a : WithUpperSet A) :
    IsOpen {x : Space I A | a ≤ x i} :=
  (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici a)).preimage
    (continuous_apply (A := fun _ : I ↦ WithUpperSet A) i)

theorem constant_mono {x : Space I A} {F : Finset I} {a : A}
    (h : ∀ i ∈ F, ofUpperSet (x i) ≤ a) : (fun _ ↦ toUpperSet a) ∈ cylinder x F :=
  h

omit [LinearOrder A] in
theorem nontrivial [Nontrivial A] : Nontrivial (WithUpperSet A) :=
  toUpperSet.injective.nontrivial

end TopologyByExample.RayPowers

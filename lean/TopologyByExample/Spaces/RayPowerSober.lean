/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerEndpoints
public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Sobriety in closed-ray powers

Coordinate maxima of an irreducible closed set form a point of
the set. In the converse direction it suffices to test directed
sets of constant functions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology TopologicalSpace WithUpperSet

variable {I A : Type} [LinearOrder A]

theorem in_closure_of_finite_meets {C : Set (Space I A)} (hc : IsIrreducible C)
    (x : Space I A) (hx : ∀ i, ∃ y ∈ C, x i ≤ y i) : x ∈ closure C := by
  classical
  have aux (F : Finset I) : (C ∩ cylinder x F).Nonempty := by
    induction F using Finset.induction_on with
    | empty =>
      obtain ⟨y, hy⟩ := hc.nonempty
      exact ⟨y, hy, by simp [cylinder]⟩
    | @insert i F hi ih =>
      obtain ⟨y, hy, hxy⟩ := hx i
      obtain ⟨z, hz, hzF, hzi⟩ := hc.2 _ _ (cylinder_open x F) (coordinate i (x i))
        ih ⟨y, hy, hxy⟩
      refine ⟨z, hz, fun j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact hzi
      · exact hzF _ hj
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨F, hs⟩ := small (ho.mem_nhds hu)
  obtain ⟨z, hz, hzF⟩ := aux F
  exact ⟨z, hs hzF, hz⟩

theorem sober (h : WellFoundedGT A) : SoberSpace (Space I A) := by
  refine { toQuasiSober := ⟨fun {C} hc ho ↦ ?_⟩, toT0Space := t0 }
  let D (i : I) := (fun x : Space I A ↦ ofUpperSet (x i)) '' C
  have hn (i) : (D i).Nonempty := hc.nonempty.image _
  let z (i : I) := toUpperSet (wellFounded_gt.min (D i) (hn i))
  have hz : z ∈ C := by
    apply ho.closure_subset
    refine in_closure_of_finite_meets hc z fun i ↦ ?_
    obtain ⟨y, hy, he⟩ := wellFounded_gt.min_mem (D i) (hn i)
    exact ⟨y, hy, he.ge⟩
  refine ⟨z, (closure_minimal (singleton_subset_iff.mpr hz) ho).antisymm ?_⟩
  exact fun y hy ↦ (specializes.mpr fun i ↦
    not_lt.mp (wellFounded_gt.not_lt_min (D i) (mem_image_of_mem _ hy))).mem_closure

theorem well_founded_of_d [Nonempty I] (h : DSpace (Space I A)) : WellFoundedGT A := by
  obtain ⟨i⟩ := ‹Nonempty I›
  refine WellFounded.wellFounded_iff_has_min.mpr fun s hs ↦ ?_
  let c (a : A) : Space I A := fun _ ↦ toUpperSet a
  have hd : DirectedOn SpecLE (c '' s) := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    have hm : max a b ∈ s := by
      rcases max_choice a b with e | e <;> rwa [e]
    exact ⟨_, mem_image_of_mem _ hm,
      specLE_iff_specializes.mpr (specializes.mpr fun _ ↦ le_max_left a b),
      specLE_iff_specializes.mpr (specializes.mpr fun _ ↦ le_max_right a b)⟩
  obtain ⟨z, hz, hc⟩ := h.exists_lub_and_mem_closure _ (hs.image c) hd
  obtain ⟨_, hi, a, ha, rfl⟩ := mem_closure_iff.mp hc _ (coordinate i (z i)) le_rfl
  refine ⟨a, ha, fun b hb ↦ ?_⟩
  have hbz := specializes.mp (specLE_iff_specializes.mp (hz.1 _ (mem_image_of_mem c hb)))
  exact not_lt.mpr ((hbz i).trans hi)

theorem sober_iff [Nonempty I] : SoberSpace (Space I A) ↔ WellFoundedGT A := by
  refine ⟨fun _ ↦ ?_, sober⟩
  let _ := wellFilteredSpace_of_soberSpace (X := Space I A)
  exact well_founded_of_d (I := I) dSpace_of_wellFilteredSpace

end TopologyByExample.RayPowers

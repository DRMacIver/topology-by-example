/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomologyIso
public import TopologyByExample.Spaces.CWSquareMVCylinder

/-!
# Homology equivalences on a double mapping cylinder

If one of the two attaching maps induces an isomorphism in every
degree then so does the inclusion of the opposite end. In degree zero
the two ends generate without any condition on the attaching maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Function

namespace TopologyByExample.CWSquare.CylinderMV

open FinitePoset FinitePoset.DoubleCylinder

variable {R : Type} [CommRing R]
    {A X Y : Type} [PartialOrder A] [PartialOrder X] [PartialOrder Y]
    [TopologicalSpace X] [Topology.IsUpperSet X] [TopologicalSpace Y] [Topology.IsUpperSet Y]
    [TopologicalSpace A] [Topology.IsUpperSet A] (f : A →o X) (g : A →o Y)

omit [TopologicalSpace A] [Topology.IsUpperSet A] in
theorem generated_zero (z : SingularHomology R (DoubleCylinder f g) 0) :
    ∃ a b, singularHomologyMap R (atLeft f g) 0 a +
      singularHomologyMap R (atRight f g) 0 b = z := by
  obtain ⟨w, hw⟩ :=
    mayerVietoris_surjective_zero R (open_left f g) (open_right f g) (cover f g) z
  obtain ⟨⟨a, b⟩, rfl⟩ := (ends R f g 0).symm.surjective w
  exact ⟨a, b, (sum_ends R f g 0 a b).trans hw⟩

theorem homologyIso_left (hg : HomologyIso R (continuousMap g)) :
    HomologyIso R (atLeft f g) := by
  intro n
  constructor
  · rw [injective_iff_map_eq_zero]
    intro a ha
    obtain ⟨z, hz, hz'⟩ := (exact_ends R f g n a 0).mp (by rw [ha, map_zero, add_zero])
    rw [← hz, (hg n).1 ((neg_eq_zero.mp hz').trans (map_zero _).symm), map_zero]
  · intro x
    have gen : ∃ a b, singularHomologyMap R (atLeft f g) n a +
        singularHomologyMap R (atRight f g) n b = x := by
      cases n with
      | zero => exact generated_zero f g x
      | succ n => exact of_delta_zero R f g n x ((hg n).1
          ((delta_zero R f g n x).2.trans (map_zero _).symm))
    obtain ⟨a, b, hab⟩ := gen
    obtain ⟨z, rfl⟩ := (hg n).2 b
    rw [← commute, ← map_add] at hab
    exact ⟨_, hab⟩

theorem homologyIso_right (hf : HomologyIso R (continuousMap f)) :
    HomologyIso R (atRight f g) := by
  rintro (_ | n)
  · constructor
    · rw [injective_iff_map_eq_zero]
      intro b hb
      obtain ⟨z, hz, hz'⟩ := (exact_ends R f g 0 0 b).mp (by rw [hb, map_zero, add_zero])
      rw [← hz', (hf 0).1 (hz.trans (map_zero _).symm), map_zero, neg_zero]
    · intro x
      obtain ⟨a, b, hab⟩ := generated_zero f g x
      obtain ⟨z, rfl⟩ := (hf 0).2 a
      rw [commute, ← map_add] at hab
      exact ⟨_, hab⟩
  · exact right_iso R f g n (hf n).1 (hf (n + 1))

end TopologyByExample.CWSquare.CylinderMV

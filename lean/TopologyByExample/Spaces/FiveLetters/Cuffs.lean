/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Monodromies
public import TopologyByExample.Spaces.Octagon.SpineCover

/-!
# A common covering of the surface

Take five copies of each graph. A lifted annulus retains its label
at the first end and changes it at the second end by the prescribed
permutation for that cuff. Both attaching squares are pullbacks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Equiv Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.FiveLetters

open CWOctagon CWOctagon.Bridge

/-- One copy of the graph for each letter. -/
abbrev Graphs := Σ _ : Letter, Theta

/-- One copy of the three cuffs for each letter. -/
abbrev Collars := Σ _ : Letter, Cuffs

/-- Forget the letter attached to a graph. -/
def graphs : C(Graphs, Theta) := collect fun _ ↦ .id _

/-- Forget the letter attached to a cuff. -/
def collars : C(Collars, Cuffs) := collect fun _ ↦ .id _

theorem graphs_local : IsLocalHomeomorph graphs :=
  local_collect fun _ ↦ IsOpenEmbedding.id.isLocalHomeomorph

theorem collars_open : IsOpenMap collars := isOpenMap_sigma.mpr fun _ ↦ IsOpenMap.id

/-- Lift the cuff attachments with a prescribed permutation for each cuff. -/
def seam (a : Fin 3 → Perm Letter) : C(Collars, Graphs) :=
  collect fun s ↦ collect fun i ↦ (summand (fun _ : Letter ↦ Theta) (a i s)).comp (gamma i)

theorem seam_apply (a : Fin 3 → Perm Letter) (s : Letter) (i : Fin 3) (x : Turn) :
    seam a ⟨s, i, x⟩ = ⟨a i s, gamma i x⟩ := rfl

theorem seam_lifts (a : Fin 3 → Perm Letter) : Lifts (seam a) attach graphs collars where
  square _ := rfl
  lift := by
    rintro ⟨s, y⟩ ⟨i, x⟩ h
    refine ⟨⟨(a i).symm s, i, x⟩, ?_, rfl⟩
    rw [seam_apply, Equiv.apply_symm_apply]
    exact congrArg (Sigma.mk s) h.symm
  unique := by
    rintro ⟨s, x⟩ ⟨t, y⟩ h he
    obtain rfl : x = y := he
    obtain ⟨i, u⟩ := x
    obtain rfl : s = t := (a i).injective (congrArg Sigma.fst h)
    rfl

/-- The five-fold cover of the surface. -/
abbrev Face := Bridge (seam fun _ ↦ 1) (seam (switch false))

/-- Projection to the surface. -/
def surfaceProj : C(Face, Surface) :=
  Bridge.map graphs graphs collars (seam_lifts _).square (seam_lifts _).square

set_option synthInstance.maxSize 1024 in
theorem surface_covering : IsCoveringMap surfaceProj :=
  map_covering (seam_lifts _) (seam_lifts _) graphs_local graphs_local collars_open

theorem surface_left (z : Face) (x : Theta) (h : surfaceProj z = left x) :
    ∃ s : Letter, z = left ⟨s, x⟩ := by
  rcases z with ⟨s, u⟩ | ⟨s, u⟩ | ⟨t, a⟩
  · obtain rfl : u = x := left.inj h
    exact ⟨s, rfl⟩
  · cases h
  · rw [surfaceProj, map_mid] at h
    cases h

end TopologyByExample.FiveLetters

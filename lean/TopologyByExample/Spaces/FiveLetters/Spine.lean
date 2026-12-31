/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Cuffs
public import TopologyByExample.Spaces.FiveLetters.Spiral

/-!
# The five-sheeted covers of the two spines

Lift each core by its permutation and join the graph sheets to it
by the lifted winding maps. The five lifts of the angular coordinate
over any point account for all incident collars.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Equiv Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.FiveLetters

open CWOctagon CWOctagon.Bridge

variable (b : Bool)

/-- Disjoint union of the three lifted cores. -/
abbrev Cores := Σ i, Circle.Cover (corePerm b i)

/-- Project the lifted circles to their cores. -/
def circles : C(Cores b, Cuffs) := family fun i ↦ Circle.proj (corePerm b i)

/-- Attach each cuff to the lift starting at the corresponding letter. -/
def endMap : C(Collars, Cores b) :=
  collect fun s ↦ family fun i ↦ (Circle.spiral (power_trivial b i) s).comp
    ((ContinuousMap.id _).prodMk (.const _ 0))

theorem endMap_apply (s : Letter) (i : Fin 3) (x : Turn) :
    endMap b ⟨s, i, x⟩ = ⟨i, Circle.spiral (power_trivial b i) s (x, 0)⟩ := rfl

theorem endMap_lifts : Lifts (endMap b) (powers (mult b)) (circles b) collars where
  square := by
    rintro ⟨s, i, x⟩
    rw [endMap_apply, circles, family_apply, Circle.proj_spiral, wrap_zero, add_zero]
    rfl
  lift := by
    rintro ⟨i, y⟩ ⟨j, x⟩ he
    obtain rfl : i = j := congrArg Sigma.fst he
    have hy : Circle.proj (corePerm b i) y = wind (mult b i) x :=
      congrArg (fun z : Cuffs ↦ z.2) he
    obtain ⟨s, hs⟩ := Circle.spiral_fibre (power_trivial b i) x y hy
    exact ⟨⟨s, i, x⟩, congrArg (Sigma.mk i) hs, rfl⟩
  unique := by
    rintro ⟨s, u⟩ ⟨t, v⟩ he h
    obtain rfl : u = v := h
    obtain ⟨i, x⟩ := u
    rw [endMap_apply, endMap_apply] at he
    have hs := sigma_mk_injective he
    obtain rfl : s = t := Circle.spiral_inj (power_trivial b i) x hs
    rfl

theorem circles_local : IsLocalHomeomorph (circles b) :=
  local_collect fun i ↦ IsOpenEmbedding.sigmaMk.isLocalHomeomorph.comp
    (Circle.covering (corePerm b i)).isLocalHomeomorph

/-- Five graph sheets with collars ending on the lifted cores. -/
abbrev Frame := Bridge (seam fun _ ↦ 1) (endMap b)

/-- Projection of the lifted spine. -/
def frameProj : C(Frame b, Core b) :=
  Bridge.map graphs (circles b) collars (seam_lifts _).square (endMap_lifts b).square

set_option synthInstance.maxSize 1024 in
theorem frame_covering : IsCoveringMap (frameProj b) :=
  map_covering (seam_lifts _) (endMap_lifts b) graphs_local (circles_local b) collars_open

theorem frame_left (z : Frame b) (x : Theta) (h : frameProj b z = left x) :
    ∃ s : Letter, z = left ⟨s, x⟩ := by
  rcases z with ⟨s, u⟩ | ⟨i, u⟩ | ⟨t, a⟩
  · obtain rfl : u = x := left.inj h
    exact ⟨s, rfl⟩
  · cases h
  · rw [frameProj, map_mid] at h
    cases h

end TopologyByExample.FiveLetters

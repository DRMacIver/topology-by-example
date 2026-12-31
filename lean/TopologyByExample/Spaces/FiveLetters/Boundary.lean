/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Spine
public import TopologyByExample.Spaces.FiveLetters.Pullback

/-!
# Lifting the two attaching maps

The middle thirds follow the lifted core windings. On the second
graph the change of sheets needed for the two pages differs by a
single permutation independent of the annulus. Both lifts are
bijections on fibres, as can be checked at the first graph.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Equiv Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.FiveLetters

open CWOctagon CWOctagon.Bridge CWOctagon.Thirds CWOctagon.Spine

variable (b : Bool)

/-- A collar in one of the five lifted spines. -/
def band (s : Letter) (i : Fin 3) : C(I × Turn, Frame b) :=
  (tube _ _).comp ((ContinuousMap.id I).prodMap
    ((summand (fun _ ↦ Cuffs) s).comp (summand (fun _ ↦ Turn) i)))

theorem band_apply (s : Letter) (i : Fin 3) (t : I) (x : Turn) :
    band b s i (t, x) = line _ _ t ⟨s, i, x⟩ := rfl

theorem band_zero (s : Letter) (i : Fin 3) (x : Turn) :
    band b s i (0, x) = left ⟨s, gamma i x⟩ := line_zero _ _ _

theorem band_one (s : Letter) (i : Fin 3) (x : Turn) :
    band b s i (1, x) = right ⟨i, Circle.spiral (power_trivial b i) s (x, 0)⟩ :=
  line_one _ _ _

/-- Inclusion of a lifted core. -/
def coreAt (i : Fin 3) : C(Circle.Cover (corePerm b i), Frame b) :=
  (last _ _).comp (summand (fun j ↦ Circle.Cover (corePerm b j)) i)

/-- The winding along the lifted core. -/
def middle (s : Letter) (i : Fin 3) : C(I × Turn, Frame b) :=
  (coreAt b i).comp ((Circle.spiral (power_trivial b i) s).comp
    ⟨fun z ↦ (z.2, twist i * z.1.val), by fun_prop⟩)

theorem middle_apply (s : Letter) (i : Fin 3) (t : I) (x : Turn) :
    middle b s i (t, x) =
      right ⟨i, Circle.spiral (power_trivial b i) s (x, twist i * t.val)⟩ := rfl

theorem join_low (s : Letter) (i : Fin 3) (x : Turn) :
    band b s i (1, x) = middle b s i (0, x) := by
  simp [band_one, middle_apply]

theorem join_high (s : Letter) (i : Fin 3) (x : Turn) :
    band b (switch b i s) i (1, x) = middle b s i (1, x) := by
  simp only [band_one, middle_apply, Set.Icc.coe_one, mul_one, Circle.spiral_int]
  rfl

/-- The lifted attaching map on one annulus. -/
def liftedBand (s : Letter) (i : Fin 3) : C(I × Turn, Frame b) :=
  paste (band b s i) (middle b s i) (band b (switch b i s) i)
    (join_low b s i) (join_high b s i)

/-- The attaching map on the five-sheeted cover. -/
def lifted : C(Face, Frame b) :=
  desc _ _ (first _ _) (collect fun s ↦ (first _ _).comp (summand (fun _ ↦ Theta) (align b s)))
    (bands fun s ↦ bands (liftedBand b s))
    (by
      rintro ⟨s, i, x⟩
      change liftedBand b s i (0, x) = left ⟨s, gamma i x⟩
      rw [← lower_zero, liftedBand, paste_lower, band_zero])
    (by
      rintro ⟨s, i, x⟩
      change liftedBand b s i (1, x) = left ⟨align b (switch false i s), gamma i x⟩
      rw [← upper_zero, liftedBand, paste_upper, band_zero, switch_eq, Perm.mul_apply])

theorem lifted_line (s : Letter) (i : Fin 3) (t : I) (x : Turn) :
    lifted b (line _ _ t ⟨s, i, x⟩) = liftedBand b s i (t, x) := by
  rw [lifted, desc_line]
  rfl

theorem frame_band (s : Letter) (i : Fin 3) (t : I) (x : Turn) :
    frameProj b (band b s i (t, x)) = spoke (mult b) i (t, x) := by
  rw [band_apply, frameProj, map_line]
  rfl

theorem frame_middle (s : Letter) (i : Fin 3) (t : I) (x : Turn) :
    frameProj b (middle b s i (t, x)) = winding (mult b) twist i (t, x) := by
  rw [middle_apply, frameProj, map_right, circles, family_apply, Circle.proj_spiral]
  rfl

theorem lifted_square (z : Face) :
    frameProj b (lifted b z) = attaching b (surfaceProj z) := by
  rcases z with ⟨s, x⟩ | ⟨s, y⟩ | ⟨t, s, i, x⟩
  · rfl
  · rfl
  rw [← line_mid, lifted_line, surfaceProj, map_line, attaching]
  change frameProj b (liftedBand b s i (t.val, x)) =
    boundary (mult b) twist (line attach attach t.val ⟨i, x⟩)
  rcases cases_time t.val with ⟨u, hu⟩ | ⟨u, hu⟩ | ⟨u, hu⟩
  · rw [hu, liftedBand, paste_lower, frame_band, boundary_lower]
  · rw [hu, liftedBand, paste_central, frame_middle, boundary_central]
    rfl
  rw [hu, liftedBand, paste_upper, frame_band, boundary_upper]

theorem lifted_lifts : Lifts (lifted b) (attaching b) (frameProj b) surfaceProj := by
  apply lifts_at (lifted_square b) surface_covering (frame_covering b) (left (left ()))
  constructor
  · rintro ⟨u, hu⟩ ⟨v, hv⟩ h
    obtain ⟨s, rfl⟩ := surface_left u _ hu
    obtain ⟨t, rfl⟩ := surface_left v _ hv
    have he : (left ⟨s, left ()⟩ : Frame b) = left ⟨t, left ()⟩ := congrArg Subtype.val h
    obtain rfl : s = t := congrArg Sigma.fst (left.inj he)
    rfl
  rintro ⟨v, hv⟩
  obtain ⟨s, rfl⟩ := frame_left b v (left ()) hv
  exact ⟨⟨left ⟨s, left ()⟩, rfl⟩, rfl⟩

end TopologyByExample.FiveLetters

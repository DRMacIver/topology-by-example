/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.PrismSeparation

/-!
# Radial coordinates around the core

A section of the link at a given radius visits first a triangular
sector on the lower band, then the central band at constant height,
then a triangular sector on the upper band. The sum of height and
distance along the spoke is constant throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Page

open Bridge Triangle

/-- Height above the spine. -/
def rise (k : Fin 3) (r s : I) : I :=
  if k = 0 then leg r s else if k = 1 then radius r else leg r (σ s)

/-- Band parameter. -/
def drift (k : Fin 3) (r s : I) : I :=
  if k = 0 then leg r (σ s) else if k = 1 then s else leg r s

/-- Amount of twist accumulated along the three sectors of a spoke. -/
def pace (k : Fin 3) (s : I) : I := if k = 0 then 0 else if k = 1 then s else 1

theorem rise_lt (k : Fin 3) (r s : I) : rise k r s < 1 := by
  rcases bands_cases k with rfl | rfl | rfl
  · exact leg_lt _ _
  · exact radius_lt _
  exact leg_lt _ _

theorem drift_lt (k : Fin 3) (r : I) {s : I} (hs : s < 1) : drift k r s < 1 := by
  rcases bands_cases k with rfl | rfl | rfl
  · exact leg_lt _ _
  · exact hs
  exact leg_lt _ _

theorem distance_lt (k : Fin 3) (r s : I) : distance k (drift k r s) < 1 := by
  rcases bands_cases k with rfl | rfl | rfl
  · exact leg_lt _ _
  · exact zero_lt_one
  exact leg_lt _ _

theorem radial_sum (k : Fin 3) (r s : I) :
    (rise k r s).val + (distance k (drift k r s)).val = (radius r).val := by
  rcases bands_cases k with rfl | rfl | rfl
  · exact Triangle.sum _ _
  · exact add_zero _
  rw [add_comm]
  exact Triangle.sum _ _

theorem rise_zero {k : Fin 3} {r s : I} (hr : r ≠ 0) (hs : s < 1)
    (hh : rise k r s = 0) : k = 0 ∧ s = 0 := by
  rcases bands_cases k with rfl | rfl | rfl
  · exact ⟨rfl, leg_inj hr (hh.trans (leg_zero r).symm)⟩
  · exact (hr (radius_inj (hh.trans radius_zero.symm))).elim
  exact ((leg_pos' hr hs).ne' hh).elim

theorem parameter_inj {k : Fin 3} {r s t : I} (hr : r ≠ 0)
    (hh : rise k r s = rise k r t) (hd : drift k r s = drift k r t) : s = t := by
  rcases bands_cases k with rfl | rfl | rfl
  · exact leg_inj hr hh
  · exact hd
  exact leg_inj hr hd

variable {b : Bool} {i : Fin 3}

theorem separated {k l : Fin 3} {r s t : I} {x y : Turn}
    (hr : r ≠ 0) (hs : s < 1) (ht : t < 1)
    (he : prism b i k (rise k r s) (drift k r s) x =
      prism b i l (rise l r t) (drift l r t) y) :
    k = l ∧ s = t ∧ x = y := by
  have hh : rise k r s = rise l r t := by
    rw [← height_prism b i k (rise k r s) (drift k r s) x, he, height_prism]
  by_cases hz : rise k r s = 0
  · obtain ⟨rfl, rfl⟩ := rise_zero hr hs hz
    obtain ⟨rfl, rfl⟩ := rise_zero hr ht (hh.symm.trans hz)
    rw [hz] at he
    exact ⟨rfl, rfl, prism_spoke (leg_pos' hr zero_lt_one) (leg_lt _ _) he⟩
  have hp := lt_of_le_of_ne unitInterval.nonneg' (Ne.symm hz)
  rw [← hh] at he
  obtain ⟨rfl, hd, hxy⟩ := prism_interior hp (rise_lt _ _ _) (drift_lt _ _ hs)
    (drift_lt _ _ ht) (fun h ↦ by subst k; exact leg_pos' hr hs)
    (fun h ↦ by subst l; exact leg_pos' hr ht) he
  exact ⟨rfl, parameter_inj hr hh hd, hxy⟩

end TopologyByExample.CWOctagon.Page

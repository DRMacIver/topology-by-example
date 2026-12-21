/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DenseDyadic
public import TopologyByExample.Spaces.Zigzag.CircleChainLocal
public import TopologyByExample.Spaces.Zigzag.Homology
public import TopologyByExample.Spaces.Zigzag.Local
public import TopologyByExample.Spaces.Zigzag.Orbits
public import TopologyByExample.Spaces.Zigzag.UnsuspendedCover
public import TopologyByExample.Spaces.Zigzag.UnsuspendedHomotopy
public import TopologyByExample.Spaces.Zigzag.UnsuspendedLimits
import TopologyByExample.Spaces.CircleTowerEuler
import TopologyByExample.Spaces.Zigzag.Cover
import all TopologyByExample.Spaces.Zigzag.Orbits
import all TopologyByExample.Theorems.AcyclicTransfers

/-!
# The two-sided chain of circles with squaring maps

The comparison with the circle tower identifies integral and rational
homology in every degree. Compatible rotations and shifts give at most
two homeomorphism orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set

namespace TopologyByExample.Zigzag

/-- The zigzag before either of the two suspensions. -/
abbrev CircleChain := Zigzag sq

/-- There is a vertex copy of the identity element. -/
theorem circle_nonempty : Nonempty CircleChain := ⟨v 0 1⟩

/-- Every pair of points is joined by a path. -/
theorem circle_path : PathPreconnectedSpace CircleChain := ⟨pathConnected.joined⟩

/-- The vertex circles are closed, the edge circles open and each is T₀. -/
theorem circle_t0 : T0Space CircleChain := by
  constructor
  rintro (⟨i, x⟩ | ⟨i, x⟩) y h
  · have hv := closedEmbedding_v sq i
    obtain ⟨z, rfl⟩ := (h.mem_closed_iff hv.isClosed_range).mp (mem_range_self x)
    exact congrArg (v i) (hv.isEmbedding.inseparable_iff.mp h).eq
  have he := openEmbedding_e sq i
  obtain ⟨z, rfl⟩ := (h.mem_open_iff he.isOpen_range).mp (mem_range_self x)
  exact congrArg (e i) (he.isEmbedding.inseparable_iff.mp h).eq

/-- The integral homology of the tower is torsion-free. -/
theorem circle_torsionFree : TorsionFreeHomologySpace CircleChain :=
  AcyclicFactor.torsionFree_of_equiv (fun n ↦ (comparison ℤ n).some) CircleTower.torsionFree

/-- The first integral homology group prevents finite generation. -/
theorem circle_infinite : ¬FinitelyGeneratedHomologySpace CircleChain :=
  fun h ↦ CircleTower.infinite
    (AcyclicFactor.finite_of_equiv (fun n ↦ (comparison ℤ n).some) h)

/-- The rational Betti numbers agree with those of the tower. -/
theorem circle_euler : EulerCharacteristicZeroSpace CircleChain :=
  AcyclicFactor.euler_of_equiv (fun n ↦ (comparison ℚ n).some.symm) CircleTower.euler

/-- Lifting a compact neighbourhood along each incident edge gives local compactness. -/
theorem circle_locallyCompact : LocallyCompactSpace CircleChain := locallyCompact_of_fibre sq

/-- Each point can be moved from the standard vertex or the standard edge point. -/
theorem circle_orbits : FinitelyManyOrbitsSpace CircleChain := by
  have moveTo (i : ℤ) (x : Circle) :
      ∃ f : CircleChain ≃ₜ CircleChain, f (v 0 1) = v i x ∧ f (e 0 1) = e i x := by
    obtain ⟨w, hx, hw⟩ := CircleTower.rotations 0 1 x
    have he (j : ℤ) (z : Circle) :
        Homeomorph.mulLeft (w (j + 1)) (sq z) = sq (Homeomorph.mulLeft (w j) z) := by
      change w (j + 1) * z ^ 2 = (w j * z) ^ 2
      rw [hw, mul_pow]
    refine ⟨motion sq i (fun j ↦ Homeomorph.mulLeft (w j)) he, ?_, ?_⟩
    · change (v (0 + i) (w 0 * 1) : CircleChain) = v i x
      rw [zero_add, hx]
    · change (e (0 + i) (w 0 * 1) : CircleChain) = e i x
      rw [zero_add, hx]
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨{v 0 1, e 0 1}, by simp, ?_⟩
  rintro (⟨i, x⟩ | ⟨i, x⟩) <;> obtain ⟨f, hv, he⟩ := moveTo i x
  · exact ⟨v 0 1, by simp, f, hv⟩
  · exact ⟨e 0 1, by simp, f, he⟩

end TopologyByExample.Zigzag

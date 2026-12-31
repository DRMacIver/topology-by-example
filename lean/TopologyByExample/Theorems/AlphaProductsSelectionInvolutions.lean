/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsSelectionOrbits
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers

/-!
# Involutions on open orbits

On a sequential orbit, inversion is a homeomorphism fixing the identity.
Uniqueness forces inversion to be the identity. All translations are
then involutions, as are all homeomorphisms of the orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.Alpha.SemitopologicalGroups

open CdhLocallyCompact HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- On a sequential space sequential division gives continuous inversion. -/
theorem SeqDivision.continuousInv [Group X] [SequentialSpace X]
    (h : SeqDivision X) : ContinuousInv X := by
  refine ⟨SeqContinuous.continuous ?_⟩
  intro u x hu
  simpa only [one_div, comp_def] using h (tendsto_const_nhds (x := 1)) hu

/-- In a uniquely homogeneous quasitopological group every homeomorphism
is a translation by an element of order at most two. -/
theorem order_two [UniquelyHomogeneousSpace X] [Group X] [SeparatelyContinuousMul X]
    [ContinuousInv X] (f : X ≃ₜ X) (x : X) : f (f x) = x := by
  have hi : Homeomorph.inv X = Homeomorph.refl X :=
    (UniquelyHomogeneousSpace.out 1 1).unique inv_one rfl
  have hinv (z : X) : z⁻¹ = z := DFunLike.congr_fun hi z
  have he : f = Homeomorph.mulLeft (f 1) :=
    (UniquelyHomogeneousSpace.out 1 (f 1)).unique rfl (mul_one _)
  have hx (z : X) : f z = f 1 * z := DFunLike.congr_fun he z
  rw [hx (f x), hx x, ← mul_assoc]
  exact congrArg (· * x) (show f 1 * f 1 = 1 by
    simpa only [hinv] using inv_mul_cancel (f 1)) |>.trans (one_mul x)

variable [OpenOrbitsSpace X] [AbelianHomeomorphismGroup X] [SequentialSpace X]

/-- Every homeomorphism restricts to an involution on each open orbit. -/
theorem CechOrCountablyCompactBaire.involutive (h : CechOrCountablyCompactBaire X)
    (f : X ≃ₜ X) : Involutive f := by
  intro x
  have := CdhOrbits.homogeneous_orbit x
  have := abelianHomeomorphismGroup_of_isClopen (clopen_orbit x)
  have : UniquelyHomogeneousSpace (orbit x) := homogeneous_abelian_uniquelyHomogeneous
  have : SequentialSpace (orbit x) := CompactHausdorff.sequentialSpace_of_isClosedEmbedding
    (clopen_orbit x).isClosed.isClosedEmbedding_subtypeVal
  obtain ⟨g, hm, hg⟩ := h.orbit_group x
  have := hg.continuousInv
  let e : orbit x ≃ₜ orbit x := f.subtype fun _ ↦ (map_mem_orbit_iff f).symm
  exact congrArg Subtype.val (order_two e ⟨x, mem_orbit_self x⟩)

/-- In particular, the homeomorphism group is torsion. -/
theorem CechOrCountablyCompactBaire.torsion (h : CechOrCountablyCompactBaire X) :
    TorsionHomeomorphismGroup X :=
  ⟨fun f ↦ ⟨2, by decide, funext (h.involutive f)⟩⟩

end TopologyByExample.Alpha.SemitopologicalGroups

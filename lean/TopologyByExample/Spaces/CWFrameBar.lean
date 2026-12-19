/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameBarCylinder
public import TopologyByExample.Spaces.CWFrameSphere

/-!
# Two spheres joined by an interval

The attaching order is a double cylinder over a singleton. Its positive
homology is the direct sum of those of the two spheres. The isomorphism
is given by the two inclusions, so a map out of the order acts by the
sum of its restrictions on the corresponding coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFrame

open FinitePoset DoubleCylinder CWSquare.CylinderMV Function

local instance : Topology.IsUpperSet Unit where
  topology_eq_upperSetTopology := by
    apply TopologicalSpace.ext
    funext s
    apply propext
    exact ⟨fun _ _ _ _ h ↦ h, fun _ ↦ isOpen_discrete _⟩

/-- The two cylinders over the point are simply connected and meet at a point. -/
theorem simpleA : SimplyConnectedSpace A := by
  have := simpleS
  exact simplyConnected_doubleCylinder atO atO

variable (R : Type) [CommRing R]

theorem point_injective (n : ℕ) :
    Injective (singularHomologyMap R (continuousMap atO) n) := by
  cases n with
  | zero => exact injective_zero R _
  | succ k =>
    have : Subsingleton (SingularHomology R Unit (k + 1)) :=
      contractible_singularHomology_subsingleton R (by omega)
    exact injective_of_subsingleton _

/-- The positive homology of the two spheres maps isomorphically onto that of the barbell. -/
def barSum (n : ℕ) :
    (SingularHomology R S (n + 1) × SingularHomology R S (n + 1)) ≃ₗ[R]
      SingularHomology R A (n + 1) := by
  have : Subsingleton (SingularHomology R Unit (n + 1)) :=
    contractible_singularHomology_subsingleton R (by omega)
  exact cylinderSum atO atO R n (point_injective R n)

/-- Positive homology outside degree two vanishes. -/
theorem vanishA (n : ℕ) (hn : 1 ≤ n) (hne : n ≠ 2) :
    Subsingleton (SingularHomology R A n) := by
  cases n with
  | zero => omega
  | succ k =>
    have := vanishS R (k + 1) hn hne
    exact (barSum R k).symm.toEquiv.subsingleton

/-- The two copies of the sphere give coordinates in degree two. -/
def secondA : (SingularHomology R S 2 × SingularHomology R S 2) ≃ₗ[R]
    SingularHomology R A 2 := barSum R 1

/-- The maps on the two spheres act separately on the indicated coordinates. -/
theorem pair_second {B : Type} [PartialOrder B] [TopologicalSpace B] [Topology.IsUpperSet B]
    (f g : S →o B) (h : f o = g o) (x y : SingularHomology R S 2) :
    singularHomologyMap R (continuousMap (pair f g h)) 2 (secondA R (x, y)) =
      singularHomologyMap R (continuousMap f) 2 x +
        singularHomologyMap R (continuousMap g) 2 y := by
  change singularHomologyMap R (continuousMap (pair f g h)) 2
    (singularHomologyMap R (atLeft atO atO) 2 x +
      singularHomologyMap R (atRight atO atO) 2 y) = _
  rw [map_add, push, push]
  rfl

end TopologyByExample.CWFrame

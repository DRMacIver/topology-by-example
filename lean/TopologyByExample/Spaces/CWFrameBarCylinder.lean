/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSquareMVCylinder
public import TopologyByExample.Spaces.CWManifoldBase

/-!
# Double cylinders with connected common source

The two open cylinders retract onto the targets. Van Kampen gives simple
connectivity, and in degrees with trivial source homology the Mayer–Vietoris
sequence gives a direct sum when the preceding attaching map is injective.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFrame

open FinitePoset FinitePoset.DoubleCylinder CWSquare.CylinderMV Function CWComplexes

variable {C X Y : Type} [PartialOrder C] [PartialOrder X] [PartialOrder Y]
    [TopologicalSpace C] [Topology.IsUpperSet C]
    [TopologicalSpace X] [Topology.IsUpperSet X] [TopologicalSpace Y] [Topology.IsUpperSet Y]
    (f : C →o X) (g : C →o Y)

/-- A connected common source preserves simple connectivity of the ends. -/
theorem simplyConnected_doubleCylinder [PathConnectedSpace C] [SimplyConnectedSpace X]
    [SimplyConnectedSpace Y] : SimplyConnectedSpace (DoubleCylinder f g) := by
  have := (first f g).equiv.simplyConnectedSpace
  have := (second f g).equiv.simplyConnectedSpace
  have := pathConnectedSpace_of_homotopyEquiv
    (homeomorphOfOrderIso (overlap f g)).symm.toHomotopyEquiv
  exact CWManifolds.simplyConnected_of_open_simplyConnected_cover
    (open_left f g) (open_right f g) (cover f g)

variable (R : Type) [CommRing R]

/-- The augmentation detects the zero class in degree zero on a path-connected source. -/
theorem injective_zero {M N : Type} [TopologicalSpace M] [TopologicalSpace N]
    [PathConnectedSpace M] (i : C(M, N)) : Injective (singularHomologyMap R i 0) := by
  rw [injective_iff_map_eq_zero]
  intro x h
  have hx := congrArg (singularHomologyZeroAug R N) h
  rw [singularHomologyZeroAug_naturality, map_zero] at hx
  exact (pathConnectedSingularHomologyZeroEquiv R).injective
    (by simpa [pathConnectedSingularHomologyZeroEquiv_apply] using hx)

/-- Mayer–Vietoris identifies the homology of the cylinder with that of its ends
when there are neither relations between them nor classes from the boundary map. -/
def cylinderSum (n : ℕ) (hf : Injective (singularHomologyMap R (continuousMap f) n))
    [Subsingleton (SingularHomology R C (n + 1))] :
    (SingularHomology R X (n + 1) × SingularHomology R Y (n + 1)) ≃ₗ[R]
      SingularHomology R (DoubleCylinder f g) (n + 1) := by
  let l := (singularHomologyMap R (atLeft f g) (n + 1)).hom
  let r := (singularHomologyMap R (atRight f g) (n + 1)).hom
  refine LinearEquiv.ofBijective (l.coprod r) ⟨?_, ?_⟩
  · rw [injective_iff_map_eq_zero]
    rintro ⟨a, b⟩ h
    obtain ⟨z, h₁, h₂⟩ := (exact_ends R f g (n + 1) a b).mp h
    rw [← h₁, ← h₂, Subsingleton.elim z 0, map_zero, map_zero, neg_zero]
    rfl
  · intro z
    obtain ⟨a, b, hab⟩ := generated R f g n hf z
    exact ⟨(a, b), hab⟩

theorem cylinderSum_apply (n : ℕ) (hf : Injective (singularHomologyMap R (continuousMap f) n))
    [Subsingleton (SingularHomology R C (n + 1))]
    (a : SingularHomology R X (n + 1)) (b : SingularHomology R Y (n + 1)) :
    cylinderSum f g R n hf (a, b) =
      singularHomologyMap R (atLeft f g) (n + 1) a +
        singularHomologyMap R (atRight f g) (n + 1) b :=
  rfl

end TopologyByExample.CWFrame

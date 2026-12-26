/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumAxes
public import TopologyByExample.Theorems.WedgePositiveHomology
public import TopologyByExample.Theorems.WedgeFundamentalGroup
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph

/-!
# Inclusions of the coordinate spheres

The inclusions into the wedge of two spheres induce the direct sum
isomorphism on positive homology. When the vertical sphere is simply
connected, the horizontal inclusion induces an isomorphism on fundamental
groups at each basepoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.CWConnectedSum

open CWComplexes CWManifolds WedgeAt

/-- An open neighbourhood contracting to the south pole, keeping it fixed. -/
theorem poleNeighbourhood (n : ℕ) :
    ∃ U : Set (EuclSphere n), IsOpen U ∧ ∃ h : euclSphereSouthPole n ∈ U,
      Nonempty (PointedContraction (⟨euclSphereSouthPole n, h⟩ : U)) := by
  let p := euclSphereSouthPole n
  let c : CellAttach _ {p} n := attachOfMap isClosed_singleton (euclSphereCellMap n)
    (continuousOn_euclSphereCellMap n) (euclSphereCellPartialEquiv n).bijOn
    (fun _ h ↦ euclSphereCellMap_eq_southPole_of_mem_sphere h)
  obtain ⟨f, hf⟩ := (euclSphere_homogeneous n).out p c.center
  have hp : p ∈ f ⁻¹' ({p}ᶜ : Set _) := by
    rw [Set.mem_preimage, hf]
    exact c.center_mem_compl
  let e := (f.subtype (p := fun z ↦ z ∈ f ⁻¹' ({p}ᶜ : Set _))
    (q := fun z ↦ z ∈ ({p}ᶜ : Set _)) fun _ ↦ Iff.rfl).trans
    (c.eBall.symm.trans Homeomorph.unitBall.symm)
  exact ⟨_, isClosed_singleton.isOpen_compl.preimage f.continuous, hp,
    ⟨chartContraction _ e⟩⟩

variable (m n : ℕ)

/-- Inclusion of the vertical sphere. -/
@[expose] def vertical : C(EuclSphere n, SphereWedge m n) := ⟨inl, continuous_inl⟩

/-- Inclusion of the horizontal sphere. -/
@[expose] def horizontal : C(EuclSphere m, SphereWedge m n) := ⟨inr, continuous_inr⟩

/-- Adding a simply connected vertical sphere leaves the fundamental group unchanged. -/
theorem horizontal_bijective (x : EuclSphere m) :
    Function.Bijective (FundamentalGroup.map (horizontal m (n + 2)) x) := by
  obtain ⟨U, hU, hp, ⟨cp⟩⟩ := poleNeighbourhood (n + 2)
  obtain ⟨V, hV, hq, ⟨cq⟩⟩ := poleNeighbourhood m
  have := euclSphere_simplyConnected n
  exact bijective_fundamentalGroup_map_inr hU hV hp hq cp cq x

variable (R : Type) [CommRing R]

/-- Positive homology of the two coordinate spheres combines by direct sum. -/
@[expose] def axesHomology (k : ℕ) :
    (SingularHomology R (EuclSphere n) (k + 1) × SingularHomology R (EuclSphere m) (k + 1))
      ≃ₗ[R] SingularHomology R (SphereWedge m n) (k + 1) := by
  refine LinearEquiv.ofBijective
    ((singularHomologyMap R (vertical m n) (k + 1)).hom.coprod
      (singularHomologyMap R (horizontal m n) (k + 1)).hom) ?_
  obtain ⟨U, hU, hp, ⟨cp⟩⟩ := poleNeighbourhood n
  obtain ⟨V, hV, hq, ⟨cq⟩⟩ := poleNeighbourhood m
  exact bijective_positiveHomologySum R hU hV hp hq cp cq k

/-- The sum isomorphism acts by the two inclusions. -/
theorem axesHomology_apply (k : ℕ) (x : SingularHomology R (EuclSphere n) (k + 1))
    (y : SingularHomology R (EuclSphere m) (k + 1)) :
    axesHomology m n R k (x, y) = singularHomologyMap R (vertical m n) (k + 1) x +
      singularHomologyMap R (horizontal m n) (k + 1) y :=
  rfl

/-- If the horizontal sphere has vanishing homology in positive degree
then the vertical inclusion induces an isomorphism in that degree. -/
theorem vertical_bijective (k : ℕ) [Subsingleton (SingularHomology R (EuclSphere m) (k + 1))] :
    Function.Bijective (singularHomologyMap R (vertical m n) (k + 1)) := by
  let : Unique (SingularHomology R (EuclSphere m) (k + 1)) := uniqueOfSubsingleton 0
  let e := LinearEquiv.prodUnique.symm.trans (axesHomology m n R k)
  have he : ⇑e = ⇑(singularHomologyMap R (vertical m n) (k + 1)) := by
    ext x
    change axesHomology m n R k (x, default) = _
    rw [Subsingleton.elim default 0, axesHomology_apply, map_zero, add_zero]
  exact he ▸ e.bijective

end TopologyByExample.CWConnectedSum

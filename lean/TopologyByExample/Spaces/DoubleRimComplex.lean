/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRim
public import TopologyByExample.Theorems.CWSphereGadgets

/-!
# The order complex of a wedge of two rim unions

Realizing the specialization order gives a compact CW complex.
McCord's comparison preserves asphericity and identifies its homology
in positive degrees with two copies of the homology of a rim union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample.DoubleRim

open FinitePoset.HigmanAspherical

/-- The geometric realization of the specialization order of the finite wedge. -/
abbrev Space : Type := FiniteT0.OrderRealization Model

/-- The open simplices of the order complex are its cells. -/
theorem cw : CWComplexSpace Space :=
  @McCord.Realization.cwComplexSpace Model (specializationOrder Model) (Fintype.ofFinite Model)

/-- The complex is covered by finitely many closed simplices. -/
theorem compact : CompactSpace Space :=
  @McCord.compactSpace_realization Model (specializationOrder Model) (Fintype.ofFinite Model)

/-- McCord's comparison preserves the single path component of the wedge. -/
theorem pathConnected : PathConnectedSpace Space := by
  have := Model.pathConnected
  exact FiniteT0.orderRealization_pathConnected Model

/-- The higher homotopy groups vanish by comparison with the finite wedge. -/
theorem asph : AsphericalSpace Space := by
  let : Preorder Model := (specializationOrder Model).toPreorder
  let : Topology.IsUpperSet Model := FiniteT0.isUpperSet_specializationOrder Model
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := Model)
  exact (@McCord.Realization.asphericalSpace_iff Model (specializationOrder Model)
    (Fintype.ofFinite Model)).mpr ((Homeomorph.asphericalSpace_iff e).mpr Model.asph)

/-- A point from each open simplex gives finitely many isotopy representatives. -/
theorem reps : SphereGadgets.HasFiniteIsotopyReps Space :=
  @SphereGadgets.realization_hasFiniteIsotopyReps Model (specializationOrder Model)
    (Fintype.ofFinite Model)

/-- Each isotopy class is contained in a homeomorphism orbit. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace Space := reps.finitelyManyOrbits

/-- When the ends have vanishing positive homology, each copy contributes
one generator in degree three and nothing in the other positive degrees. -/
theorem groups {R : Type} [CommRing R] [IsNoetherianRing R]
    (hz : ∀ n, 1 ≤ n → Subsingleton (SingularHomology R FreeRim.Model n)) :
    Nonempty (SingularHomology R Space 3 ≃ₗ[R] R × R) ∧
    ∀ n, 1 ≤ n → n ≠ 3 → Subsingleton (SingularHomology R Space n) := by
  obtain ⟨⟨e⟩, hv⟩ := FreeRim.homology hz
  let f := FiniteT0.singularHomologyOrderRealizationEquiv Model R
  constructor
  · obtain ⟨g⟩ := Model.groups R 2
    exact ⟨((f 3).trans g).trans (e.prodCongr e)⟩
  · rintro (_ | n) hn h
    · exact (Nat.not_succ_le_zero _ hn).elim
    obtain ⟨g⟩ := Model.groups R n
    have := hv _ hn h
    exact ((f _).trans g).injective.subsingleton

end TopologyByExample.DoubleRim

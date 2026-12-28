/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.Atlas
public import TopologyByExample.Theorems.OrderRealizationCW
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Spaces.SeifertOrder.Homology

/-!
# Homology and elementary properties of the eighty-vertex order complex

The greatest-vertex map identifies the singular homology of the
realization with that of the finite order in the upper set topology.
The order carries a fifth-order symmetry and its realization has no
fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Topology TopologyByExample.McCord

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

/-- The upper sets recover the given topology of the finite order. -/
def upper : WithUpperSet sphere.Space ≃ₜ sphere.Space := IsUpperSet.WithUpperSetHomeomorph

/-- McCord's comparison at the eighty-vertex realization. -/
def compare : WeakComparison Space (WithUpperSet sphere.Space) :=
  Realization.weakComparison

/-- There are finitely many simplices. -/
theorem compact : CompactSpace Space := compactSpace_realization

/-- The relative interiors of the chain simplices give a CW structure. -/
theorem cw : CWComplexSpace Space :=
  ⟨Realization.t2Space, ⟨Realization.cwComplex⟩⟩

/-- The comparability graph is connected. -/
theorem pathConnected : PathConnectedSpace Space :=
  compare.pathConnectedSpace_iff.mpr (upper.symm.pathConnectedSpace)

/-- A cycle of order five acts freely on the realization. -/
theorem no_fixed : ¬ HomeomorphismFixedPointProperty Space := by
  intro h
  obtain ⟨w, hw⟩ := h.out rotation
  exact rotation_ne w hw

/-- The symmetry moves a point. -/
theorem nontrivial : Nontrivial Space := by
  obtain ⟨w⟩ := pathConnected.nonempty
  exact ⟨rotation w, w, rotation_ne w⟩

private theorem homology :
    (⟨false, false, true, true⟩ : HomologyValues).Agrees sphere.Space :=
  HomologyCert.Free80.same_order ▸ HomologyCert.Free80.agrees

/-- The integral homology vanishes in degree one. -/
theorem trivialFirst : TrivialFirstHomologySpace Space :=
  compare.trivialFirstHomologySpace_iff.mpr ((Homeomorph.trivialFirstHomologySpace_iff upper).mpr
    (homology.trivialFirstHomology.mpr rfl))

/-- All integral homology groups are torsion free. -/
theorem torsionFree : TorsionFreeHomologySpace Space :=
  compare.torsionFreeHomologySpace_iff.mpr ((Homeomorph.torsionFreeHomologySpace_iff upper).mpr
    (homology.torsionFreeHomology.mpr rfl))

/-- The order has Euler number zero. -/
theorem euler : EulerCharacteristicZeroSpace Space :=
  compare.eulerCharacteristicZeroSpace_iff.mpr
    ((Homeomorph.eulerCharacteristicZeroSpace_iff upper).mpr
      (sphere.eulerCharacteristicZeroSpace_iff.mpr (by decide +kernel)))

end TopologyByExample.FinitePoset.SmallOrders.Seifert

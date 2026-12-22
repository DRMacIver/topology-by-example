/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSurfaceBase
public import TopologyByExample.Spaces.CWSurfaceHomologyChains

/-!
# Homology of the realisations of the two six-square surfaces

Numbering the cells by dimension identifies the double cylinder with the
order used for the chain calculation. McCord's comparison transfers the
integral homology and Euler characteristic to the geometric realisation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample.CWSurface

open FinitePoset Chains

variable (twisted : Bool)

/-- Reorder the vertices and edges by dimension and the faces along the dual tree. -/
private def labels (x : (code twisted).Space) : Fin 22 :=
  let a := [0, 1, 5, 6, 2, 3, 4, 7, 8, 9, 10, 11, 14, 15, 18, 19, 20, 21, 12, 13, 16, 17]
  ⟨a.getD x.val 0, (show ∀ i : (code twisted).Space, a.getD i.val 0 < 22 by
    cases twisted <;> decide +kernel) x⟩

private theorem reflects (x y : (code twisted).Space) :
    number twisted (labels twisted x) ≤ number twisted (labels twisted y) ↔ x ≤ y := by
  cases twisted <;> decide +revert +kernel

private def renumber : (code twisted).Space ≃o Model twisted := by
  have onto : Function.Surjective (labels twisted) := by cases twisted <;> decide +kernel
  let f := (number twisted) ∘ (labels twisted)
  have inj : Function.Injective f := fun x y e ↦
    le_antisymm ((reflects twisted x y).mp e.le) ((reflects twisted y x).mp e.ge)
  exact ⟨Equiv.ofBijective f ⟨inj, (number twisted).surjective.comp onto⟩, reflects twisted _ _⟩

private def relabel : WeakComparison (Model twisted) (code twisted).Space :=
  WeakComparison.ofHomeomorph (homeomorphOfOrderIso (renumber twisted).symm)

/-- Integral homology has torsion precisely when one circle is twisted. -/
theorem homology : TorsionFreeHomologySpace (Space twisted) ↔ ¬twisted := by
  rw [(comparison twisted).torsionFreeHomologySpace_iff,
    (upper twisted).torsionFreeHomologySpace_iff, (relabel twisted).torsionFreeHomologySpace_iff,
    (agrees twisted).torsionFreeHomology]
  cases twisted <;> decide

/-- A free generator survives in first homology in either case. -/
theorem first : ¬TrivialFirstHomologySpace (Space twisted) := by
  rw [(comparison twisted).trivialFirstHomologySpace_iff,
    (upper twisted).trivialFirstHomologySpace_iff, (relabel twisted).trivialFirstHomologySpace_iff,
    (agrees twisted).trivialFirstHomology]
  exact Bool.false_ne_true

/-- There are 22 vertices, 72 edges and 48 triangles in the barycentric subdivision. -/
theorem eulerNumber : FiniteT0.eulerNumber (code twisted).Space = -2 := by
  rw [Code.eulerNumber_space]
  cases twisted <;> decide +kernel

/-- Both surfaces have nonzero Euler characteristic. -/
theorem euler : ¬EulerCharacteristicZeroSpace (Space twisted) := by
  rw [(comparison twisted).eulerCharacteristicZeroSpace_iff,
    (upper twisted).eulerCharacteristicZeroSpace_iff,
    (relabel twisted).eulerCharacteristicZeroSpace_iff,
    FiniteT0.eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, eulerNumber]
  decide

end TopologyByExample.CWSurface

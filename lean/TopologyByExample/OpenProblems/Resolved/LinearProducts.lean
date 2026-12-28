/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer012
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.Separation

/-!
# Products of linearly Lindelöf `p`-spaces

Kunen's space is locally compact, Hausdorff and linearly Lindelöf, but not Lindelöf. A locally
compact space is open in its Čech–Stone compactification, so it is a `p`-space. Its product with
a one-point space is homeomorphic to it. So the product of two linearly Lindelöf Tychonoff
`p`-spaces need not be Lindelöf, even if one of them is a point.

## References

* K. Kunen, *Locally compact linearly Lindelöf spaces*, Comment. Math. Univ. Carolin. 43 (2002).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LinearProducts

/-- A space that is open in its Čech–Stone compactification satisfies the defining condition of
`p`-spaces. -/
theorem exists_stars {X : Type} [TopologicalSpace X]
    (h : IsOpen (range (stoneCechUnit : X → StoneCech X))) :
    ∃ 𝒰 : ℕ → Set (Set (StoneCech X)),
      (∀ n, (∀ U ∈ 𝒰 n, IsOpen U) ∧ range (stoneCechUnit : X → StoneCech X) ⊆ ⋃₀ 𝒰 n) ∧
      ∀ x : X, (⋂ n, starPoint (stoneCechUnit x) (𝒰 n)) ⊆
        range (stoneCechUnit : X → StoneCech X) := by
  refine ⟨fun _ ↦ {range stoneCechUnit}, fun n ↦ ⟨by rintro U rfl; exact h, by simp⟩,
    fun x y hy ↦ ?_⟩
  obtain ⟨U, ⟨rfl, -⟩, hyU⟩ := mem_iInter.mp hy 0
  exact hyU

/-- A locally compact Hausdorff space is open in its Čech–Stone compactification. -/
theorem isOpen_range_unit {X : Type} [TopologicalSpace X] [LocallyCompactSpace X] [T2Space X] :
    IsOpen (range (stoneCechUnit : X → StoneCech X)) := by
  have : CompletelyRegularSpace X :=
    completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace
  exact isOpen_range_of_isDenseInducing isDenseInducing_stoneCechUnit

/-- The product of two linearly Lindelöf Tychonoff `p`-spaces need not be Lindelöf. -/
public theorem op2579 : ¬Opit2Ch18To37.ArhangelskiiProductTwoLinearlyLindelofPSpacesLindelof := by
  intro h
  have : LindelofSpace (Solutions.TbeOp0375.Space × Unit) :=
    h _ Unit inferInstance inferInstance Solutions.TbeOp0375.linearlyLindelofSpace
      (fun 𝒰 _ hc _ ↦ ⟨𝒰, Subset.rfl, (toFinite 𝒰).countable, hc⟩)
      (exists_stars isOpen_range_unit) (exists_stars isOpen_range_unit)
  exact Solutions.TbeOp0375.not_lindelofSpace
    (Homeomorph.prodPUnit Solutions.TbeOp0375.Space).symm.isClosedEmbedding.LindelofSpace

end TopologyByExample.OpenProblems.Resolved.LinearProducts

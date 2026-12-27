/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DiscreteTailExtension
public import TopologyByExample.Theorems.IsolatedComplementNormal
public import TopologyByExample.Theorems.IsolatedComplementCovers
public import TopologyByExample.Theorems.StrongZeroDimensionalRetracts
import Mathlib.Tactic.TypeStar

/-!
# Separation and covers of extensions by isolated points

Apply the retraction theorems to discrete tails, private sequences and
the extension by two private leaves.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace DiscreteTailExtension

/-- The discrete tail extension preserves and reflects normality. -/
theorem normal_iff : NormalSpace (DiscreteTailExtension X) ↔ NormalSpace X :=
  (IsolatedComplement.normality_iff continuous_proj embedding leftInverse open_off_root).1

/-- The discrete tail extension preserves and reflects complete normality. -/
theorem completelyNormal_iff :
    CompletelyNormalSpace (DiscreteTailExtension X) ↔ CompletelyNormalSpace X :=
  (IsolatedComplement.normality_iff continuous_proj embedding leftInverse open_off_root).2

/-- The discrete tail extension preserves and reflects strong zero-dimensionality. -/
theorem stronglyZeroDimensional_iff :
    StronglyZeroDimensionalSpace (DiscreteTailExtension X) ↔ StronglyZeroDimensionalSpace X :=
  StronglyZeroDimensionalSpace.iff_of_isolated_compl continuous_proj embedding.continuous
    leftInverse open_off_root

/-- The discrete tail extension preserves and reflects paracompactness. -/
theorem paracompact_iff : ParacompactSpace (DiscreteTailExtension X) ↔ ParacompactSpace X :=
  (IsolatedComplement.covering_iff continuous_proj embedding leftInverse open_off_root).1

/-- The discrete tail extension preserves and reflects countable paracompactness. -/
theorem countablyParacompact_iff :
    CountablyParacompactSpace (DiscreteTailExtension X) ↔ CountablyParacompactSpace X :=
  (IsolatedComplement.covering_iff continuous_proj embedding leftInverse open_off_root).2.1

/-- The discrete tail extension preserves and reflects metacompactness. -/
theorem metacompact_iff : MetacompactSpace (DiscreteTailExtension X) ↔ MetacompactSpace X :=
  (IsolatedComplement.covering_iff continuous_proj embedding leftInverse open_off_root).2.2.1

/-- The discrete tail extension preserves and reflects countable metacompactness. -/
theorem countablyMetacompact_iff :
    CountablyMetacompactSpace (DiscreteTailExtension X) ↔ CountablyMetacompactSpace X :=
  (IsolatedComplement.covering_iff continuous_proj embedding leftInverse open_off_root).2.2.2

end DiscreteTailExtension

namespace FiniteLeafExtension

private theorem open_off_range (z : FiniteLeafExtension X) (hz : z ∉ range base) :
    IsOpen ({z} : Set (FiniteLeafExtension X)) := by
  cases z with
  | base x => exact (hz (mem_range_self _)).elim
  | leaf p => exact (clopen_leaf p).isOpen

/-- The private sequence extension preserves and reflects normality. -/
theorem normal_iff : NormalSpace (FiniteLeafExtension X) ↔ NormalSpace X :=
  (IsolatedComplement.normality_iff continuous_proj embedding (fun _ ↦ rfl) open_off_range).1

/-- The private sequence extension preserves and reflects complete normality. -/
theorem completelyNormal_iff :
    CompletelyNormalSpace (FiniteLeafExtension X) ↔ CompletelyNormalSpace X :=
  (IsolatedComplement.normality_iff continuous_proj embedding (fun _ ↦ rfl) open_off_range).2

/-- The private sequence extension preserves and reflects paracompactness. -/
theorem paracompact_iff : ParacompactSpace (FiniteLeafExtension X) ↔ ParacompactSpace X :=
  (IsolatedComplement.covering_iff continuous_proj embedding (fun _ ↦ rfl) open_off_range).1

/-- The private sequence extension preserves and reflects countable paracompactness. -/
theorem countablyParacompact_iff :
    CountablyParacompactSpace (FiniteLeafExtension X) ↔ CountablyParacompactSpace X :=
  (IsolatedComplement.covering_iff continuous_proj embedding (fun _ ↦ rfl) open_off_range).2.1

end FiniteLeafExtension

/-- The two private leaves per point preserve and reflect countable paracompactness. -/
theorem PrivateExtension.countablyParacompact_iff :
    CountablyParacompactSpace (PrivateExtension X) ↔ CountablyParacompactSpace X := by
  refine (IsolatedComplement.covering_iff continuous_proj embedding (fun _ ↦ rfl) ?_).2.1
  rintro (x | ⟨x, i⟩) hx
  · exact (hx (mem_range_self _)).elim
  exact open_leaf x i

end TopologyByExample

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# Standard combinations of separation and covering properties

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.PropertyCombinations

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace RegularHausdorff

/-- Being regular Hausdorff is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (RegularSpace X ∧ T2Space X) ↔
      (RegularSpace Y ∧ T2Space Y) := by
  rw [Homeomorph.regularSpace_iff e,
    Homeomorph.t2Space_iff e]

/-- The defining conditions for being regular Hausdorff. -/
theorem intro [RegularSpace X] [T2Space X] :
    RegularSpace X ∧ T2Space X :=
  ⟨inferInstance, inferInstance⟩

/-- A space that is regular Hausdorff is regular. -/
theorem toRegular (h : RegularSpace X ∧ T2Space X) :
    RegularSpace X := h.1

/-- A space that is regular Hausdorff is Hausdorff. -/
theorem toT2 (h : RegularSpace X ∧ T2Space X) :
    T2Space X := h.2

end RegularHausdorff

namespace Tychonoff

/-- Being Tychonoff is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (CompletelyRegularSpace X ∧ T2Space X) ↔
      (CompletelyRegularSpace Y ∧ T2Space Y) := by
  rw [Homeomorph.completelyRegularSpace_iff e,
    Homeomorph.t2Space_iff e]

/-- The defining conditions for being Tychonoff. -/
theorem intro [CompletelyRegularSpace X] [T2Space X] :
    CompletelyRegularSpace X ∧ T2Space X :=
  ⟨inferInstance, inferInstance⟩

/-- A space that is Tychonoff is completely regular. -/
theorem toCompletelyRegular (h : CompletelyRegularSpace X ∧ T2Space X) :
    CompletelyRegularSpace X := h.1

/-- A space that is Tychonoff is Hausdorff. -/
theorem toT2 (h : CompletelyRegularSpace X ∧ T2Space X) :
    T2Space X := h.2

end Tychonoff

namespace NormalHausdorff

/-- Being normal Hausdorff is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (NormalSpace X ∧ T2Space X) ↔
      (NormalSpace Y ∧ T2Space Y) := by
  rw [Homeomorph.normalSpace_iff e,
    Homeomorph.t2Space_iff e]

/-- The defining conditions for being normal Hausdorff. -/
theorem intro [NormalSpace X] [T2Space X] :
    NormalSpace X ∧ T2Space X :=
  ⟨inferInstance, inferInstance⟩

/-- A space that is normal Hausdorff is normal. -/
theorem toNormal (h : NormalSpace X ∧ T2Space X) :
    NormalSpace X := h.1

/-- A space that is normal Hausdorff is Hausdorff. -/
theorem toT2 (h : NormalSpace X ∧ T2Space X) :
    T2Space X := h.2

end NormalHausdorff

namespace CompletelyNormalHausdorff

/-- Being completely normal Hausdorff is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (CompletelyNormalSpace X ∧ T2Space X) ↔
      (CompletelyNormalSpace Y ∧ T2Space Y) := by
  rw [Homeomorph.completelyNormalSpace_iff e,
    Homeomorph.t2Space_iff e]

/-- The defining conditions for being completely normal Hausdorff. -/
theorem intro [CompletelyNormalSpace X] [T2Space X] :
    CompletelyNormalSpace X ∧ T2Space X :=
  ⟨inferInstance, inferInstance⟩

/-- A space that is completely normal Hausdorff is completely normal. -/
theorem toCompletelyNormal (h : CompletelyNormalSpace X ∧ T2Space X) :
    CompletelyNormalSpace X := h.1

/-- A space that is completely normal Hausdorff is Hausdorff. -/
theorem toT2 (h : CompletelyNormalSpace X ∧ T2Space X) :
    T2Space X := h.2

end CompletelyNormalHausdorff

namespace PerfectlyNormalT1

/-- Being perfectly normal T₁ is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (PerfectlyNormalSpace X ∧ T1Space X) ↔
      (PerfectlyNormalSpace Y ∧ T1Space Y) := by
  rw [Homeomorph.perfectlyNormalSpace_iff e,
    Homeomorph.t1Space_iff e]

/-- The defining conditions for being perfectly normal T₁. -/
theorem intro [PerfectlyNormalSpace X] [T1Space X] :
    PerfectlyNormalSpace X ∧ T1Space X :=
  ⟨inferInstance, inferInstance⟩

/-- A space that is perfectly normal T₁ is perfectly normal. -/
theorem toPerfectlyNormal (h : PerfectlyNormalSpace X ∧ T1Space X) :
    PerfectlyNormalSpace X := h.1

/-- A space that is perfectly normal T₁ is T₁. -/
theorem toT1 (h : PerfectlyNormalSpace X ∧ T1Space X) :
    T1Space X := h.2

end PerfectlyNormalT1

namespace Polish

/-- Being Polish is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ↔
      (TopologicalSpace.SeparableSpace Y ∧ TopologicalSpace.IsCompletelyMetrizableSpace Y) := by
  rw [Homeomorph.separableSpace_iff e,
    Homeomorph.isCompletelyMetrizableSpace_iff e]

/-- The defining conditions for being Polish. -/
theorem intro [TopologicalSpace.SeparableSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X :=
  ⟨inferInstance, inferInstance⟩

/-- A space that is Polish is separable. -/
theorem toSeparable
    (h : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :
    TopologicalSpace.SeparableSpace X := h.1

/-- A space that is Polish is completely metrizable. -/
theorem toCompletelyMetrizable
    (h : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :
    TopologicalSpace.IsCompletelyMetrizableSpace X := h.2

end Polish

namespace Stonean

/-- Being Stonean is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) ↔
      (CompactSpace Y ∧ T2Space Y ∧ ExtremallyDisconnected Y) := by
  rw [Homeomorph.compactSpace_iff e,
    Homeomorph.t2Space_iff e,
    Homeomorph.extremallyDisconnected_iff e]

/-- The defining conditions for being Stonean. -/
theorem intro [CompactSpace X] [T2Space X] [ExtremallyDisconnected X] :
    CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-- A space that is Stonean is compact. -/
theorem toCompact (h : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    CompactSpace X := h.1

/-- A space that is Stonean is Hausdorff. -/
theorem toT2 (h : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    T2Space X := h.2.1

/-- A space that is Stonean is extremally disconnected. -/
theorem toExtremallyDisconnected (h : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    ExtremallyDisconnected X := h.2.2

end Stonean

namespace ContinuumSpace

/-- Being a continuum is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ↔
      (CompactSpace Y ∧ T2Space Y ∧ PreconnectedSpace Y) := by
  rw [Homeomorph.compactSpace_iff e,
    Homeomorph.t2Space_iff e,
    Homeomorph.preconnectedSpace_iff e]

/-- The defining conditions for being a continuum. -/
theorem intro [CompactSpace X] [T2Space X] [PreconnectedSpace X] :
    CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-- A space that is a continuum is compact. -/
theorem toCompact (h : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    CompactSpace X := h.1

/-- A space that is a continuum is Hausdorff. -/
theorem toT2 (h : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    T2Space X := h.2.1

/-- A space that is a continuum is connected. -/
theorem toConnected (h : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    PreconnectedSpace X := h.2.2

end ContinuumSpace

namespace StoneSpace

/-- Being a Stone space is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ↔
      (CompactSpace Y ∧ T2Space Y ∧ TotallyDisconnectedSpace Y) := by
  rw [Homeomorph.compactSpace_iff e,
    Homeomorph.t2Space_iff e,
    Homeomorph.totallyDisconnectedSpace_iff e]

/-- The defining conditions for being a Stone space. -/
theorem intro [CompactSpace X] [T2Space X] [TotallyDisconnectedSpace X] :
    CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-- A space that is a Stone space is compact. -/
theorem toCompact (h : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    CompactSpace X := h.1

/-- A space that is a Stone space is Hausdorff. -/
theorem toT2 (h : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    T2Space X := h.2.1

/-- A space that is a Stone space is totally disconnected. -/
theorem toTotallyDisconnected (h : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TotallyDisconnectedSpace X := h.2.2

end StoneSpace

end TopologyByExample.PropertyCombinations

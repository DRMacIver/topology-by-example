/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.SeparationMore
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Open embeddings and one-point compactifications

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section
open Set Topology
namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Semi-Hausdorff separation pulls back along open embeddings. -/
theorem semiHausdorff_of_open_embedding {f : X → Y} (hf : IsOpenEmbedding f)
    (h : SemiHausdorffSpace Y) : SemiHausdorffSpace X := by
  constructor
  intro x y hxy
  obtain ⟨U, hu, hx, hy⟩ := h.out (hf.injective.ne hxy)
  refine ⟨f ⁻¹' U, ?_, hx, hy⟩
  rw [isRegularOpen_iff, ← hf.isOpenMap.preimage_closure_eq_closure_preimage hf.continuous,
    ← hf.isOpenMap.preimage_interior_eq_interior_preimage hf.continuous, isRegularOpen_iff.mp hu]

/-- One-point compactification reflects semi-Hausdorff separation. -/
theorem semiHausdorff_of_onePoint : SemiHausdorffSpace (OnePoint X) → SemiHausdorffSpace X :=
  semiHausdorff_of_open_embedding OnePoint.isOpenEmbedding_coe

/-- Compactness of the original space makes the extra point isolated, so openness of
a closure can be tested on its trace. -/
theorem extremallyDisconnected_onePoint_of_compact :
    CompactSpace X → ExtremallyDisconnected X → ExtremallyDisconnected (OnePoint X) := by
  intro h he
  constructor
  intro U ho
  have hm : IsOpen ((↑) ⁻¹' closure U : Set X) := by
    rw [OnePoint.isOpenMap_coe.preimage_closure_eq_closure_preimage OnePoint.continuous_coe]
    exact he.open_closure _ (ho.preimage OnePoint.continuous_coe)
  exact OnePoint.isOpen_def.mpr ⟨fun _ ↦ hm.isClosed_compl.isCompact, hm⟩

end TopologyByExample

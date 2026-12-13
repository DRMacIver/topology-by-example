/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Ops
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Theorems.RightOrderOmegaOneTail

/-!
# TBE-OP-5175: normal, connected, not 1st cnt, separable, not Lindelöf, weakly locally compact

We prove the row using `RightOrderOmegaOneTail (CofiniteTopology ℝ)`. The cofinite real line is
compact, separable, and not first countable. Attaching a right-order `ω₁` tail yields an
ultraconnected (hence normal and connected), separable, weakly locally compact space that is
neither Lindelöf nor first countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5175

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5175 holds: `RightOrderOmegaOneTail (CofiniteTopology ℝ)` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x032NormalAndConnectedAndNotFirstCountableAndSeparaH062151 := by
  have : TopologicalSpace.SeparableSpace (_root_.CofiniteTopology ℝ) := CofiniteReal.separableSpace
  have hNorm : NormalSpace (RightOrderOmegaOneTail (_root_.CofiniteTopology ℝ)) := by
    refine ⟨fun s t hs ht hst ↦ ?_⟩
    rcases Set.eq_empty_or_nonempty s with rfl | ⟨x, hx⟩
    · exact ⟨∅, Set.univ, isOpen_empty, isOpen_univ, Set.empty_subset _, Set.subset_univ _,
        disjoint_bot_left⟩
    · rcases Set.eq_empty_or_nonempty t with rfl | ⟨y, hy⟩
      · exact ⟨Set.univ, ∅, isOpen_univ, isOpen_empty, Set.subset_univ _, Set.empty_subset _,
          disjoint_bot_right⟩
      · obtain ⟨z, hzx, hzy⟩ :=
          UltraconnectedSpace.closure_inter_closure_nonempty x y
        have hz1 : z ∈ s := hs.closure_subset_iff.2 (Set.singleton_subset_iff.2 hx) hzx
        have hz2 : z ∈ t := ht.closure_subset_iff.2 (Set.singleton_subset_iff.2 hy) hzy
        exact (Set.disjoint_left.1 hst hz1 hz2).elim
  refine ⟨RightOrderOmegaOneTail (_root_.CofiniteTopology ℝ), inferInstance,
    inferInstance,
    rot_not_firstCountableTopology CofiniteReal.not_firstCountableTopology,
    RightOrderOmegaOneTail.not_lindelofSpace,
    hNorm,
    rot_separableSpace_of_nonempty,
    rot_weaklyLocallyCompactSpace_of_compact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5175

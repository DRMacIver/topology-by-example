/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.UniformConeCovering
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Ops
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5225: path conn, loc conn, not LPC, 1st cnt, not 2nd cnt, sep, σ-comp, not cnt comp, WLC

We prove the row using `Gao.Space × Helly.Space`. Both factors are path connected, locally
connected, first countable, separable, σ-compact, and weakly locally compact; `Gao.Space` is not
countably metacompact (hence not countably compact) and not locally path connected, while
`Helly.Space` is not hereditarily separable (hence not second countable). A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5225

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5225 holds: `Gao.Space × Helly.Space` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA9x096PathConnectedAndLocallyConnectedAndNotLocallyPaH76474A := by
  have : InjectivelyPathConnectedSpace Helly.Space := Helly.injectivelyPathConnectedSpace
  have : LocallyInjectivelyPathConnectedSpace Helly.Space
      := Helly.locallyInjectivelyPathConnectedSpace
  have : LocallyConnectedSpace Gao.Space :=
    locallyConnectedSpace_iff_connected_subsets.2 fun x s hs ↦ by
      obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.1 hs
      exact ⟨U, hUo.mem_nhds hxU,
        (PreirreducibleSpace.isPreirreducible_univ.open_subset hUo
          (Set.subset_univ _)).isPreconnected, hUs⟩
  have : SigmaCompactSpace Gao.Space := sigmaCompactSpace_of_countable
  have hnot2 : ¬SecondCountableTopology Helly.Space := fun _ ↦
    CompactHausdorff.helly_not_hereditarilySeparable ⟨fun _ ↦ inferInstance⟩
  have hnotCC : ¬CountablyCompactSpace Gao.Space := fun _ ↦
    Gao.not_countablyMetacompactSpace inferInstance
  refine ⟨Gao.Space × Helly.Space, inferInstance,
    fun h ↦ hnotCC (countablyCompactSpace_of_prod_left (Y := Helly.Space)),
    inferInstance,
    inferInstance,
    fun h ↦ Gao.not_locallyPathConnectedSpace (locallyPathConnectedSpace_prod_iff.1 h).1,
    inferInstance,
    fun h ↦ hnot2 (secondCountableTopology_of_prod_right (X := Gao.Space)),
    inferInstance,
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5225

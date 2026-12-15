/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5223: conn, loc conn, not LPC, 1st cnt, not 2nd cnt, sep, Lindelöf, not compact, WLC

We prove the row using `Gao.Space × Helly.Space`. Both factors are connected, locally connected,
first countable, separable, and weakly locally compact; `Gao.Space` is Lindelöf (being second
countable), not compact (not countably metacompact), and not locally path connected, while
`Helly.Space` is compact and not hereditarily separable (hence not second countable). A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5223

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5223 holds: `Gao.Space × Helly.Space` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA9x094ConnectedAndLocallyConnectedAndNotLocallyPathCoH791BBF := by
  have : InjectivelyPathConnectedSpace Helly.Space := Helly.injectivelyPathConnectedSpace
  have : LocallyInjectivelyPathConnectedSpace Helly.Space
      := Helly.locallyInjectivelyPathConnectedSpace
  have : LocallyConnectedSpace Gao.Space :=
    locallyConnectedSpace_iff_connected_subsets.2 fun x s hs ↦ by
      obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.1 hs
      exact ⟨U, hUo.mem_nhds hxU,
        (PreirreducibleSpace.isPreirreducible_univ.open_subset hUo
          (Set.subset_univ _)).isPreconnected, hUs⟩
  have : LindelofSpace (Gao.Space × Helly.Space) := lindelofSpace_prod_of_compactSpace
  have hnot2 : ¬SecondCountableTopology Helly.Space := fun _ ↦
    CompactHausdorff.helly_not_hereditarilySeparable ⟨fun _ ↦ inferInstance⟩
  have hnotComp : ¬CompactSpace Gao.Space := fun _ ↦
    Gao.not_countablyMetacompactSpace inferInstance
  refine ⟨Gao.Space × Helly.Space, inferInstance,
    fun h ↦ hnotComp (compactSpace_prod_iff.1 h).1,
    inferInstance,
    inferInstance,
    inferInstance,
    inferInstance,
    fun h ↦ Gao.not_locallyPathConnectedSpace (locallyPathConnectedSpace_prod_iff.1 h).1,
    fun h ↦ hnot2 (secondCountableTopology_of_prod_right (X := Gao.Space)),
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5223

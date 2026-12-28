/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import TopologyByExample.Theorems.HyperspaceDimension.Bound

/-!
# TBE-OP-1236. The subcontinuum hyperspace above dimension one

For a metric continuum of dimension greater than one the hyperspace has
infinite covering dimension. The catalogue's hyperspace uses closed sets and the
main theorem uses compact sets. The canonical inclusion is a closed embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved

open HyperspaceDimension PearlTopologyProceedings2

private theorem hyperspace_embedding (X : Type) [MetricSpace X] [CompactSpace X] :
    ∃ e : Hyperspace X → SubcontinuumHyperspace X, IsClosedEmbedding e := by
  have : CompactSpace (Hyperspace X) := isCompact_iff_compactSpace.mp
    Solutions.TbeOp0932.isClosed_connected_compacts.isCompact
  let f : Hyperspace X → VietorisHyperspace X :=
    fun K ↦ ⟨K.val, K.val.isCompact.isClosed, K.val.nonempty⟩
  have hf : Continuous f := by
    apply continuous_generateFrom_iff.mpr
    rintro _ (⟨V, ho, rfl⟩ | ⟨V, ho, rfl⟩)
    · exact (NonemptyCompacts.isOpen_subsets_of_isOpen ho).preimage continuous_subtypeVal
    · exact (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen ho).preimage continuous_subtypeVal
  let e : Hyperspace X → SubcontinuumHyperspace X := fun K ↦ ⟨f K, K.property⟩
  have he : Continuous e := hf.subtype_mk _
  exact ⟨e, he.isClosedEmbedding fun A B h ↦ Subtype.ext (SetLike.coe_injective
    (congrArg (fun K : SubcontinuumHyperspace X ↦ K.val.val) h))⟩

/-- Rogers's question on hyperspaces of metric continua of dimension greater than one. -/
public theorem lewis106RogersDimGtOneImpliesHyperspaceInfiniteDim :
    Lewis106RogersDimGtOneImpliesHyperspaceInfiniteDim := by
  rintro X _ ⟨⟨-, hc, -, -⟩, hm⟩ hx n hn
  let := metrizableSpaceMetric X
  obtain ⟨_, he⟩ := hyperspace_embedding X
  exact hx (DimBasic.coveringDimLe_iff.mpr (HyperspaceDimension.dimension
    (DimBasic.coveringDimLe_iff.mp (DimBasic.coveringDimLe_of_isClosedEmbedding he hn))))

end TopologyByExample.OpenProblems.Resolved

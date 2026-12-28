/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidHI.FiniteExceptions
public import TopologyByExample.Theorems.RigidHI.FiniteImage

/-!
# Dimension of the condensation

Every finite coordinate projection has dimension bounded by
the larger of the two input dimensions. The directed family
of these projections transfers this bound to the full space.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.RigidHI

open scoped unitInterval
open Filter

namespace Condensation

variable {ι B C : Type*} [MetricSpace B] [TopologicalSpace C] (D : Condensation ι B C)

open PolishSpaces

variable [CompactSpace B] [CompactSpace C] {d : ℕ}

theorem stage_dimension (hb : CoveringDimLe B d) (hc : CoveringDimLe C d) (J : Finset ι) :
    CoveringDimLe (D.Stage J) d := by
  refine finite_exceptions hb (D.base J) (fun j : J ↦ D.a j.val)
    (D.stage_regular J) ?_
  intro i
  rw [D.stage_mark]
  exact coveringDimLe_range
    (((D.proj J).continuous.comp (D.mark_continuous _)).isClosedEmbedding
      (D.stage_injective J i)).isEmbedding hc

theorem dimension (hb : CoveringDimLe B d) (hc : CoveringDimLe C d) :
    CoveringDimLe D.Space d := by
  classical
  exact directed_dimension D.proj D.refines D.separates (D.stage_dimension hb hc)

omit [CompactSpace B] in
theorem lower (i : ι) (h : CoveringDimLe D.Space d) : CoveringDimLe C d :=
  coveringDimLe_of_isClosedEmbedding (D.mark_embedding i) h

end Condensation

end TopologyByExample.RigidHI

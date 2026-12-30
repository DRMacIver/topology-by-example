/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Resolved.SilverModelModel
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer026

/-!
# Two consequences of the absence of P-points in the Silver model

The model of Chodounský and Guzmán certified by `Silver.forcing0346` has no P-points.
The orbit-closure property for every countable permutation group would give one
by TBE-OP-3010. The monotonicity of Rudin homogeneity holds vacuously since every
subset of P-points is empty.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3006

open Opit1SetTheoretic QagtPartQ3

/-- In the Silver model no ultrafilter has the required Higson fibres. -/
public theorem disproved3006 (h : Silver.LargeContinuum (Set.univ : Set ZFSet.{0})) :
    ¬ BanakhProtasovExistsOrbitClosureFiberUltrafilterZfc := by
  rintro ⟨p, hp⟩
  exact (Silver.op0346 h).2 ⟨p.val, Solutions.TbeOp3010.proved p hp⟩

/-- In the Silver model the identity map witnesses all instances of Rudin homogeneity. -/
public theorem proved4619 (h : Silver.LargeContinuum (Set.univ : Set ZFSet.{0})) :
    StepransRudinHomogeneityMonotonicity := by
  intro _ _ _ _ A B hA hB _ _
  have hn := (Silver.op0346 h).2
  refine ⟨Homeomorph.refl _, ?_⟩
  ext p
  constructor
  · rintro ⟨q, hq, _⟩
    exact (hn ⟨q.val, hA q hq⟩).elim
  · exact fun hp ↦ (hn ⟨p.val, hB p hp⟩).elim

end TopologyByExample.OpenProblems.Resolved.TbeOp3006

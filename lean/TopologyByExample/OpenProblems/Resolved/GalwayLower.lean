/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.GalwayCones
public import TopologyByExample.OpenProblems.Resolved.HereditaryTests

/-!
# Lower cones have large hereditary Lindelöf degree

The scale eventually dominates each of its rows. A lower cone at that
row therefore misses a tail of the entire enumeration.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.Galway.ScaleData

variable {μ : Cardinal.{0}}

/-- Even the basic lower cones at level zero cannot cover with μ members. -/
public theorem lower_large (S : ScaleData μ) :
    μ < topHereditaryLindelof (Point S false) := by
  let f : SuccLine.Line μ → Point S false := fun i ↦ ⟨⟨S.f i, mem_range_self i⟩⟩
  apply large_of_tails ((S.inf 0).trans (S.small 0)) f
    (fun i ↦ cone (f i) 0) (fun i ↦ cone_open _ _) (fun i ↦ cone_mem _ _)
  intro i
  obtain ⟨k, hk⟩ := S.dominates (S.f i)
  refine ⟨k, fun j hj hm ↦ ?_⟩
  obtain ⟨n, hn⟩ := (hk j hj.le).exists
  have he : S.f j ≤ S.f i := hm.2
  exact hn.not_ge (he n)

end TopologyByExample.OpenProblems.Resolved.Galway.ScaleData

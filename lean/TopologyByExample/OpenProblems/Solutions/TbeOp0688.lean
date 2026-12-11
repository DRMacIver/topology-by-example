/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
import TopologyByExample.OpenProblems.Solutions.TbeOp0688.LindelofLimits
import TopologyByExample.OpenProblems.Solutions.TbeOp0688.OneSided

/-!
# TBE-OP-0688: the Sorgenfrey line is not a closed subspace of a Lindelöf group

We prove `disproved : ¬ ComfortSorgenfreyLineClosedInLindelofGroup`: no topological group whose
underlying space is Lindelöf contains a closed copy of the Sorgenfrey line `S`. (Neither the
Hausdorff property of the group nor commutativity is used.)

Suppose `e : S → G` is a closed embedding. Put `P t = e t` and `N t = e (-t)`. The cocountable
filter on `[0, 1]` is closed under countable intersections, so its image under `t ↦ P t * N t`
has a cluster point `y` in the Lindelöf space `G`; refine to an ultrafilter `F` along which
`P t * N t → y`. It contains no singleton and has a usual limit `a ∈ [0, 1]`. If `t > a` along
`F`, then `t → a` in `S`, so `P t → e a` and `N t = (P t)⁻¹ * (P t * N t) → (e a)⁻¹ * y`. As the
image of `e` is closed and `e` is an embedding, `-t` would converge in `S`, which is impossible
since `-t → -a` from below. The case `t < a` is symmetric.

Arhangel'skii states the question as Problem 24 in *Some problems and lines of investigation
in general topology*, Comment. Math. Univ. Carolin. 29 (1988), p. 621.

No published source recording this answer was found.

The argument and the Lean proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0688

private theorem limit_in_domain {G : Type} [TopologicalSpace G]
    {e : SorgenfreyLine → G} (he : IsClosedEmbedding e) {F : Ultrafilter ℝ}
    {u : ℝ → SorgenfreyLine} {y : G} (hy : Tendsto (e ∘ u) F (𝓝 y)) :
    ∃ x, Tendsto u F (𝓝 x) := by
  obtain ⟨x, rfl⟩ := he.isClosed_range.mem_of_tendsto hy
    (Eventually.of_forall fun t => mem_range_self (u t))
  exact ⟨x, he.tendsto_nhds_iff.mpr hy⟩

/-- A closed copy of the lower-limit real line is impossible in a Lindelöf topological group. -/
theorem disproved : ¬ TopologicalGroups.ComfortSorgenfreyLineClosedInLindelofGroup := by
  rintro ⟨G, _, _, ht, h₂, hL, e, he⟩
  let P (t : ℝ) := e (SorgenfreyLine.toReal.symm t)
  let N (t : ℝ) := e (SorgenfreyLine.toReal.symm (-t))
  obtain ⟨F, a, y, ha, hy, hf⟩ := exists_joint_limit (fun t => P t * N t)
  rcases one_sided F a ha hf with ⟨hp, hn⟩ | ⟨hn, hp⟩
  · have hP : Tendsto P F (𝓝 (P a)) := (he.continuous.tendsto _).comp hp
    have hN : Tendsto N F (𝓝 ((P a)⁻¹ * y)) := by
      simpa only [inv_mul_cancel_left] using hP.inv.mul hy
    obtain ⟨z, hz⟩ := limit_in_domain he hN
    exact hn z hz
  · have hN : Tendsto N F (𝓝 (N a)) := (he.continuous.tendsto _).comp hn
    have hP : Tendsto P F (𝓝 (y * (N a)⁻¹)) := by
      simpa only [mul_inv_cancel_right] using hy.mul hN.inv
    obtain ⟨z, hz⟩ := limit_in_domain he hP
    exact hp z hz

end TopologyByExample.OpenProblems.Solutions.TbeOp0688

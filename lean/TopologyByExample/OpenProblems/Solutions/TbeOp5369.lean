/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.Spaces.DyadicL2Group

/-!
# TBE-OP-5369: a totally path-disconnected, countable dense homogeneous, non-orderable Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x014TotallyPathDisconnectedAndCountableDenseHomogeneouH493E7D`.
The witness is the dyadic `ℓ²`-group
`G = {x : ℓ²(ℕ, ℝ) | ∀ n : ℕ, ∃ k : ℤ, x n = (k : ℝ) / 2 ^ n}`
(`TopologyByExample.DyadicL2Group`, where the proofs now live):

* **Polish**: each coordinate slice `{r : ℝ | ∃ k : ℤ, r = k / 2 ^ n}` is closed in `ℝ`, so `G` is
  a closed additive subgroup of `ℓ²(ℕ, ℝ)`, hence completely metrizable. The finitely supported
  elements form a countable dense subset, so `G` is separable.
* **Totally path-disconnected**: each coordinate projects continuously into a countable subset of
  `ℝ`, so `G` is totally disconnected and hence totally path-disconnected.
* **Not linearly orderable**: an Erdős-type orthogonal walk shows that no clopen neighbourhood of
  `0` lies inside the open unit ball, so `G` is not zero-dimensional. Since every second-countable
  linearly orderable punctiform space is zero-dimensional, `G` is not linearly orderable.
* **Countable dense homogeneous**: for any point `x₀ ∈ G` and any finite set `B ⊆ G` avoiding `x₀`,
  the clopen cylinder `U = {z : G | ∀ i ≤ M, z i = x₀ i}` (for `M` large enough to separate `x₀`
  from `B`) is `2⁻ᴹ`-separated from `Uᶜ`. Translating `U` by `b - x₀` (for a nearby `b ∈ D ∩ U`)
  and fixing `Uᶜ` yields a uniformly continuous autohomeomorphism `h` (with uniformly continuous
  inverse) moving every point by `‖b - x₀‖`, fixing `B`, and sending `x₀ ↦ b`. Maintaining uniform
  continuity of `H_k` and `H_k.symm` allows a standard complete-metric back-and-forth construction
  converging to an autohomeomorphism mapping `D₁` onto `D₂`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman). Codex (OpenAI's AI model)
generalized and extracted the back-and-forth proof under his direction.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5369

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5369 holds: the dyadic `ℓ²`-group is a totally path-disconnected, countable dense
homogeneous, non-linearly-orderable Polish space. -/
theorem proved :
    PolishSpacesRowMUA3x014TotallyPathDisconnectedAndCountableDenseHomogeneouH493E7D :=
  ⟨DyadicL2Group, inferInstance, inferInstance, DyadicL2Group.countableDenseHomogeneous,
    DyadicL2Group.not_linearlyOrderable, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5369

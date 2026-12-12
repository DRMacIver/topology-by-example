/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Solutions.TbeOp3190.Construction
public import TopologyByExample.OpenProblems.Solutions.TbeOp3190.Reduction

/-!
# TBE-OP-3190: a subspace of the line whose `C_p` has no `σ`-compact condensation

We prove `RecentProgress2.MarciszewskiZfcRealSubspaceCpNoSigmaCompactCondensation`: there is
`X ⊆ ℝ` such that `C_p(X)` admits no continuous bijection onto a Hausdorff `σ`-compact space.
This is Theorem 3.1 of M. Krupski, *A note on condensations of function spaces onto `σ`-compact
and analytic spaces*, Proc. Amer. Math. Soc. 143 (2015) (arXiv:1312.6081), which modifies a
construction of W. Marciszewski (Proc. Amer. Math. Soc. 131 (2003)), carried out there under the
assumption `𝔡 = 𝔠`, so that it works in ZFC.

The proof follows Krupski's diagonal construction: a set `K ⊇ ℚ` meeting every compact set of
size continuum, with complement of size continuum, is enlarged by continuum many points chosen by
transfinite recursion, each stage defeating one candidate condensation
(`Construction.lean`, `Stage.lean`); every condensation yields such a candidate
(`Reduction.lean`). The formalization departs from the paper in these respects:

* Candidates are *codes* (`Code.lean`): a sequence `d` of reals, countably
  many open subsets `W k` of `ℝ^ℕ`, and a Borel subset `S` of the Cantor space, with the encoding
  `z ↦ (z ∈ W k)ₖ` playing the role of the paper's Borel maps on analytic subsets of `ℝ^D`.
* The reduction from a condensation to a code does not pass through a coarser second-countable
  target, the paper's Borel injection of a countable union of metrizable compacta onto a
  `σ`-compact metrizable space, or Kuratowski's extension theorem for Borel maps. Instead the
  target is encoded into the Cantor space by a countable separating family of open sets; its
  compact subsets are second countable, so the Lusin–Souslin theorem shows that the image is
  Borel. The factorization through countably many coordinates uses an explicit countable network
  of `C_p(X)`.
* For the case where the new point must create a trace that does not extend, which the paper
  takes from a proposition of Marciszewski, the function `t ↦ 1 / (t - x)` is used.
* The `G_δ` extension of continuous functions uses the zero-oscillation extension lemma
  `TbeOp4000.extend_dense_to_gdelta`.
* Only the Hausdorff `σ`-compact part of the theorem is formalized, not the part about analytic
  Tychonoff targets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3190

/-- Krupski's theorem: there is `X ⊆ ℝ` such that `C_p(X)` admits no continuous bijection onto a
Hausdorff `σ`-compact space. -/
theorem proved : RecentProgress2.MarciszewskiZfcRealSubspaceCpNoSigmaCompactCondensation := by
  obtain ⟨X, hQX, hX⟩ := exists_space
  refine ⟨X, fun Y _ f hT2 hσ hf hb ↦ ?_⟩
  obtain ⟨c, hdX, hQd, hgood⟩ := exists_good_code hQX hf hb
  exact hX c hdX hQd hgood

end TopologyByExample.OpenProblems.Solutions.TbeOp3190

/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Solutions.TbeOp2816.Quotient

/-!
# TBE-OP-2816: Hausdorff quotients of M-factorizable groups are M-factorizable

Arhangel'skii–Tkachenko (*Topological Groups and Related Structures*, 2008, Open Problem 8.4.4,
p. 538) ask whether every Hausdorff quotient group of an M-factorizable topological group is
M-factorizable; that book was not read. The answer is yes. The result is attributed to H. Zhang,
D. Peng and W. He, *On M-factorizable topological groups*, Topology Appl. 274 (2020) 107126,
Corollary 3.8; that paper was not read. The result and its attribution are recorded in L.-X. Peng
and Y. Wang, *On some properties of PR (Pm)-factorizable semitopological groups*, Filomat 39
(2025), 4079–4093 (p. 4084), which was read.

The argument formalized here
(`TopologyByExample.OpenProblems.Solutions.TbeOp2816.exists_factor_quotient`) was proposed by an
AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the agents
and by Lean; it is not taken from the primary source. Given `f : H → ℝ`
with `f ∘ q = v ∘ π` for a factorization of `f ∘ q` through a metrizable group `K`, the function
`v` is constant on cosets of the closure `C` of `π (ker q)`, and `f` factors through the
first-countable, hence metrizable, Hausdorff group `K ⧸ C`. Not claimed as new; not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2816


/-- **TBE-OP-2816 is proved.** Every Hausdorff quotient group (image under a continuous open
surjective homomorphism) of an M-factorizable Hausdorff topological group is M-factorizable. -/
theorem proved :
    ArhangelskiiTkachenkoGroups2.QuotientOfBigMFactorizableGroupBigMFactorizable := by
  intro G H _ _ _ _ q _ _ hG _ _ hq hqo hqs f hf
  obtain ⟨K, _, _, π, v, _, _, _, hπ, hπs, hv, hfac⟩ := hG (f ∘ q) (hf.comp hq)
  exact exists_factor_quotient q hq hqo hqs π hπ hπs v hv f hfac

end TopologyByExample.OpenProblems.Solutions.TbeOp2816

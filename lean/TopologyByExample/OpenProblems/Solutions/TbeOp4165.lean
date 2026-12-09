/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeGroups.FreeTychParatopExists

/-!
# TBE-OP-4165: bounded sets in `FPG(X)` are not the sets of bounded-length words over bounded sets

We disprove `ArhangelskiiTkachenkoGroups2.FreeParatopologicalGroupBoundedCharacterization` (Open
Problem 7.5.1 of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*, asking
whether their Theorem 7.5.3 extends to free Tychonoff paratopological groups; the catalogue
statement is the equivalence of "`K` is bounded" with "`K` lies in the set of words of length at
most `n`, in letters and their inverses, over a bounded `Y ⊆ X`").

The implication from words to boundedness fails: for the one-point compactification `αD` of an
uncountable discrete space, `Y = αD` is bounded (compact) and the inverses `ι(αD)⁻¹` are words of
length `1` over `Y`, but they do not form a bounded subset of the free Tychonoff paratopological
group (`FreeParatopCompact.not_isBoundedSubset_range_inv`). The other implication is not
addressed here.

M. Tkachenko's report (Questions Answers Gen. Topology 37 (2019) 47–64, item 45), which we read,
records a negative answer to Problem 7.5.1 given in Example 6.12 of F. Lin, C. Liu, S. Lin and
Ş. Cobzaş, "Free abelian paratopological groups over metric spaces", Topology Appl. 183 (2015)
90–109. We did not obtain or read that paper; we know its example only through the report and
through a summary of its text prepared by OpenAI's Codex, according to which the example uses an
uncountable compact metrizable space and the inverses of its generators. We have therefore not
confirmed from a source we read that the published example settles the equivalence exactly as
it is formalized here. The witness `αD` and the argument (a continuous homomorphism onto the cone
paratopological group on `ℤ^(D)`) are our own and are not taken from that paper.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4165

open Set
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.FreeParatopCompact

/-- In a free Tychonoff paratopological group, a set of words of bounded length over a bounded
subset of the base space need not be bounded. -/
theorem disproved : ¬ FreeParatopologicalGroupBoundedCharacterization := fun h => by
  have hG := FreeTychParatop.isFreeTychParatopGroup_onePoint DiscreteReal
  refine not_isBoundedSubset_range_inv hG ((h _ _ _ _ inferInstance hG).2 ⟨1, univ,
    isBoundedSubset_univ, ?_⟩)
  rintro _ ⟨x, rfl⟩
  exact ⟨1, rfl, Or.inr ⟨x, mem_univ x, Or.inr (one_mul _).symm⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4165

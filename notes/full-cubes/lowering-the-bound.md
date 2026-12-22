# What might lower the bound of 42

These are leads for improving the upper bound. The bound is [exact for the recorded theorems](projection-bound.md), so
lowering it needs a new one. An implication that holds in a single model of ZFC is enough, since ZFC then
cannot supply the missing space.

Adding the consequences of [PFA and V = L](exclusions/README.md) leaves the bound at 42. The 21 properties common to all
42-sets [form a full cube in ZFC](core-cube.md), on paper. So a useful exclusion must involve other properties, and
different 42-sets may need different exclusions.

The [twelve sets under `selections`](bounds/projection42.json) fall into two families.

* **A**, seven sets: countably tight, pseudoradial, limit point compact, ω-Menger and $T_D$.
* **B**, five sets: semi-Hausdorff with a $G_\delta$-diagonal.

An exclusion that hits every set of A and one that hits every set of B would together remove all twelve. The thirteenth set, under `checked`, is in neither family
and none of the patterns below removes it. All thirteen are only samples of the 42-sets. After any new exclusion the
[bound search](projection-bound.md#replay) must be run again.

| Pattern with no example in some model | Removes | What is known |
|---|---|---|
| $T_D$, countable spread, weight at most $\mathfrak c$, at least $2^{\mathfrak c}$ points | 6 of 7 in A | no proof in any model |
| semi-Hausdorff, hereditarily Lindelöf, $G_\delta$-diagonal, separable, not a D-space | 4 of 5 in B | $\diamondsuit$ gives a [Hausdorff hereditarily Lindelöf space that is not a D-space](https://arxiv.org/abs/1106.5116). No model without one, and no example with a $G_\delta$-diagonal, is known to us |
| semi-Hausdorff, $G_\delta$-diagonal, weight at most $\mathfrak c$, k-Lindelöf, without the groupable ω-subcover property | 5 of 5 in B | selection principles depend on the model, but sets of reals often give examples in ZFC |
| the same without the Reznichenko property | 4 of 5 in B | as above |

Two similar patterns fail, because ZFC has examples (paper).

* $k_1$, countably tight and countable-dimensional, but not pseudoradial: the open extension of $\omega\cup\{p\}$ for a free
  ultrafilter $p$.
* Semi-Hausdorff and hereditarily Lindelöf with a $G_\delta$-diagonal, but not separable: the real line with the countable sets also made closed.

## The first pattern and trees

A tree with at most $\mathfrak c$ nodes and at least $2^{\mathfrak c}$ maximal branches
does give the first pattern. On its branches take the complements of the cones through single
nodes as an open subbasis. The cones are nested or disjoint. The
[laminar complements theorem](../../content/theorems/laminar-complements-and-branches.md)
gives countable spread, weight at most $\mathfrak c$ and $T_1$, hence $T_D$.

The converse holds within this construction if we allow trees whose predecessors are
linearly ordered without requiring a well-order. It remains open here whether the first
pattern forces such a tree for spaces in general. If $2^{<\mathfrak c}=\mathfrak c$,
the full binary tree of height $\mathfrak c$ suffices, so a model excluding the pattern
must have $2^{<\mathfrak c}>\mathfrak c$.

Mitchell's work on trees with few branches was suggested as a starting point. That is from memory and has not
been looked up. As we recall, his usual model has $\mathfrak c=2^{\aleph_1}=\aleph_2$. The full binary tree then remains, so that model would
not be enough as it stands.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
The laminar complements argument was added by Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.

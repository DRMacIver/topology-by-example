# What might lower the bound of 42

These are leads for improving the upper bound. The [original bound search](projection-bound.md) was exact
for the theorems at its recorded revision. An implication that holds in a single model of ZFC is enough, since ZFC then
cannot supply the missing space.

The arguments below rule out all thirteen saved samples, nine of them only under the assumption that PFA
is consistent. The bound itself is still 42. The 21 properties common to all
42-sets [form a full cube in ZFC](core-cube.md), on paper. So a useful exclusion must involve other properties, and
different 42-sets may need different exclusions.

The [twelve sets under `selections`](bounds/projection42.json) fall into two families.

* **A**, seven sets: countably tight, pseudoradial, limit point compact, ω-Menger and $T_D$.
* **B**, five sets: semi-Hausdorff with a $G_\delta$-diagonal.

### Eight exclusions from countable dimension

Under PFA, [the cardinal bound for countable-dimensional spaces](../../content/theorems/pfa-countable-dimensional-countable-spread-weight.md)
excludes all seven sets of A and the thirteenth set under `checked`. In each, require
countable dimension, countable spread and at least $2^{\mathfrak c}$ points.
Require $T_D$ in A and semi-Hausdorff in `checked`, either of which gives $T_0$.
Require weight at most $\mathfrak c$ where it is available. In the remaining set,
require separability and semiregularity, which [give the weight bound](../../content/theorems/semiregular-separable-implies-weight-at-most-c.md).

Each zero-dimensional piece is then regular Hausdorff and has no uncountable
free sequence. The Dow–Juhász theorem bounds each piece by $\mathfrak c$,
contradicting the required size. The [replay](../../tests/test_spread_projections.py)
checks the eight rows against the catalogue under PFA. This uses the consistency
of PFA to rule out ZFC witnesses.

### Four exclusions from strong fan tightness

For the first four sets of B require semi-Hausdorffness and countable strong fan
tightness, and deny the Reznichenko property. The first condition gives $T_1$.
Under the [Miller principles](../../content/axioms/miller-principles.md)
the [fan tightness theorem](../../content/theorems/miller-strong-fan-tightness-implies-reznichenko.md)
then rules out this pattern. The [replay](../../tests/test_spread_projections.py)
checks these four sets in that model independently of the PFA argument.

The last set of B has the Pytkeev property as a coordinate, and neither of the
two arguments above decides it.

### All thirteen from hereditary Lindelöfness

A second route covers every sample. Four fall in ZFC, because a
[hereditarily Lindelöf, countably paracompact space with a $G_\delta$ diagonal](../../content/theorems/hereditarily-lindelof-countably-paracompact-diagonal-implies-gdelta-space.md)
has every closed set $G_\delta$. The other nine fall under PFA, where
[regular spaces of countable spread are hereditarily Lindelöf](../../content/theorems/pfa-regular-spread-hereditarily-lindelof.md).
The last set of B is among these nine. The [replay](../../tests/test_diagonal_projections.py)
checks all thirteen.

This does not lower the bound. The file lists only a sample of the sets of
size 42, so the [global bound search](projection-bound.md#replay) would have to be rerun.

### Other possible exclusions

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
The laminar complements argument and the twelve exclusions were added by Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.

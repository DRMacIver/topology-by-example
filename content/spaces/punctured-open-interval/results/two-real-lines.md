---
name: The punctured interval is the sum of two real lines
status: lean
lean: TopologyByExample.PuncturedInterval.homeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 5, p. 61'}
---
## Statement

The subspace $(0, 1/2) \cup (1/2, 1)$ of $\mathbb{R}$ is homeomorphic to
$\mathbb{R} \sqcup \mathbb{R}$.

## Proof

The intervals $(0, 1/2)$ and $(1/2, 1)$ are disjoint open subsets whose union is
the whole subspace, so their union is homeomorphic to their disjoint sum. Every
nonempty bounded open interval $(a, b) \subseteq \mathbb{R}$ is homeomorphic to
$\mathbb{R}$: first rescale it affinely onto $(-1, 1)$ via
$t \mapsto (2t - a - b)/(b - a)$, and then compose with the inverse of the
homeomorphism $x \mapsto x/(1 + |x|)$ from $\mathbb{R}$ onto $(-1, 1)$. Taking
the disjoint sum of these two homeomorphisms yields a homeomorphism onto
$\mathbb{R} \sqcup \mathbb{R}$. $\blacksquare$

---
name: A countably compact part with Lindelöf remainder gives countable extent
kind: general
status: lean
lean: TopologyByExample.countableExtent_of_countablyCompact_of_lindelof_compl
concerns:
  properties: [countably-compact, lindelof, countable-extent]
---
## Statement

If $K$ is a [countably compact](../properties/countably-compact.md) subset of a space $X$ and $X \setminus K$ is [Lindelöf](../properties/lindelof.md), then $X$ has [countable extent](../properties/countable-extent.md).

## Proof

Let $D \subseteq X$ be closed and discrete in $X$. Then $D$ has no accumulation point in $X$: every point of $D$ has a neighbourhood meeting $D$ only at itself, and $X \setminus D$ is an open set disjoint from $D$.

The intersection $D \cap K$ must be finite: if it were infinite, [countable compactness](../properties/countably-compact.md) of $K$ would give an accumulation point of $D \cap K$ in $K$, which would also be an accumulation point of $D$ in $X$. On the other hand, $D \setminus K$ is closed and discrete in the Lindelöf subspace $X \setminus K$, so it is countable because [Lindelöf spaces have countable extent](lindelof-implies-countable-extent.md). Hence $D = (D \cap K) \cup (D \setminus K)$ is countable, and $X$ has [countable extent](../properties/countable-extent.md). $\blacksquare$

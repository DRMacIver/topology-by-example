---
name: Bringing a subsequential limit back into a compact set
kind: general
concerns:
  properties: [coherent, r0, compact, sequentially-compact]
status: lean
lean: TopologyByExample.CoherentSpace.subsequence_in_compact
---
## Statement

Let $K$ be a [compact](../properties/compact.md) subset of a
[coherent](../properties/coherent.md) [$R_0$](../properties/r0.md)
space $X$. If a sequence in $K$ has a subsequence converging in $X$,
it has a subsequence converging to a point of $K$.

## Proof

Pass to a subsequence converging to $x\in X$, and let $S$ be its range.
Write $\uparrow A$ for the saturation of $A$, the intersection of
all open sets containing $A$. In an $R_0$ space this adds to $A$
precisely the points topologically indistinguishable from points of
$A$. Indeed, a point $z$ with no such partner in $A$ has
$\overline{\{z\}}$ disjoint from $A$, so its complement witnesses
$z\notin\uparrow A$.

If $x\in\uparrow K$, the subsequence already converges to a point of
$K$. Otherwise
$$
\uparrow K\ \cap\ \uparrow(S\cup\{x\})=\uparrow S.
$$
Both $K$ and $S\cup\{x\}$ are compact, and covering a set by open sets
automatically covers its saturation. Thus the two saturations on the
left are compact, so coherence makes $\uparrow S$ compact. Every open
cover of $S$ covers $\uparrow S$ and therefore has a finite subcover.
The range $S$ is now [countable and compact](compact-countable-implies-sequentially-compact.md),
hence sequentially compact. Take a further subsequence converging to
a point of $S$. $\blacksquare$

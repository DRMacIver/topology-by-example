---
name: Nonempty T₀ meta-Lindelöf countably metacompact spaces have a closed point
kind: implication
hypotheses: [t0, meta-lindelof, countably-metacompact, ~empty-space-property]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.hasClosedPoint_of_t0_meta_countablyMetacompact
---
## Statement

Every nonempty [T₀](../properties/t0.md) [meta-Lindelöf](../properties/meta-lindelof.md)
[countably metacompact](../properties/countably-metacompact.md) space has a
[closed point](../properties/has-closed-point.md). In fact, every point specialises
to a closed point.

## Proof

Fix $x$ and write $K=\overline{\{x\}}$. We first prove that $K$ is countably compact.
For a countable cover of $K$ by ambient open sets $U_i$, the closed sets
$F_n=K\setminus\bigcup_{i<n}U_i$ decrease to the empty set. By
[countable metacompactness](countably-metacompact-decreasing-closed-sets.md)
they have open supersets $G_n$ with empty intersection. For some $n$ we have
$x\notin G_n$. Then $G_n$ misses $K$, so $F_n$ is empty and the first $n$
sets cover $K$.

Now let an arbitrary open cover of $K$ be given. Add $X\setminus K$ and take
a point-countable open refinement. All its members meeting $K$ contain $x$,
so these form a countable cover of $K$. Finitely many suffice by the previous
paragraph. Thus $K$ is compact. It contains a closed point since it is T₀,
and that point is closed in $X$ since $K$ is closed. $\blacksquare$

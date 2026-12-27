---
name: 'Pairs in the closure of a graph'
order: 15
status: lean
lean: TopologyByExample.CDHBernstein.ample_graph
---
## Statement

Let $Z$ be a Bernstein set in a Polish space $V$ without isolated points.
Let $h:Z\to Z$ be a nonidentity homeomorphism and $R$ the closure
of its graph in $V^2$. Then $P(R)$ is [ample](separate-pairs.md).

## Proof

For $x\in Z$ and $y\ne h(x)$ choose disjoint ambient neighbourhoods of
$y$ and $h(x)$. By continuity there is an ambient neighbourhood of $x$
whose trace on $Z$ maps inside the second one. Hence $(x,y)\notin R$.
Applying this argument to $h^{-1}$ and the transposed relation shows that
each $(x,h(x))$ belongs to $P(R)$.

The moved points form a nonempty relatively open set, of
[size $\mathfrak c$](open-size.md). For $|A|<\mathfrak c$,
fewer than $\mathfrak c$ points $x$ have $x\in A$ or $h(x)\in A$
since $h$ is injective. Any remaining moved point gives the required pair. $\blacksquare$

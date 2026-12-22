---
value: false
status: lean
lean: TopologyByExample.BetaReflectionTree.not_pseudoradial
---
Let $A$ be the set of one-letter words $n$ with $n\in\mathbb N$. It is not closed, because its
preimage under $x\mapsto x\cdot\varnothing$ is $\mathbb N$, which is not closed in
$\beta\mathbb N$.

Let a transfinite sequence of points of $A$ converge to $p$. Since $A$ is countable, we may
pass to a cofinal sequence that is constant or of length $\omega$. Every
[convergent sequence is eventually constant](sequentially-discrete.md), so $p\in A$. Hence $A$ contains the
limits of all its transfinite sequences. $\blacksquare$

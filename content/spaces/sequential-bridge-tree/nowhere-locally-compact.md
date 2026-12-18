---
value: true
status: lean
lean: TopologyByExample.SequentialBridgeTree.nowhereLocallyCompactSpace
---
Let $K$ be compact and suppose $K$ has a nonempty interior $W$. Choose a vertex $v_0\in W$.
By the [result on neighbourhoods of vertices](results/vertex-neighbourhoods.md) every vertex of the
open set $W$ has a child in $W$. Choose such a child $v_{k+1}$ of $v_k$ for each $k$.
The depths of the $v_k$ strictly increase, so the $v_k$ are distinct and
$R=\{v_k:k\ge1\}$ is infinite. The only child of $v_k$ in $R$ is $v_{k+1}$ and no other vertex has
a child in $R$, so $R$ contains at most one child of each vertex. By the
[result on such sets](results/one-child-sets.md) $R$ is closed and discrete. Then $R\subseteq K$ is compact
and discrete, hence finite, which is a contradiction. So every compact set has empty interior.
$\blacksquare$

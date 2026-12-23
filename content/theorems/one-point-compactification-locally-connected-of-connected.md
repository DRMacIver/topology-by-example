---
name: Locally connected one-point compactifications of connected spaces
kind: transfer
operator: one-point-compactification
conditions: [arg1.nonempty]
clauses:
  - [~arg1.t2, ~arg1.locally-compact, ~arg1.connected, ~arg1.locally-connected, result.locally-connected]
status: lean
lean: TopologyByExample.locallyConnected_onePoint_of_connected
lean_proof: "fun _ _ _ _ ↦ TopologyByExample.locallyConnected_onePoint_of_connected"
---
## Statement

Let $X$ be a nonempty [locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) space that is [connected](../properties/connected.md) and [locally
connected](../properties/locally-connected.md). Then its [one-point
compactification](../operators/one-point-compactification.md) $X^*$ is locally connected.

## Proof

The space $X$ is open in $X^*$, so only the point $\infty$ needs an argument. If $X$ is compact,
$\{\infty\}$ is open and we are done. Suppose that $X$ is not compact. Then $X$ is dense in $X^*$,
so $X^*$ is connected.

Let $W=X^*\setminus K$ be a neighbourhood of $\infty$, with $K\subseteq X$ compact. We may assume
that $K\ne\varnothing$, as otherwise $W=X^*$ is connected. Choose an open set $V\supseteq K$ of $X$
with compact closure. The components of the open set $X\setminus K$ are open in $X$.

*A component $D$ of $X\setminus K$ that misses the boundary of $V$ is contained in $V$.* Otherwise
$D$, being connected, is disjoint from $\overline V$. The closure of $D$ in $X$ is contained in
$D\cup K$, because $D$ is closed in $X\setminus K$, and it misses the open set $V\supseteq K$. So
$D$ is a clopen subset of the connected space $X$, and $D=X$. This contradicts $K\ne\varnothing$.

The boundary of $V$ is a compact subset of $X\setminus K$, so it meets only finitely many components
$D_1,\ldots,D_n$ of $X\setminus K$. Those together with $V$ cover $X$. Let $N$ consist of $\infty$
and all $D_i$ whose closure in $X$ is not compact. The union $L$ of $\overline V$ and the remaining
$\overline{D_i}$ is compact, and $X^*\setminus L\subseteq N$. Each $D_i\subseteq N$ is open in
$X^*$, so $N$ is an open set with $\infty\in N\subseteq W$. The closure in $X^*$ of each
$D_i\subseteq N$ contains $\infty$, since otherwise $D_i$ would lie in a compact subset of $X$ and
have compact closure. Thus each $D_i\cup\{\infty\}$ is connected, and so is $N$. $\blacksquare$

---
name: First countability of loose amalgam bouquets
kind: transfer
operator: loose-amalgam-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.first-countable, result.frechet-urysohn]
  - [~result.first-countable, arg1.finite]
status: lean
lean: TopologyByExample.LiphamAmalgam.loose_convergence
lean_proof: "TopologyByExample.LiphamAmalgam.loose_convergence X"
---
## Statement

Let $X$ be a nonempty space. If $X$ is [first countable](../properties/first-countable.md), then the [loose amalgam bouquet](../operators/loose-amalgam-bouquet.md) over $X$ is a [Fréchet–Urysohn space](../properties/frechet-urysohn.md). If the bouquet is first countable, then $X$ is [finite](../properties/finite.md).

## Proof

Let $Y$ be the model, the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md), let $P$ be its set of ports, and let $k_1$ be the port with the star neighbourhoods. The space $Y$ is [completely metrizable](../spaces/cantor-tree-metric-amalgam/completely-metrizable.md). Suppose that $X$ is first countable. By the description of the neighbourhoods, the bouquet is first countable at every point except $k_1$. Let $k_1$ be in the closure of a set $A$. If in every copy the point $k_1$ had a neighbourhood without points of $A$, these would form a star that misses $A$. So $k_1$ is in the closure of the part of $A$ in one copy, and there is a sequence in $A$ that converges to $k_1$.

Suppose now that $X$ is infinite, and let $W_1,W_2,\dots$ be neighbourhoods of $k_1$. Choose distinct $x_n\in X$. Since $Y$ is [connected](../spaces/cantor-tree-metric-amalgam/biconnected.md) with more than one point and $P$ is closed and discrete, $W_n$ contains a point of the copy with index $x_n$ that lies over a point $y_n\notin P$. There is a star at $k_1$ that omits all these points, since each copy contains at most one of them. It contains no $W_n$. So the bouquet is not first countable. $\blacksquare$

---
name: Cone over the pathless circle limit
arity: 1
lean: TopologyByExample.PathlessCircleCone.Space {arg1}
notation: C_P({arg1})
phrase: the pathless circle cone over {arg1}
---
## Definition

Let $P$ be the [pathless circle limit](../spaces/pathless-circle-limit/index.md), with a chosen apex height $p_0 \in P$. For a topological space $X$, the **pathless circle cone** over $X$ is the quotient space
$$
C_P(X) = (X \times P) / (X \times \{p_0\})
$$
obtained by collapsing the closed slice $X \times \{p_0\}$ to a single apex point.

The natural height map $h : C_P(X) \to P$ is continuous, the punctured cylinder $X \times (P \setminus \{p_0\})$ embeds as an open subspace of $C_P(X)$, and for any $p_1 \in P \setminus \{p_0\}$ the base slice $X \times \{p_1\}$ embeds as a closed subspace homeomorphic to $X$.

## Notes

Unlike the [uniform cone with lexicographic height](pathless-cone.md), whose height space fails the countable chain condition, the height space $P$ is compact, Hausdorff, first countable, separable, connected, locally connected, totally path-disconnected, and of cardinality $\mathfrak{c}$. Consequently, $C_P(X)$ preserves [compactness](../theorems/pathless-circle-cone-compact.md), [separability](../theorems/pathless-circle-cone-separable.md), the [countable chain condition](../theorems/pathless-circle-cone-ccc.md), [sequentiality](../theorems/pathless-circle-cone-sequential.md) on compact Hausdorff bases, and [total path-disconnectedness](../theorems/pathless-circle-cone-paths.md), while producing a [connected](../theorems/pathless-circle-cone-connected.md) space of [cardinality $\mathfrak{c}$](../theorems/pathless-circle-cone-cardinality.md) whenever $X$ is nonempty and $|X| \le \mathfrak{c}$.

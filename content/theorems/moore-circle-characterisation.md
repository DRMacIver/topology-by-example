---
name: Moore's characterisation of the circle
kind: general
status: lean
lean: TopologyByExample.Characterisations.nonempty_homeomorph_circle_of_compact_connected_separable_t2_everyPairDisconnects
concerns:
  properties: [compact, connected, separable, t2, has-cut-point]
  spaces: [circle]
---
## Statement

Every nontrivial [compact](../properties/compact.md), [connected](../properties/connected.md), [separable](../properties/separable.md), [Hausdorff](../properties/t2.md) space in which removing any two distinct points disconnects the space is homeomorphic to the [circle](../spaces/circle/index.md).

## Proof

First, $X$ has no single cut point: if $X \setminus \{p\} = U \sqcup V$ were a separation, then by Whyburn's theorem the compact connected subspaces $U \cup \{p\}$ and $V \cup \{p\}$ would contain points $a \in U$ and $b \in V$ whose removal leaves $(U \cup \{p\}) \setminus \{a\}$ and $(V \cup \{p\}) \setminus \{b\}$ connected, whence their union $X \setminus \{a, b\}$ (meeting at $p$) would be connected, contradicting the hypothesis.

Now pick any two distinct points $a, b \in X$ and a separation $X \setminus \{a, b\} = U \sqcup V$. The subspaces $A = U \cup \{a, b\}$ and $B = V \cup \{a, b\}$ are compact, connected, separable, and Hausdorff (since $U \cup \{a\}$ and $U \cup \{b\}$ are connected when neither $a$ nor $b$ is a cut point). Every $x \in U$ must be a cut point of $A$: otherwise $A \setminus \{x\}$ would be connected, while $B$ splits at some $y \in V$ into two connected pieces containing $a$ and $b$, making $X \setminus \{x, y\} = (A \setminus \{x\}) \cup (B \setminus \{y\})$ connected, a contradiction. By [Moore's arc characterisation](moore-arc-characterisation.md), both $A$ and $B$ are homeomorphic to $[0, 1]$ with endpoints $\{a, b\}$ (as $a$ and $b$ are the non-cut points of $A$ and $B$). Gluing the two closed arcs $A$ and $B$ along their common endpoints $\{a, b\}$ produces a homeomorphism $X \cong S^1$. $\blacksquare$

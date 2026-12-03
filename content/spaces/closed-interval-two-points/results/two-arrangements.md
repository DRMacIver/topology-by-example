---
name: Two real arrangements of an interval and two isolated points
status: lean
lean: TopologyByExample.IntervalTwoPoints.arrangementsHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 8, p. 61'}
---
## Statement

The subspaces $A = \{0\} \cup [1, 2] \cup \{3\}$ and $B = [0, 1] \cup \{2, 3\}$ of $\mathbb{R}$ are homeomorphic.

## Proof

We show that both $A$ and $B$ are homeomorphic to the compact disjoint sum $I \sqcup \{p, q\}$.

Define $f : I \sqcup \{p, q\} \to A$ by $f(t) = t + 1$ for $t \in I$, $f(p) = 0$, and $f(q) = 3$. Since $f$ is continuous on each summand, it is a continuous bijection from the compact space $I \sqcup \{p, q\}$ onto the Hausdorff subspace $A$, and therefore a homeomorphism.

Similarly, define $g : I \sqcup \{p, q\} \to B$ by $g(t) = t$ for $t \in I$, $g(p) = 2$, and $g(q) = 3$. This is again a continuous bijection from a compact space onto a Hausdorff space, hence a homeomorphism. Composing $g \circ f^{-1}$ yields a homeomorphism from $A$ onto $B$. $\blacksquare$

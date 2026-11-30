---
name: Path connected spaces are connected
kind: implication
hypotheses: [path-connected]
conclusion: connected
cross_ids:
  pi-base: [T000040]
status: lean
lean: instance
references:
  - {source: willard, locator: "27.2"}
---
## Statement

Every [path connected](../properties/path-connected.md) space is
[connected](../properties/connected.md).

## Proof

Let $X$ be path connected, and suppose that $X = U \cup V$ with $U$ and $V$
disjoint, nonempty and open. Choose $x \in U$ and $y \in V$, and a path
$\gamma : [0, 1] \to X$ from $x$ to $y$. Then $\gamma^{-1}(U)$ and
$\gamma^{-1}(V)$ are disjoint open subsets of $[0, 1]$ with union $[0, 1]$, the
first containing $0$ and the second containing $1$. This contradicts the
connectedness of the interval $[0, 1]$. $\blacksquare$

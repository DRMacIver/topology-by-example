---
name: A dispersion point implies biconnectedness
kind: implication
hypotheses: [has-dispersion-point]
conclusion: biconnected
status: lean
lean: instance
references:
  - {source: steen-seebach-2e, locator: "p. 33"}
---
## Statement

Every space [having a dispersion point](../properties/has-dispersion-point.md) is [biconnected](../properties/biconnected.md).

## Proof

Let $p$ be a dispersion point, and suppose that $A$ and $B$ are disjoint connected subsets whose union is the space. At least one of them does not contain $p$, and is therefore a connected subset of the totally disconnected space $X \setminus \{p\}$. That subset has at most one point. $\blacksquare$

---
name: 'Weakly locally compact spaces are $k_1$-spaces'
kind: implication
hypotheses: [weakly-locally-compact]
conclusion: k1-space
status: lean
lean: instance
cross_ids:
  pi-base: [T000058]
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md) space is a [$k_1$-space](../properties/k1-space.md).

## Proof

Suppose $A$ meets every compact subspace in a relatively closed set.
For $x$ outside $A$, take a compact neighbourhood $K$ of $x$.
Then $K \setminus A$ is relatively open in $K$, so it is itself
a neighbourhood of $x$ in the whole space. Thus $A$ is closed. $\blacksquare$

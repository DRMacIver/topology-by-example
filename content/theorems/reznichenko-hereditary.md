---
name: The Reznichenko property passes to subspaces
kind: general
concerns:
  properties: [reznichenko]
status: lean
lean: TopologyByExample.ReznichenkoSpace.of_isEmbedding
---
## Statement

Every subspace of a space with the
[Reznichenko property](../properties/reznichenko.md) has that property.

## Proof

For $A\subseteq Y\subseteq X$ and $x\in Y\setminus A$ in the closure
of $A$ in $Y$, we have $x\in\overline A$ in $X$. Take the finite
subsets of $A$ given by the Reznichenko property in $X$.
An open neighbourhood of $x$ in $Y$ is the trace of an open
neighbourhood in $X$, so it meets all but finitely many of these sets. $\blacksquare$

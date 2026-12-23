---
name: Clopen neighbourhoods in the integer-valued twisted cylinder functions
kind: general
concerns:
  properties: [zero-dimensional]
status: lean
lean: TopologyByExample.TwistedFunctions.exists_isClopen
---
## Statement

Let $T(\mathbb Z)$ be the [space of twisted cylinder functions](../glossary/twisted-cylinder-functions.md) with integer values. Every neighbourhood of a point $f\in T(\mathbb Z)$ contains a [clopen](../glossary/clopen-set.md) neighbourhood of $f$.

## Proof

The space $\mathbb Z$ is discrete. So the sets $\{g:g(s)=f(s)\text{ for all }s\in\mathcal T\}$ with $\mathcal T\subseteq\mathcal C$ finite form a neighbourhood base at $f$, and they are clopen. $\blacksquare$

---
name: Local extrema of real functions on F-spaces
kind: general
concerns: {properties: [f-space, functionally-countable]}
status: lean
lean: TopologyByExample.FSpace.local_extremum
---
## Statement

Let $f:X\to\mathbb R$ be continuous on an [F-space](../properties/f-space.md).
At each $x\in X$ the function has a local minimum or a local maximum.
That is, on some open neighbourhood of $x$ the value $f(x)$ is the
least or the greatest value of $f$.

## Proof

Put $t=f(x)$. The sets $\{y:f(y)>t\}$ and $\{y:f(y)<t\}$ are
disjoint cozero sets, witnessed by $\max(f-t,0)$ and $\max(t-f,0)$.
Their closures are disjoint, so $x$ has an open neighbourhood
missing one of the two sets. On this neighbourhood $f$ is bounded
above or below by $t$. $\blacksquare$

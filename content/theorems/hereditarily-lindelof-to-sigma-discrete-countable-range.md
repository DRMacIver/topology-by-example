---
name: Maps from hereditarily Lindelöf spaces to σ-discrete spaces have countable range
kind: general
concerns: {properties: [hereditarily-lindelof, sigma-discrete, countable]}
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.countable_range
---
## Statement

Every continuous map $f\colon Y\to X$ from a
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space
to a [σ-discrete](../properties/sigma-discrete.md) space has
[countable](../properties/countable.md) range.

## Proof

Write $X=\bigcup_{n\in\mathbb N}D_n$ with each $D_n$ discrete.
The intersection $f(Y)\cap D_n$ is the continuous image of the
Lindelöf subspace $f^{-1}(D_n)$, so it is Lindelöf. It is also
discrete, so its cover by singletons has a countable subcover.
The range of $f$ is the union of these countably many countable
intersections. $\blacksquare$

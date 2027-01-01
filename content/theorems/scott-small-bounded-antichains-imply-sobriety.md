---
name: Small bounded compact antichains suffice for Scott sobriety
kind: general
concerns:
  properties: [locally-compact, scott, d-space, sober]
status: lean
lean: TopologyByExample.ScottSequences.soberSpace_of_small_antichains
---
## Statement

Let $X$ be a [locally compact](../properties/locally-compact.md)
[$d$-space](../properties/d-space.md) with the
[Scott topology](../properties/scott.md). If every compact antichain
with an upper bound has size less than $\mathfrak c$, then $X$ is
[sober](../properties/sober.md).

## Proof

Let $A$ be an irreducible closed subspace. It is again a
[Scott $d$-space](closed-subspace-scott-d-space.md), and intersecting
compact neighbourhoods with $A$ gives local compactness. The order
on $A$ is the restriction of the order on $X$, so the hypothesis
on antichains passes to $A$.

Apply the [finite approximation and directed set argument](scott-unbounded-sequence-antichains.md)
inside $A$ with $V=D=A$. The size assumption on bounded compact
antichains gives precisely the condition defining $D$. The argument
uses only irreducibility, local compactness and the Scott $d$-space
property at this stage. It produces a dense directed subset of $A$.
Its supremum has closure $A$ and is therefore the required generic
point. Uniqueness follows from $T_0$. $\blacksquare$

---
name: A countable local $\pi$-base at a point of a somewhere dense compact set
kind: general
concerns:
  properties: [semiregular, countable-tightness, compact, countable-pi-character]
status: lean
lean: TopologyByExample.CountablePiCharacter.exists_of_somewhereDense
---
## Statement

Let $X$ be [semiregular](../properties/semiregular.md) and of
[countable tightness](../properties/countable-tightness.md).
If $K\subseteq X$ is [compact](../properties/compact.md) and
$\operatorname{int}\overline K\ne\varnothing$, some point of $K$ has a
[countable local $\pi$-base](../properties/countable-pi-character.md)
in $X$.

## Proof

Every open cover of $K$ has a finite subcover, so $K\ll K$.
Apply the [way-below criterion](way-below-semiregular-local-pi-base.md)
with $O=K$ and $V_m=K$ for every $m$. $\blacksquare$

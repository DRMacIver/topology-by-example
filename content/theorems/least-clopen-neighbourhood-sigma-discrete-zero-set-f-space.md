---
name: A smallest clopen neighbourhood inside a compact one
kind: general
concerns:
  properties: [sigma-discrete, zero-set-f-space, compact]
status: lean
lean: TopologyByExample.ZeroSetFSpace.isOpen_iInter_clopen_nhds
---
## Statement

Suppose $X$ is [σ-discrete](../properties/sigma-discrete.md) and an
[$F$-space in the zero-set sense](../properties/zero-set-f-space.md).
If $x\in X$ has a [compact](../properties/compact.md) clopen
neighbourhood, the intersection of all clopen neighbourhoods of $x$
is open. Thus $x$ has a smallest clopen neighbourhood.

## Proof

Fix such a neighbourhood $H$. There is a continuous retraction onto
$H$ taking every point outside $H$ to $x$. Thus $H$ is also an
$F$-space in the zero-set sense. Indeed, pull disjoint cozero sets
back along the retraction, enlarge the resulting sets to disjoint
zero sets in $X$, then restrict these to $H$.

Now $H$ is σ-discrete and
[strongly star-compact](compact-implies-strongly-star-compact.md).
Hence it is [functionally countable](strongly-star-compact-sigma-discrete-imply-functionally-countable.md).
Since it is also pseudocompact, it has
[only finitely many clopen sets](pseudocompact-functionally-countable-zero-set-f-space-finite-clopens.md).
Intersect those containing $x$. This gives an open set in $H$ and
hence in $X$. It is the required intersection, since clopen sets of
$H$ are clopen in $X$ and every clopen set of $X$ has clopen trace
on $H$. $\blacksquare$

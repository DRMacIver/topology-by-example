---
name: Cofinal invariant classes in countably compact coherent Artinian spaces
kind: general
concerns:
  properties: [artinian, ultraconnected, countably-compact, coherent,
    homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.ArtinianSpace.invariant_specialization
---
## Statement

Suppose $X$ is an [ultraconnected](../properties/ultraconnected.md)
[countably compact](../properties/countably-compact.md)
[coherent](../properties/coherent.md) [Artinian](../properties/artinian.md)
space. Every point specialises to a point whose class of
topologically indistinguishable points is invariant under all
homeomorphisms.

## Proof

Write $x\le y$ if $y\in\overline{\{x\}}$. Every increasing sequence
has a least upper bound. Indeed, intersect the nested closures of
its terms to find an upper bound by countable compactness, then
choose a minimal one $p$ by the
[well-quasi-order property](artinian-well-quasi-order.md).
For any upper bound $q$, the least open neighbourhoods of $p$ and
$q$ are compact. Their intersection is compact by coherence and
contains the sequence, so the nested closures meet there too.
By minimality the upper bound obtained there is indistinguishable
from $p$, proving $p\le q$.

Each homeomorphism orbit meets
[only finitely many classes](artinian-orbit-indistinguishability-classes.md).
Thus ultraconnectedness gives an upper bound for the orbit by
bounding a finite set of representatives. Starting at any $x_0$,
choose $x_{n+1}$ above the orbit of $x_n$. Let $p$ be a least
upper bound of this increasing sequence. For every homeomorphism
$f$ we have $f(x_n)\le x_{n+1}\le p$, so $f^{-1}(p)$ is an upper
bound. Hence $f(p)\le p$. These
[comparable points of one orbit](artinian-comparable-orbit-points.md)
are indistinguishable. $\blacksquare$

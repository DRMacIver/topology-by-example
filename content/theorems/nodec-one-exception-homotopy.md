---
name: Homotopy groups when at most one point lacks a hyperconnected open neighbourhood
kind: general
concerns:
  properties: [nodec, hyperconnected, aspherical]
status: lean
lean: TopologyByExample.NodecSpace.homotopy_of_one_exception
---
## Statement

Let $X$ be [nodec](../properties/nodec.md).
Suppose all but at most one point of $X$ have a
[hyperconnected](../properties/hyperconnected.md) open neighbourhood.
Then $\pi_n(X,x)$ is trivial for every $x\in X$ and $n\ge 1$.

## Proof

Let $O$ be the union of all hyperconnected open sets.
If a path component contains a point outside $O$, use that
[closed point](nodec-compact-hyperconnected.md) as basepoint.
The [cube contraction](nodec-cube-contraction.md) applies, and
changing the basepoint along a path preserves the homotopy groups.

In a path component contained in $O$ the same argument applies at
any closed basepoint $x$. If $x$ is not closed, then $\{x\}$ cannot
be nowhere dense, so $V=\operatorname{int}\overline{\{x\}}$ contains
$x$. As in the [loop contraction](nodec-hyperconnected-loops.md),
$O\cap\overline V$ is clopen in $O$. Thus the whole component lies
in $\overline{\{x\}}$. Sending each based cube instantly to the
constant map at $x$ is a continuous homotopy fixing its boundary,
by the [generic point argument](has-generic-point-implies-contractible.md).
$\blacksquare$

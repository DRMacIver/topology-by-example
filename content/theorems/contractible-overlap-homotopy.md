---
name: Homotopy groups and a contractible overlap
kind: general
status: lean
lean: TopologyByExample.ContractibleAttachment.homotopyGroupMap_injective
concerns:
  properties: [contractible, aspherical]
---
## Statement

Let $j:X\to Y$ be an open embedding and $B$ an open subset of $Y$
such that $j(X)\cup B=Y$ and $j^{-1}(B)$ is
[contractible](../properties/contractible.md).
For every $x\in X$ and every $n\ge 0$, the induced map
$\pi_n(X,x)\to\pi_n(Y,j(x))$ is injective, with $\pi_0$ denoting
the set of path components.

## Proof

Write $I=[0,1]$. Represent two classes by maps $a,b:I^n\to X$ taking
the boundary to $x$. For $n=0$ the cube is a point with empty boundary.
Suppose their images are joined by a homotopy
$F:I\times I^n\to Y$ fixed on the boundary of the cube.
The two ends of the cylinder together with $I\times\partial I^n$ form
a closed subset mapped into $j(X)$. The cylinder is normal, and
$j(X)\cap B$ is homeomorphic to $j^{-1}(B)$.
[Replace the map](contractible-overlap-replacement.md) by one into $j(X)$
with the same values on this closed subset. Composing with $j^{-1}$
gives a homotopy in $X$ from $a$ to $b$ fixed on the boundary.
$\blacksquare$

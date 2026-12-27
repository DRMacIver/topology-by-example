---
name: Deleting a point avoided at every positive time
kind: general
concerns:
  properties: [contractible, path-connected, simply-connected, acyclic]
status: lean
lean: TopologyByExample.UnstablePoint.InstantPush.homotopyEquiv
---
## Statement

Suppose $G:X\times[0,1]\to X$ is a homotopy with $G(x,0)=x$ and
$G(x,t)\ne a$ whenever $t>0$. Then the inclusion
$i:X\setminus\{a\}\to X$ is a homotopy equivalence.

## Proof

Use $g(x)=G(x,1)$ as homotopy inverse. The given homotopy joins
the identity to $i\circ g$. On restricting the domain to the
punctured space, even the initial map misses $a$. This restriction
is a homotopy in the punctured space from the identity to $g\circ i$.
$\blacksquare$

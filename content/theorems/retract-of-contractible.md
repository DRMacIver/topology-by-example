---
name: Every retract of a contractible space is contractible
kind: general
concerns:
  properties: [contractible]
status: lean
lean: TopologyByExample.contractibleSpace_of_retract
---
## Statement

If $Y$ is [contractible](../properties/contractible.md) and continuous
maps $i:X\to Y$ and $r:Y\to X$ satisfy $r i=\mathrm{id}_X$, then
$X$ is contractible.

## Proof

Let $H:Y\times[0,1]\to Y$ be a contraction to a point $y$. The map
$(x,t)\mapsto r(H(i(x),t))$ is a homotopy from the identity of $X$
to the constant map with value $r(y)$. $\blacksquare$

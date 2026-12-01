---
name: Products of two P-spaces are P-spaces
kind: transfer
status: lean
lean: TopologyByExample.PSpace.prod
references:
- source: misra-1972
  locator: Proposition 2.2
operator: product
rule: all-implies
property: p-space
---
## Statement

If $X$ and $Y$ are P-spaces, then $X\times Y$ is a P-space.

## Proof

Fix $(x,y)$ and countably many neighbourhoods of it. Choose an open box $U_n\times V_n$ inside each neighbourhood. The sets $\bigcap_n U_n$ and $\bigcap_n V_n$ are open, so their product is a neighbourhood of $(x,y)$ contained in the original intersection. The [neighbourhood criterion](p-space-neighbourhood-intersections.md) applies. $\blacksquare$

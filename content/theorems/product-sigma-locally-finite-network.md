---
name: 'Products preserve $\sigma$-locally finite networks'
kind: transfer
operator: product
rule: all-implies
property: sigma-locally-finite-network
status: lean
lean: TopologyByExample.NetworkPairs.prod
---
## Statement

If $X$ and $Y$ have [$\sigma$-locally finite networks](../properties/sigma-locally-finite-network.md),
then $X\times Y$ has one as well.

## Proof

Write the networks as $\bigcup_i\mathcal B_i$ and
$\bigcup_j\mathcal C_j$ with each family locally finite. The rectangles
$B\times C$ for $B\in\mathcal B_i$ and $C\in\mathcal C_j$, taken over
all pairs $(i,j)$, form a network by refining both factors of basic
open rectangles.

For fixed $i,j$, choose a neighbourhood of the first coordinate
meeting only finitely many $B\in\mathcal B_i$, and similarly for the
second coordinate and $\mathcal C_j$. Their product meets only finitely
many of the rectangles for that pair. There are countably many pairs. $\blacksquare$

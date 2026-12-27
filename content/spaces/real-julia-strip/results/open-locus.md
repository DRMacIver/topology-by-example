---
name: 'No locally connected open patch'
status: lean
lean: TopologyByExample.RealJuliaStrip.openLocallyConnectedLocus_eq_empty
order: 4
---
## Statement

For $L>0$ the largest locally connected open subspace of $S_L$
is empty.

## Proof

Any point of a locally connected open subspace has a connected
neighbourhood basis in $S_L$, so the subspace lies in the
[base interval](connected-neighbourhoods.md). Every point
$q_L(0,s)$ there is approached by points $q_L(t,s)$ with $t>0$
in the [cylinder coordinates](cylinder.md). The base has empty interior. $\blacksquare$

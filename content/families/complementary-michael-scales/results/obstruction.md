---
name: 'All finite powers are Scheepers'
order: 5
status: lean
lean: TopologyByExample.MichaelScale.Pair.obstruction
---
## Statement

For either $i$, every finite power of $M_i$ is Scheepers. The product
of the two factors fails even to be Lindelöf.

## Proof

The point is $U_i$-Menger. Apply the [product theorem](finite.md)
repeatedly to obtain the same property for each finite power, then
use the [Scheepers implication](scheepers.md). The [closed graph](mixed.md)
gives the obstruction in the mixed product. $\blacksquare$

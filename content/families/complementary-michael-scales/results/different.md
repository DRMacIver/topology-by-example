---
name: 'Different ultrafilters are necessary'
order: 6
status: lean
lean: TopologyByExample.MichaelScale.Pair.different
---
## Statement

The two ultrafilters $U_0$ and $U_1$ are distinct.

## Proof

If they agreed, the [product theorem](finite.md) would make the mixed
product $U_0$-Menger. Choosing finite subcovers where possible and
using the selections elsewhere gives the Menger property, hence
Lindelöfness, contradicting the [mixed product obstruction](mixed.md). $\blacksquare$

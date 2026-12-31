---
name: 'Countably paracompact preregular W-spaces are regular'
kind: implication
hypotheses: [w-space, countably-paracompact, r1]
conclusion: regular
status: lean
lean: TopologyByExample.WSpace.regular_countably_paracompact
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[$R_1$](../properties/r1.md) [$W$-space](../properties/w-space.md)
is [regular](../properties/regular.md).

## Proof

If $x$ lies outside a closed set $F$, then $x$ and every $y\in F$
are topologically distinguishable and hence have disjoint open
neighbourhoods. The [pointwise separation criterion](w-space-countably-paracompact-separation.md)
separates $x$ from $F$. $\blacksquare$

---
name: 'Feeble compactness is unchanged by adding line bridges'
kind: general
concerns:
  properties: [feebly-compact]
status: lean
lean: TopologyByExample.LineBridges.Rows.feeble
---
## Statement

Given a space $Y$ with [line bridges](line-bridges-constant.md)
and resulting space $X$, the following are equivalent.

* $X$ is [feebly compact](../properties/feebly-compact.md).
* $Y$ is feebly compact.

Here $Y$ may be any space with the prescribed open embeddings.

## Proof

If $Y$ is feebly compact, restrict a sequence of nonempty open
sets in $X$ to the dense subspace $Y$. Each trace is nonempty.
There is a point of $Y$ each of whose neighbourhoods meets
infinitely many traces. The same point works in $X$.

Conversely, if $Y$ is not feebly compact, take a sequence of
nonempty open sets in $Y$ such that each point has a neighbourhood
meeting just finitely many of the sets, counting indices. They
are open in $X$. For each bridge take such neighbourhoods of
its two endpoints. Their union together with the bridge is a
neighbourhood of the bridge meeting just finitely many terms.
This sequence witnesses failure of feeble compactness in $X$.
$\blacksquare$

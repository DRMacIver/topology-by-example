---
name: 'Without Luzin sets, every uncountable subset of a T₀ nodec space of countable π-weight contains an uncountable closed discrete set'
kind: general
concerns:
  properties: [countable-pi-weight, nodec, countable-extent, t0]
axioms: [~exists-luzin-set]
status: lean
lean: TopologyByExample.NodecObstruction.large_discrete
---
## Statement

Assume [there is no Luzin set](../axioms/exists-luzin-set.md).
If $X$ is a $T_0$ [nodec](../properties/nodec.md) space of
[countable π-weight](../properties/countable-pi-weight.md), then
every uncountable subset of $X$ contains an uncountable set closed
and discrete in $X$.

## Proof

Discard the [countably many points with somewhere dense singletons](pi-base-somewhere-dense-singletons.md).
The [π-base thinning theorem](no-luzin-set-pi-base.md) supplies an
uncountable nowhere dense subset of what remains. All its subsets
are nowhere dense and hence closed in $X$. This gives both
closedness and discreteness in $X$. $\blacksquare$

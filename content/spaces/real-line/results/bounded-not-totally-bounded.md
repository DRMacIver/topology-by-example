---
name: A bounded metric that is not totally bounded
status: lean
lean: TopologyByExample.BoundedMetrics.real_fraction_not_totallyBounded
references:
  - {source: steen-seebach-2e, locator: 'Example 134, item 3, p. 151'}
---
## Statement

The real line with metric $\delta(x,y)=|x-y|/(1+|x-y|)$ is not totally
bounded: it has no finite cover by $\delta$-balls of radius $1/2$.

## Proof

The inequality $\delta(x,y)<1/2$ is equivalent to $|x-y|<1$. Thus these
balls are the ordinary radius-one intervals. Finitely many of them have
bounded union and cannot cover $\mathbb R$. $\blacksquare$

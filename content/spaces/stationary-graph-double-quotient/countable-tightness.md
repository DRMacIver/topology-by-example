---
value: false
status: lean
lean: TopologyByExample.StationaryGraph.SpaceNotTS.not_countablyTightSpace
---
## Proof

Consider the uncollapsed fibre of height $t=1/2$. The quotient map embeds
this fibre, since the complement of the collapsed fibres is open and all
its subsets are saturated.

There is an ordinal $\alpha$ in the fibre approached from below by earlier
ordinals in it. Otherwise, for every $\alpha$ in the fibre choose a lower
bound $\beta_\alpha<\alpha$ with no point of the fibre strictly between
$\beta_\alpha$ and $\alpha$. By stationarity and the pressing-down lemma
the bound is constant on an unbounded subset of the fibre, which is
impossible by taking two elements of this subset.

Thus the point over $\alpha$ is in the closure of the earlier points in the
fibre. Every countable subset of them is bounded strictly below $\alpha$
since $\alpha$ has uncountable cofinality. A neighbourhood in the fibre
therefore misses that subset, proving failure of countable tightness. $\blacksquare$

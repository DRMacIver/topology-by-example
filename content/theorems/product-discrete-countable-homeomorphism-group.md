---
name: Countable homeomorphism groups of finitely many copies of a connected space
kind: transfer
operator: product
clauses:
- - ~arg1.discrete
  - arg1.subsingleton
  - ~arg2.connected
  - arg2.subsingleton
  - ~arg1.finite
  - ~arg2.countable-homeomorphism-group
  - result.countable-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.prodDiscrete_countable_homeomorphism_group
---
## Statement

Let $D$ be a [discrete](../properties/discrete.md) space and $X$ a [connected](../properties/connected.md) space, both with at least two points. If $D$ is finite and $X$ has a [countable homeomorphism group](../properties/countable-homeomorphism-group.md), then $D \times X$ has a countable homeomorphism group.

## Proof

The copies $\{d\}\times X$ are exactly the connected components, since each is connected and clopen. A homeomorphism $h$ therefore permutes them and has the form
$$
h(d,x)=(\sigma(d),h_d(x)),
$$
where $\sigma$ permutes $D$ and each $h_d$ is a homeomorphism of $X$.

So $h \mapsto (\sigma, (h_d)_{d \in D})$ embeds $\operatorname{Homeo}(D \times X)$ in the countable set $\operatorname{Sym}(D) \times \operatorname{Homeo}(X)^D$. $\blacksquare$

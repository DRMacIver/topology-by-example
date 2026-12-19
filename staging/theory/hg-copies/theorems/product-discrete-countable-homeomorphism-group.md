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

Each slice $\{d\} \times X$ is connected, and it is open because $D$ is discrete. A homeomorphism $h$ of $D \times X$ maps a slice onto a connected set, which lies in a single slice; so there are a permutation $\sigma$ of $D$ and homeomorphisms $h_d$ of $X$ with $h(d, x) = (\sigma(d), h_d(x))$, and $h$ is determined by $\sigma$ and the family $(h_d)$. Conversely every permutation of $D$, acting on the first coordinate, and every family of homeomorphisms of $X$, acting slice by slice, is a homeomorphism of $D \times X$. So $h \mapsto (\sigma, (h_d)_{d \in D})$ embeds $\operatorname{Homeo}(D \times X)$ in the countable set $\operatorname{Sym}(D) \times \operatorname{Homeo}(X)^D$. $\blacksquare$

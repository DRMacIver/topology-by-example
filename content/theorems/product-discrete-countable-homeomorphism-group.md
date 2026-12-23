---
name: Countable homeomorphism groups of finitely many copies of a connected space
kind: transfer
operator: product
clauses:
  - [~arg1.discrete, ~arg2.connected, ~arg1.finite, ~arg2.countable-homeomorphism-group, result.countable-homeomorphism-group]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.Copies.countableHomeomorphismGroup
lean_proof: "fun _ _ _ _ ↦ TopologyByExample.HomeoGroups.Copies.countableHomeomorphismGroup"
---
## Statement

Let $D$ be a [discrete](../properties/discrete.md) space and $X$ a nonempty [connected](../properties/connected.md) space. If $D$ is finite and $X$ has a [countable homeomorphism group](../properties/countable-homeomorphism-group.md), then $D \times X$ has a countable homeomorphism group.

The same holds with the two factors exchanged.

## Proof

The copies $\{d\}\times X$ are exactly the connected components, since each is connected and clopen. A homeomorphism $h$ therefore permutes them and has the form
$$
h(d,x)=(\sigma(d),h_d(x)),
$$
where $\sigma$ permutes $D$ and each $h_d$ is a homeomorphism of $X$.

So $h \mapsto (\sigma, (h_d)_{d \in D})$ embeds $\operatorname{Homeo}(D \times X)$ in the countable set $\operatorname{Sym}(D) \times \operatorname{Homeo}(X)^D$.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$

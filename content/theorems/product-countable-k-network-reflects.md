---
name: A countable $k$-network on a product passes to each factor when the other is nonempty
kind: transfer
operator: product
exchange: true
conditions: [arg2.nonempty]
clauses:
  - [~result.countable-k-network, arg1.countable-k-network]
status: lean
lean: TopologyByExample.CountableKNetwork.of_product
---
## Statement

If $X\times Y$ has a [countable $k$-network](../properties/countable-k-network.md)
and $Y$ is nonempty, then $X$ has a countable $k$-network. The same
holds with the factors exchanged.

## Proof

Fix $y\in Y$ and take the traces of the network members on
$X\times\{y\}$. If $K\subseteq U$ with $K$ compact and $U$ open in
$X$, finitely many network members cover $K\times\{y\}$ inside
$U\times Y$. Their traces give the required finite cover of $K$
inside $U$. $\blacksquare$

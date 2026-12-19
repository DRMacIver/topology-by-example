---
name: Compact Hausdorff subspaces of spaces with a σ-locally finite network
kind: general
concerns: {properties: [sigma-locally-finite-network, compact, t2, metrizable]}
status: lean
lean: TopologyByExample.NetworkCompactTests.metrizable
---
## Statement

If $X$ has a [σ-locally finite network](../properties/sigma-locally-finite-network.md),
then every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
subspace $K$ of $X$ is [metrizable](../properties/metrizable.md).

## Proof

Write the network as $\bigcup_n \mathcal N_n$ with each $\mathcal N_n$
locally finite. For a fixed $n$, cover $K$ by finitely many open sets each
meeting only finitely many members of $\mathcal N_n$. Thus only finitely
many members of $\mathcal N_n$ meet $K$.

The nonempty traces on $K$ therefore form a countable network. Indeed, if
$x \in K \cap U$ with $U$ open in $X$, choose a network member $N$ with
$x \in N \subseteq U$. Then $x \in K \cap N \subseteq K \cap U$.

A compact Hausdorff space with a countable network is
[second countable](compact-hausdorff-countable-network-second-countable.md).
Since $K$ is also regular, the
[Urysohn metrization theorem](regular-t2-second-countable-implies-metrizable.md)
gives a compatible metric on $K$. $\blacksquare$

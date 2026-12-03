---
name: Normality of a lexicographic cone forces countable paracompactness of its original space
kind: transfer
operator: pathless-cone
clauses:
  - [~result.normal, arg1.countably-paracompact]
lean: TopologyByExample.PathlessCone.countablyParacompactSpace_of_normalSpace
lean_proof: fun h ↦ by let := h; exact TopologyByExample.PathlessCone.countablyParacompactSpace_of_normalSpace
status: lean
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 18, Corollary 4.3, p. 802
    note: the normal-product obstruction used on a convergent height sequence
---
## Statement

If the [uniform cone with lexicographic height](../operators/pathless-cone.md)
over $X$ is [normal](../properties/normal.md), then $X$ is
[countably paracompact](../properties/countably-paracompact.md).

## Proof

Since $K$ is densely ordered, choose $\delta \in K$ with $0_K < \delta < 1_K$.
The set $X \times [\delta, 1_K]$ is the preimage of the closed interval
$[\delta, 1_K]$ under the continuous height function $h : C_K(X) \to K$, so it is
closed in $C_K(X)$. Because it lies inside the open cylinder
$X \times (K \setminus \{0_K\})$, its subspace topology is the product topology
on $X \times [\delta, 1_K]$. Since normality passes to closed subspaces,
$X \times [\delta, 1_K]$ is normal.

The interval $[\delta, 1_K]$ is a subspace of the linearly ordered space $K$, so
it is Hausdorff and in particular T₁. Moreover, $K$ is densely ordered and
[first countable](../spaces/lexicographic-hilbert-cube/first-countable.md), so
there is a strictly decreasing sequence $(t_n)_{n \in \mathbb{N}}$ in
$(\delta, 1_K)$ converging to $\delta$ (with $t_n \ne \delta$ for every $n$).
By the
[convergent-sequence criterion for normal products](normal-product-convergent-sequence.md),
$X$ is countably paracompact. $\blacksquare$

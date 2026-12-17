---
name: Subspaces containing the partial Bernstein graph are Baire
kind: general
status: lean
lean: TopologyByExample.BernsteinGraph.baire
concerns:
  properties: [baire, second-countable, t0]
---
## Statement

Let $Y$ be a nonempty second countable T₀ space such that both $Y$ and
$\mathbb R\times Y$ are [Baire](../properties/baire.md). If
$G\subseteq S\subseteq\mathbb R\times Y$ and $G$ is the
[partial Bernstein graph](bernstein-graph-meets.md), then $S$ is Baire.

## Proof

Taking the whole product as the dense $G_\delta$ shows that
[$G$ is dense](bernstein-graph-dense.md), hence so is $S$. Write each
member of a sequence of dense open subsets of $S$ as $V_n\cap S$, with
$V_n$ open in the product. Each $V_n$ is dense in the product by density
of $S$. The intersection $\bigcap_n V_n$ is a dense $G_\delta$ since
the product is Baire, so it [meets $G$ densely](bernstein-graph-dense.md).
Thus $\bigcap_n(V_n\cap S)$ is dense in $S$. $\blacksquare$

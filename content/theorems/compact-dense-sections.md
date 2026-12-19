---
name: 'Dense vertical sections give a compact set with full projection'
kind: general
status: lean
lean: TopologyByExample.Crossing.exists_compact_of_dense_sections
concerns:
  properties: [compact, t2]
---
## Statement

Let $P,H$ be [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
spaces with $H$ nonempty. If $G\subseteq P\times H$ is a $G_\delta$ and
$\{r\in H:(p,r)\in G\}$ is dense in $H$ for every $p\in P$, then $G$
contains a compact set projecting onto $P$.

## Proof

Write $G=\bigcap_{n\geq1}U_n$ with $U_n$ open. Starting with
$K_0=P\times H$, choose closed $K_n\subseteq(\operatorname{int}K_{n-1})\cap U_n$
whose interiors still project onto $P$. Indeed each section of
$\operatorname{int}K_{n-1}$ is nonempty and open, so it meets the corresponding
section of $G$. Around such a point choose an open rectangle with closure
in $(\operatorname{int}K_{n-1})\cap U_n$. The first factors cover $P$.
Finitely many suffice, so the union of their rectangle closures works as $K_n$.

Now $\bigcap_n K_n$ is compact and contained in $G$. It meets every
vertical fibre by compactness of $H$ and nesting. $\blacksquare$

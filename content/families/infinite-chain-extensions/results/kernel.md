---
name: The projection as a kernel operator
order: 2
status: lean
lean: TopologyByExample.InfiniteChain.kernel_properties
references:
  - {source: xu-xu-ji-qiu-2026-kernel-retracts, locator: 'Lemma 4.2 and Proposition 5.3'}
---
## Statement

Regard $\pi$ as a self-map $k:E\to E$ with image the copy of $Z$.
It is continuous, $k^2=k$, and $k(y)\leq y$ for every $y$.
Its image is homeomorphic to $Z$.

## Proof

The inclusion $Z\to E$ is continuous by the open trace requirement.
For an open $U\subseteq Z$ the inverse image $\pi^{-1}U$ is $U$
if $o\notin U$, and $U\cup T_0$ otherwise. In the second case
$R(U)=Z\setminus U$ is compact, so both sets are open in their
respective cases. Thus $\pi$ is continuous and restricts to the
inverse of the inclusion on its image. The composite $k$ of $\pi$
with the inclusion fixes its image, and the
[order](order.md) gives $k(p_n)=o<p_n$. $\blacksquare$

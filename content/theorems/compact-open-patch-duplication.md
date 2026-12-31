---
name: 'Duplicating points in compact open patches gives a local homeomorphism with fibres of at most two points'
kind: general
concerns:
  properties: [t2, locally-hausdorff]
status: lean
lean: TopologyByExample.BoundaryGerms.Attachment.specification
---
## Statement

Let $P$ be covered by compact open subsets and let $i:P\to M$
be a continuous injection into a [Hausdorff](../properties/t2.md)
space. Form a new space $X$ with underlying set $M\sqcup P$.
Write $o(m)$ for an ordinary point and $e(p)$ for an extra one.

Each compact open $K\subseteq P$ defines a chart $s_K:M\to X$.
Use $s_K(i(p))=e(p)$ for $p\in K$ and $s_K(m)=o(m)$ off $i[K]$.
A set is open in $X$ if its inverse image under every chart is open.

Then $o$ is an open embedding, $e$ is a closed embedding, and
the projection $\pi:X\to M$ sending $o(m)$ to $m$ and $e(p)$
to $i(p)$ is a local homeomorphism. Its fibres are singletons off
$i[P]$ and pairs on $i[P]$.

## Proof

Each chart is a continuous section of $\pi$, which is continuous
since it composes with every chart to give the identity.
The image of $s_K$ pulls back under $s_L$ to
$M\setminus i[K\mathbin{\triangle}L]$. The symmetric difference
is compact, as each difference is closed in a compact set.
So every chart has open image and is an open embedding.

The charts cover $X$ and give local inverses for $\pi$. Taking
the empty patch gives $o$. On each $K$ the map $e$ agrees with
$s_K\circ i$, hence it is continuous. For closed $A\subseteq P$
the inverse image of $e[A]$ under $s_K$ is $i[K\cap A]$, compact
and therefore closed. Thus $e$ is a closed embedding. The fibre
description follows from injectivity of $i$. $\blacksquare$

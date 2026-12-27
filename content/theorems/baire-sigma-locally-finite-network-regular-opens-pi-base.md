---
name: 'Interiors of network closures give a $\pi$-base'
kind: general
concerns:
  properties: [baire, sigma-locally-finite-network, sigma-locally-finite-pi-base]
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.of_network
---
## Statement

Let $X$ be a [Baire space](../properties/baire.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md).
Suppose that each nonempty open set contains a nonempty
[regular open set](../glossary/regular-open-set.md). Then $X$ has a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

For each network member $A$ take $\operatorname{int}\overline A$,
discarding empty sets. Local finiteness of a family passes to its
closures because every open set meeting the closure of a set
meets the set itself.

The boundary of each closure is closed and nowhere dense. The
union of these boundaries over one locally finite family is still
closed and nowhere dense, as each point has a neighbourhood on
which only finitely many boundaries occur. The Baire property
therefore gives a dense set of points outside all these boundaries.

For any nonempty open set $U$, choose a nonempty regular open
$V\subseteq U$ and a point $x\in V$ outside all these boundaries.
There is a network member $A$ with $x\in A\subseteq V$. Hence
$$
 x\in\operatorname{int}\overline A
 \subseteq\operatorname{int}\overline V=V\subseteq U.
$$
Thus the retained sets form a $\pi$-base. $\blacksquare$

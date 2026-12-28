---
name: Countable subfamilies of $G_\delta$ covers on compact subsets of nodec spaces
kind: general
concerns:
  properties: [nodec, compact, lindelof-gdelta-modification]
status: lean
lean: TopologyByExample.NodecSpace.covered_on_compact
---
## Statement

Let $\mathcal G$ be a cover of a [nodec](../properties/nodec.md)
space $X$ by $G_\delta$ sets. For every
[compact](../properties/compact.md) $K\subseteq X$, some countable
subfamily of $\mathcal G$ covers $K$.

## Proof

Let $O$ be the union of all hyperconnected open subsets of $X$.
We argue by induction on the size of the
[finite set](nodec-compact-hyperconnected.md) $K\setminus O$.

If $K\subseteq O$, cover $K$ by finitely many nonempty hyperconnected
open sets. For each such set $P$, take $x\in P$ and choose
$G\in\mathcal G$ containing $x$. Write $G=\bigcap_n V_n$ with the
$V_n$ open. Each $P\cap V_n$ is dense in $P$ by hyperconnectedness.
Hence $P\setminus V_n$ is contained in the boundary of $V_n$ and
is nowhere dense in $X$. Its intersection with $K$ is thus closed
and [discrete](nodec-iff-nowhere-dense-discrete.md), hence finite.
Consequently $G$ covers all but countably many points of $K\cap P$.
Choose one more member per missed point.

Otherwise take $x\in K\setminus O$ and choose $G$ and the $V_n$ as
above. Each $K\setminus V_n$ is compact and misses $x$. By induction
each has a countable subcover from $\mathcal G$. These subfamilies
together with $G$ suffice. $\blacksquare$

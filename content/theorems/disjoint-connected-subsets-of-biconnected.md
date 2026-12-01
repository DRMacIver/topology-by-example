---
name: Disjoint connected subsets of a biconnected space
kind: general
concerns: {properties: [biconnected, connected]}
status: lean
lean: TopologyByExample.BiconnectedSpace.subsingleton_or_subsingleton
references:
  - {source: pi-base, locator: "P000044, equivalent description and proof reference"}
---
## Statement

If $P$ and $Q$ are disjoint connected subsets of a [biconnected](../properties/biconnected.md)
space $X$, then at least one of them has at most one point.

## Proof

Call two sets *separated* if neither meets the closure of the other. A disconnected
set splits into two nonempty separated sets. A connected subset of their union
lies wholly on one side, since both sides are open and closed in their union.

Suppose $P$ is nonempty. Take $x\in P$ and let $T$ be the component of $x$ in
$X\setminus Q$. Then $P\subseteq T$ and $Q\subseteq X\setminus T$. If $X\setminus T$
were disconnected, split it into nonempty separated sets $A,B$, naming the sides
so that $Q\subseteq A$.

The set $T\cup B$ is connected. Indeed, if it split into nonempty separated sets
$C,D$, name them so that $T\subseteq C$. Then $D\subseteq B$, so $D$ is separated
from $A$ as well as from $C$. Thus $D$ and $A\cup C$ would separate $X$,
contradicting connectedness. But $T\cup B$ lies in $X\setminus Q$ and strictly
enlarges the component $T$. This contradiction proves that $X\setminus T$ is
connected.

The partition into $T$ and $X\setminus T$ now shows that one part has at most
one point. The same holds for $P$ or $Q$. $\blacksquare$

---
name: A network from a cover whose members meet countably many basic sets
kind: general
concerns: {properties: [sigma-locally-countable-base, sigma-locally-finite-network]}
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.HasCover.network
---
## Statement

Let $\mathcal B$ be a [σ-locally countable base](../properties/sigma-locally-countable-base.md)
for $X$. Suppose $X$ has a cover $\bigcup_i\mathcal D_i$ by countably
many locally finite families of subsets, each subset meeting only
countably many members of $\mathcal B$. Then $X$ has a
[σ-locally finite network](../properties/sigma-locally-finite-network.md).

## Proof

For each $D\in\mathcal D_i$ list the basic sets meeting $D$ as
$U_{D,0},U_{D,1},\ldots$, filling unused positions with the empty set.
For fixed $i,j$ the family
$$
\{D\cap U_{D,j}:D\in\mathcal D_i\}
$$
is locally finite, since its members are subsets of the corresponding
members of $\mathcal D_i$. Together these families give a network.
Indeed, for $x$ in an open set $V$ take a basic set $U$ with
$x\in U\subseteq V$ and a cover member $D$ containing $x$. Then $U$
occurs in the list for $D$, and $x\in D\cap U\subseteq V$. $\blacksquare$

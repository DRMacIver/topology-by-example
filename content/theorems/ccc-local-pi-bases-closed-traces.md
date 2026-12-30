---
name: Approximating open sets on a set of points of countable π-character
kind: general
concerns: {properties: [countable-chain-condition, countable-pi-character, closed-discrete-continuum]}
status: lean
lean: TopologyByExample.JonesPiCharacter.traces
---
## Statement

Suppose $X$ satisfies the [countable chain condition](../properties/countable-chain-condition.md).
Let $D\subseteq X$ have cardinality at most $\mathfrak c$, and suppose $X$
has [countable π-character](../properties/countable-pi-character.md)
at each point of $D$. There is a family $\mathcal K$ of at most
$\mathfrak c$ closed sets such that for every open $U$ some
$K\in\mathcal K$ satisfies
$$
D\cap U\subseteq K\subseteq\overline U.
$$

## Proof

Combine the local π-bases at the points of $D$ into a family
$\mathcal P$ of cardinality at most $\mathfrak c$.
Let $\mathcal K$ consist of the closures of unions of countable
subfamilies of $\mathcal P$, including the empty union.
There are at most $\mathfrak c^{\aleph_0}=\mathfrak c$ choices.

Given $U$, consider all members of $\mathcal P$ contained in $U$.
Their union has every point of $D\cap U$ in its closure, since each
neighbourhood of such a point meets $U$ in another neighbourhood.
Take a maximal disjoint family of nonempty open sets each contained in
one of these members. It is countable and its union is dense in the
union of the members by maximality. Choose one containing member per
open set. The closure of their union is the required $K$. $\blacksquare$

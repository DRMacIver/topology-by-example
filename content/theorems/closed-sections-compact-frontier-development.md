---
name: A development from diagonal sections and compact frontiers
kind: general
concerns: {properties: [locally-connected, regular-gdelta-diagonal, developable]}
status: lean
lean: TopologyByExample.ChartDiagonal.ClosedSections.developable
references:
  - {source: zenor-1972-regular-gdelta-diagonals, locator: "Theorem 5, pp. 472–473", note: "metrizability from a regular $G_\\delta$-diagonal in locally connected, locally peripherally compact spaces; the proof first obtains a development"}
---
## Statement

Suppose $X$ is [locally connected](../properties/locally-connected.md)
and every point has a base of open neighbourhoods with compact
frontier. Let $G_n\subseteq X^2$, $n\in\mathbb N$, be open
neighbourhoods of the diagonal. Write
$G_n[x]=\{y:(x,y)\in G_n\}$. If
$$\bigcap_{n\in\mathbb N}\overline{G_n[x]}=\{x\}$$
for every $x\in X$, then $X$ is [developable](../properties/developable.md).

## Proof

For each $n$ cover $X$ by connected open sets $V$ with
$V\times V\subseteq\bigcap_{i\le n}G_i$. Each diagonal point
has a product neighbourhood inside the finite intersection, and
local connectedness gives a connected open neighbourhood inside the
intersection of its two factors.

Fix $x\in U$ with $U$ open, and choose $x\in B\subseteq U$ with
$B$ open and $\partial B$ compact. The open sets
$X\setminus\overline{G_i[x]}$ cover $\partial B$ since $x$ does
not lie on that frontier. A finite subcover uses only indices at
most some $n$, taking $n=0$ for an empty subcover. Any $V$ of
level $n$ containing $x$ lies in all $G_i[x]$ with $i\le n$,
so it misses $\partial B$. Such a connected $V$ lies in $B$,
since $B$ and $X\setminus\overline B$ separate the complement
of the frontier. Thus the star of $x$ at level $n$ lies in $U$. $\blacksquare$

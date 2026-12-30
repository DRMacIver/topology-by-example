---
name: Three equivalent diagonal conditions in locally connected normal spaces with compact neighbourhoods
kind: general
concerns: {properties: [locally-connected, weakly-locally-compact, normal, regular-gdelta-diagonal, submetrizable]}
status: lean
lean: TopologyByExample.ChartDiagonal.diagonal_equivalences
references:
  - {source: zenor-1972-regular-gdelta-diagonals, locator: "Theorem 5, pp. 472–473", note: "metrizability from a regular $G_\\delta$-diagonal in locally connected, locally peripherally compact spaces; the proof first obtains a development"}
---
## Statement

Let $X$ be [normal](../properties/normal.md),
[locally connected](../properties/locally-connected.md) and
[weakly locally compact](../properties/weakly-locally-compact.md).
The following are equivalent.

1. $X$ is [submetrizable](../properties/submetrizable.md).
2. $X$ has a [regular $G_\delta$-diagonal](../properties/regular-gdelta-diagonal.md).
3. There are open neighbourhoods $G_n$ of the diagonal, $n\in\mathbb N$,
   such that the sections $G_n[x]=\{y:(x,y)\in G_n\}$ satisfy
   $\bigcap_n\overline{G_n[x]}=\{x\}$ for every $x$.

## Proof

*From 1 to 2.* A [coarser metric gives a regular $G_\delta$-diagonal](submetrizable-implies-regular-gdelta-diagonal.md).

*From 2 to 3.* List the open sets witnessing regularity, adjoining
the whole square and repeating terms if needed. For fixed $x$,
continuity of $y\mapsto(x,y)$ gives
$\overline{G_n[x]}\subseteq\overline{G_n}[x]$.

*From 3 to 1.* For distinct $x,y$ some $G_n[x]$ has closure missing
$y$, giving disjoint open neighbourhoods of the two points.
Thus $X$ is Hausdorff, so compact neighbourhoods give a base of
compact neighbourhoods. Their interiors have compact frontiers.
The [section criterion](closed-sections-compact-frontier-development.md)
gives a development. The [normal developable space theorem](normal-developable-t1-locally-connected-weakly-locally-compact-submetrizable.md)
now gives submetrizability. $\blacksquare$

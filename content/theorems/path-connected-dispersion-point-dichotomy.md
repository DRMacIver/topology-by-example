---
name: Neighbourhood dichotomy at a dispersion point
kind: general
concerns: {properties: [path-connected, has-dispersion-point, locally-path-connected, ultraconnected]}
status: lean
lean: TopologyByExample.dispersion_specialization_dichotomy
references:
  - {source: gao-path-dispersion, locator: "answer of 2 November 2024"}
---
## Statement

Let $p$ be a [dispersion point](../properties/has-dispersion-point.md) of a
[path-connected](../properties/path-connected.md) space $X$. Then either $\overline{\{p\}}=X$, or every open neighbourhood of $p$ is $X$.

## Proof

For $q\ne p$, [total disconnectedness off $p$](ultraconnected-dispersion-implies-compact.md)
gives $\overline{\{q\}}\subseteq\{p,q\}$.
Suppose $q\notin\overline{\{p\}}$ and $p\notin\overline{\{q\}}$. Then $\{q\}$
is closed. Along a path from $q$ to $p$, its inverse image is also open: each
point of that inverse image has a connected interval neighbourhood mapping outside
$\overline{\{p\}}$, whose image must be a singleton. This clopen fibre contains $0$ and misses $1$, contradicting connectedness. Thus any $q$ satisfies one of the two closure relations.

If $\overline{\{p\}}\ne X$, choose $q$ outside it. Then
$p\in\overline{\{q\}}$. For $x\in\overline{\{p\}}$, transitivity of closure
gives $x\in\overline{\{q\}}\subseteq\{p,q\}$, hence $x=p$.
Every other point is therefore outside $\overline{\{p\}}$ and has $p$ in its
closure. Every open neighbourhood of $p$ contains all of them. $\blacksquare$

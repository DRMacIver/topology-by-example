---
name: Sigma-discrete bases from collectionwise-normal developments
kind: general
status: lean
lean: TopologyByExample.sigmaDiscreteBase_of_development
references:
  - {source: bing-1951-metrization, locator: "Theorem 10, p. 182"}
---
## Statement

A collectionwise-normal space with a development has a sigma-discrete basis:
a basis which is a countable union of families discrete in the whole space.

## Proof

Write the development as $(\mathcal D_m)_{m\in\mathbb N}$. For each
$m$, apply the [discrete closed refinement theorem](development-discrete-closed-refinements.md)
to $\mathcal D_m$. Expand each closed family to a
[discrete open family](collectionwise-normal-discrete-open-expansions.md),
keeping each expansion inside its assigned member of $\mathcal D_m$.
Call the resulting families $\mathcal V_{m,n}$. Their union over $n$
covers the space.

Given $x\in U$ with $U$ open, choose $m$ such that the development star
at $x$ lies in $U$. Some member of a family $\mathcal V_{m,n}$ contains
$x$; it lies in a member of $\mathcal D_m$ containing $x$, and hence in
$U$. Therefore the union of all the $\mathcal V_{m,n}$ is a basis.
The pairs $(m,n)$ form a countable index set.
$\blacksquare$

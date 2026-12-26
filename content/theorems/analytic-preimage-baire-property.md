---
name: Continuous preimages of analytic sets have the Baire property
kind: general
status: lean
lean: TopologyByExample.baireMeasurableSet_preimage_analytic
---
## Statement

If $f:X\to Y$ is continuous, $Y$ is Hausdorff and $S\subseteq Y$ is
analytic, then $f^{-1}(S)$ has the [Baire property](baire-property-hull.md)
in $X$.

A subset is *analytic* if it is empty or is the image of
$\mathbb N^{\mathbb N}$ under a continuous map, where $\mathbb N$ is
discrete and the power has the product topology.

## Proof

For $S=\emptyset$ the preimage is open. Otherwise choose a continuous
$g:\mathbb N^{\mathbb N}\to Y$ with range $S$. For a finite sequence $s$
of natural numbers let $C_s$ be the set of sequences beginning with $s$,
and put
$$
A_s=f^{-1}\bigl(\overline{g(C_s)}\bigr).
$$
These sets are closed, hence have the Baire property since their boundaries
are nowhere dense.

For a branch $z$ the intersection of the $\overline{g(C_{z\upharpoonright n})}$
is $\{g(z)\}$. Indeed, for $y\ne g(z)$ take disjoint open neighbourhoods
of the two points. Continuity puts the image of a sufficiently long cylinder
about $z$ inside the neighbourhood of $g(z)$, excluding $y$ even from its
closure. Thus $f^{-1}(S)$ is the [Souslin operation](baire-property-souslin-operation.md)
applied to the $A_s$ and has the Baire property. $\blacksquare$
